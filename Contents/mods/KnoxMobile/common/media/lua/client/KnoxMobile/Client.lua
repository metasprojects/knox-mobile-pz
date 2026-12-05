-- Client: what the server tells us (texts, calls, battery, charging), turned into notifications and sounds
-- (spec §8.4, §9.7, §13.2). Also says hello on join and asks for a new character's own SIM.
local Net = require "KnoxMobile/Game/Net"
local Util = require "KnoxMobile/Game/Util"
local Traits = require "KnoxMobile/Game/Traits"
local Phones = require "KnoxMobile/Game/Phones"
local Messages = require "KnoxMobile/Data/Messages"
local Tick = require "KnoxMobile/Game/Tick"

local Client = { call = nil, unlock = {}, unlockLeft = {}, knownPhones = {} }
KnoxMobile.Client = Client
KnoxMobile.UI = KnoxMobile.UI or {}

local T = Util.text

local function me() return getPlayer() end

local function refresh()
    if KnoxMobile.UI.refresh then KnoxMobile.UI.refresh() end
end

local function phoneById(id)
    local p = me()
    return p and id and Phones.findById(p, id) or nil
end

-- Notifications ---------------------------------------------------------------------------------
local MESSAGES = Messages.notify

-- Notifications whose %1 is a code to put into words (Data/Messages.words): { word group, argument }.
local WORDED = {
    charge_started = { "Source", "source" }, charge_cannot = { "NoCharge", "reason" }, audio_noGear = { "Gear", "route" },
}

function Client.describe(args)
    local group = MESSAGES[args.kind]
    if args.kind == "texts" then
        if (args.count or 1) > 1 then return T("IGUI_KnoxMobile_NewTexts", "%1 new messages", args.count) end
        local preview = require("KnoxMobile/Core/CameraSpec").shown(tostring(args.preview or ""))
        return T("IGUI_KnoxMobile_NewText", "%1: %2", args.from or "?", preview)
    elseif args.kind == "unplugged" then
        return T("IGUI_KnoxMobile_Unplugged", "Unplugged: %1", Util.word("Unplug", args.reason))
    end
    local text = group and group[args.event]
    if not text then return nil end
    local key = "IGUI_KnoxMobile_" .. args.kind .. "_" .. tostring(args.event)
    local worded = WORDED[args.kind .. "_" .. tostring(args.event)]
    if worded then return T(key, text, Util.word(worded[1], args[worded[2]])) end
    -- Repeaters are numbered for players: "R3" reads "#3".
    if args.kind == "repeater" then return T(key, text, (tostring(args.id or "?"):gsub("^R", ""))) end
    return T(key, text, args.source or args.reason or args.number or args.id or args.route or "")
end

-- Mood (spec §9.6). Stats belong to the client in multiplayer, so changes happen here.
function Client.mood(stat, amount)
    local p = me()
    if not p or not CharacterStat[stat] then return end
    pcall(function()
        if amount > 0 then p:getStats():add(CharacterStat[stat], amount) else p:getStats():remove(CharacterStat[stat], -amount) end
    end)
end

-- Several lifts at once ({ stat = amount taken away }, Traits.callRelief / gameRelief).
function Client.relieve(lifts)
    for stat, amount in pairs(lifts or {}) do
        if amount > 0 then Client.mood(stat, -amount) end
    end
end

-- 0.3.0: hands-free calls (Java part 0.8, HandsFree): while a call is connected the Push to talk key counts as held.
-- Without ZombieBuddy, or with the option off, the talk key works as always.
function Client.handsFree(on)
    if not knoxHandsFree then return false end
    local want = on == true and KnoxMobile.Options ~= nil and KnoxMobile.Options.handsFree()
    local ok = pcall(knoxHandsFree, want)
    return ok and want
end

-- 0.3.0: the phone-line voice (Java part, CallVoice): the caller's voice through a narrow, gritty 1990s line.
function Client.phoneLine(partner, quality)
    if not knoxCallVoice then return false end
    local on = tonumber(partner) and partner >= 0 and KnoxMobile.Options ~= nil and KnoxMobile.Options.phoneLine()
    local ok = pcall(knoxCallVoice, on and partner or -1, tonumber(quality) or 1)
    return ok and on == true
end

function Client.toast(text, kind)
    if text and KnoxMobile.UI.toast then KnoxMobile.UI.toast(text, kind) end
end

-- Once-only notices (Util.SEEN), kept for this session, on the character and on the server's copy of the character,
-- which the server sends back on join (0.2.3). In multiplayer the client's copy of the character's mod data can be
-- replaced by the server's, and the first-phone hint came back every in-game minute (Workshop, 2026-10-26).
Client.seenNow = {} -- { [key] = the character that saw it this session }
function Client.seen(player, key)
    return Client.seenNow[key] == player or player:getModData()[key] == true
end

function Client.markSeen(player, key)
    Client.seenNow[key] = player
    player:getModData()[key] = true
    if isClient() then Net.toServer(player, "seen", { key = key }) end
end

-- One entry in a table the server keeps too (Util.KEPT, 0.2.4): the codes read for a phone, a dead owner's thread
-- read, a tape heard.
function Client.keep(player, key, entry, value)
    local md = player:getModData()
    if type(md[key]) ~= "table" then md[key] = {} end
    md[key][entry] = value
    if isClient() then Net.toServer(player, "keep", { key = key, entry = entry, value = value }) end
end

Net.onClient("seen", function(args)
    local p = me()
    if not p then return end
    local md = p:getModData()
    for _, key in ipairs(type(args.keys) == "table" and args.keys or {}) do
        if Util.SEEN[key] then md[key] = true end
    end
    -- What this copy of the character lost comes back; what it has and the server doesn't stays.
    for key in pairs(Util.KEPT) do
        local kept = type(args.kept) == "table" and args.kept[key]
        if type(kept) == "table" then
            if type(md[key]) ~= "table" then md[key] = {} end
            for entry, value in pairs(kept) do
                if md[key][entry] == nil then md[key][entry] = value end
            end
        end
    end
end)

Net.onClient("notify", function(args)
    -- The same notice on several phones at once (a carrier alert reaches every SIM) shows once (r8).
    -- Two texts from one sender on the same phone are two notices (final test: the second banner never showed).
    local text, t = Client.describe(args), getTimestampMs()
    local same = text == Client.lastNotice and args.phoneId ~= Client.lastNoticePhone and t - (Client.lastNoticeAt or 0) <= 3000
    if not same then Client.toast(text, args.kind) end
    Client.lastNotice, Client.lastNoticeAt, Client.lastNoticePhone = text, t, args.phoneId
    -- A text from a real person is the best thing that happens all day.
    if args.kind == "texts" and args.fromPlayer then Client.mood("UNHAPPINESS", -8 * Traits.moodScale(me(), "talk")) end
    -- Taking a stranger's phone home is worth something.
    if args.kind == "returned" then Client.mood("UNHAPPINESS", -25) end
    if KnoxMobile.Audio then KnoxMobile.Audio.onNotify(args, phoneById(args.phoneId)) end
    refresh()
end)

-- World and results ------------------------------------------------------------------------------
Net.onClient("world", function(args)
    KnoxMobile.world.seed = args.seed or KnoxMobile.world.seed
    KnoxMobile.world.repeaters = args.repeaters or {}
    KnoxMobile.world.debugTowers = args.debugTowers
    KnoxMobile.world.storyShift = args.storyShift or 0
    KnoxMobile.world.voice = args.voice ~= false
    KnoxMobile.world.sites = args.sites or {} -- cell sites on generator power (Core/CellSites)
    KnoxMobile.world.boosters = args.boosters or {} -- 0.3.0: home signal boosters (Core/Boosters)
    -- 0.3.0: the server's sites for maps beyond vanilla Kentucky (the server already applied them in single player).
    if isClient() then require("KnoxMobile/Game/MapNetwork").apply(args.mapSites) end
    refresh()
end)

-- Private repeater passwords this character knows (the status bar needs them to show service).
-- Phone > Add a contact, as the server saw it (0.2.4).
Net.onClient("contactSaved", function(args)
    local name = tostring(args.name or "")
    if args.ok then
        Client.toast(Util.text("IGUI_KnoxMobile_ContactSaved", "Saved %1 to your contacts", name))
    elseif args.why == "already saved" then
        Client.toast(Util.text("IGUI_KnoxMobile_ContactExists", "That number is already in your contacts"))
    elseif args.why == "contact list full" then
        Client.toast(Util.text("IGUI_KnoxMobile_ContactsFull", "The SIM's contact list is full"))
    else
        Client.toast(Util.text("IGUI_KnoxMobile_ContactNameBad", "A contact's name is 1 to 40 letters"))
    end
    refresh()
end)

Net.onClient("passwords", function(args)
    local p = me()
    if p and type(args.list) == "table" then p:getModData().KnoxMobilePasswords = args.list end
    refresh()
end)

Net.onClient("textResult", function(args)
    if args.status == "queued" then
        Client.toast(T("IGUI_KnoxMobile_TextQueued", "Queued. It will send when they have service."))
    elseif args.status == "failed" then
        Client.toast(T("IGUI_KnoxMobile_TextFailed", "Not sent: %1", Util.word("TextFail", args.reason)))
    elseif args.page then
        Client.toast(T("IGUI_KnoxMobile_PageSent", "Page sent"))
    end
    refresh()
end)

Net.onClient("unlockResult", function(args)
    Client.unlock[args.phoneId] = args.result
    Client.unlockLeft[args.phoneId] = args.left
    if args.result == "lockedOut" then
        Client.toast(T("IGUI_KnoxMobile_LockedOut", "Too many tries. Locked for an hour."))
    elseif not (KnoxMobile.UI and KnoxMobile.UI.isOpen and KnoxMobile.UI.isOpen()) then
        -- A code tried from the right-click menu (0.2.2): the phone isn't open, so say how it went.
        if args.result == "ok" then
            Client.toast(T("IGUI_KnoxMobile_Unlocked", "Unlocked."))
        elseif args.result == "wrong" and args.left then
            Client.toast(T("IGUI_KnoxMobile_WrongPinLeft", "Wrong PIN, %1 tries left", args.left))
        end
    end
    refresh()
end)

Net.onClient("debugDone", function()
    -- With the phone open the "Done" banner only pushed away the notification the debug action caused (r8).
    if not (KnoxMobile.UI.isOpen and KnoxMobile.UI.isOpen()) then Client.toast(T("IGUI_KnoxMobile_DebugDone", "Done")) end
    refresh()
end)

-- Debug answers worth reading (admin only, English like the rest of the debug menu).
Net.onClient("debugInfo", function(args)
    for _, line in ipairs(type(args.lines) == "table" and args.lines or {}) do Client.toast(tostring(line)) end
end)

-- Calls ------------------------------------------------------------------------------------------
Net.onClient("incomingCall", function(args)
    Client.call = { id = args.callId, number = args.from, phoneId = args.phoneId, status = "incoming" }
    local phone = phoneById(args.phoneId)
    local state = phone and Phones.get(phone)
    local name = args.from
    if state and state.sim then
        for _, c in ipairs(state.sim.contacts or {}) do if c.number == args.from then name = c.name end end
    end
    Client.call.name = name
    Client.toast(T("IGUI_KnoxMobile_IncomingCall", "Incoming call: %1", name), "call")
    if KnoxMobile.Audio then KnoxMobile.Audio.startRing(phone) end
    refresh()
end)

Net.onClient("callRinging", function(args)
    -- From a payphone there is no phone in hand: the payphone's menu hangs up.
    Client.call = { id = args.callId, number = args.to, status = "outgoing", payphone = args.payphone == true,
        phoneId = not args.payphone and Client.dialingPhone or nil }
    -- The payphone side is kept apart: calling your own phone from a payphone replaces Client.call with the
    -- incoming call, and the payphone still has to hang up (r7).
    if args.payphone then
        Client.payphoneCall = { id = args.callId, number = args.to }
        Client.toast(T("IGUI_KnoxMobile_PayphoneRinging", "Ringing %1...", args.to), "call")
    end
    refresh()
end)

Net.onClient("callStart", function(args)
    if not Client.call or Client.call.id ~= args.callId then
        Client.call = { id = args.callId }
    end
    Client.call.status = "active"
    Client.call.channel = args.channel
    Client.call.talkingSince = getTimestampMs() -- a talk lifts the mood when it ends (Traits.callRelief)
    -- 0.3.4: one line before each step of a connecting call, so a console.txt that stops short names the step
    -- (Workshop, Rosemberg 2026-11-23: answering a call crashed his game on his own server).
    Util.log("call connected: partner", tostring(args.partner), "channel", tostring(args.channel),
        "hands-free part", tostring(knoxHandsFree ~= nil), "phone-line part", tostring(knoxCallVoice ~= nil))
    Client.handsFree(true)
    Client.phoneLine(args.partner, args.quality)
    Util.log("call connected: tuning the call's radio")
    if KnoxMobile.Audio then
        KnoxMobile.Audio.stopRing()
        KnoxMobile.Audio.startCall(args.channel, phoneById(Client.call.phoneId))
    end
    refresh()
end)

-- A phone ringing in a zombie's pocket nearby (server Ringing.lua): a few rings from where it stood, then quiet.
Client.ringsAt = {}
Net.onClient("ringAt", function(args)
    if not tonumber(args.x) then return end
    Client.ringsAt[#Client.ringsAt + 1] = { x = args.x, y = args.y, z = args.z or 0, left = args.rings or 4, at = 0 }
end)

-- The server keeps no zombie list (a dedicated server): this client picks one it sees near the player, and says where.
Net.onClient("ringPick", function()
    local p = me()
    local list = p and getCell() and getCell():getZombieList()
    if not list then return end
    local ALife = require "KnoxMobile/Game/ALife"
    local found = {}
    for i = 0, list:size() - 1 do
        local z = list:get(i)
        local d = math.max(math.abs(z:getX() - p:getX()), math.abs(z:getY() - p:getY()))
        if d >= 6 and d <= 35 and not z:isDead() and not ALife.isNPC(z) then found[#found + 1] = z end
    end
    if #found == 0 then return end
    local z = found[ZombRand(#found) + 1]
    Net.toServer(p, "ringPicked", { x = math.floor(z:getX()), y = math.floor(z:getY()), z = math.floor(z:getZ()) })
end)

Tick.add("rings in the dark", function()
    if #Client.ringsAt == 0 then return end
    local t = getTimestampMs()
    for i = #Client.ringsAt, 1, -1 do
        local r = Client.ringsAt[i]
        if t >= r.at then
            local emitter = getWorld():getFreeEmitter(r.x + 0.5, r.y + 0.5, r.z)
            if emitter then emitter:playSound("KnoxMobileRing") end
            r.left, r.at = r.left - 1, t + 3200
            if r.left <= 0 then table.remove(Client.ringsAt, i) end
        end
    end
end, 100)

Net.onClient("callEnd", function(args)
    if Client.payphoneCall and Client.payphoneCall.id == args.callId then Client.payphoneCall = nil end
    if KnoxMobile.Audio then KnoxMobile.Audio.stopRing(); KnoxMobile.Audio.endCall() end
    local wasIncoming = Client.call and Client.call.status == "incoming"
    local since = Client.call and Client.call.talkingSince
    Client.call = nil
    Client.handsFree(false)
    Client.phoneLine(-1, 1)
    if since then Client.relieve(Traits.callRelief(me(), (getTimestampMs() - since) / 1000)) end
    if args.reason == "missed" and wasIncoming then
        Client.toast(T("IGUI_KnoxMobile_MissedCall", "Missed call"), "call")
    elseif args.reason == "dropped" then
        Client.toast(T("IGUI_KnoxMobile_CallDropped", "Call dropped. The network is jammed."), "call")
    elseif args.reason == "storm" then
        Client.toast(T("IGUI_KnoxMobile_CallStorm", "Call dropped. The storm took the signal."), "call")
    else
        Client.toast(T("IGUI_KnoxMobile_CallEnded", "Call ended"), "call")
    end
    refresh()
end)

Net.onClient("callFailed", function(args)
    Client.call = nil
    local known = MESSAGES.callFailed[args.reason]
    Client.toast(known and T("IGUI_KnoxMobile_callFailed_" .. tostring(args.reason), known)
        or T("IGUI_KnoxMobile_CallFailed", "Call failed"), "call")
    -- Once a game: why a number can't be reached.
    if args.reason == "unreachable" and not Client.unreachableHinted then
        Client.unreachableHinted = true
        Client.toast(T("IGUI_KnoxMobile_UnreachableHint",
            "Their phone may be off, dead, or out of range. A text may still get through."), "call")
    end
    refresh()
end)

-- A call nobody plays (Server npcCall: your family, other known numbers, a payphone): it rings, then their voicemail
-- greeting or a few words from them show as the call's captions, one after another; then it ends. Hanging up ends it
-- at once. A payphone just rings.
Client.scripted = nil
Net.onClient("callScripted", function(args)
    local lines = {}
    for part in tostring(args.lines or ""):gmatch("[^/]+") do
        local l = part:match("^%s*(.-)%s*$")
        if l ~= "" then lines[#lines + 1] = l end
    end
    Client.call = { id = -2, number = args.to, name = args.name, status = "outgoing", scripted = true,
        phoneId = Client.dialingPhone }
    local t = getTimestampMs()
    local ring = args.kind == "answer" and (2500 + ZombRand(3000)) or (7000 + ZombRand(5000))
    Client.scripted = { connectAt = args.kind ~= "noAnswer" and t + ring or nil, endAt = args.kind == "noAnswer" and t + 25000 or nil,
        lines = lines, kind = args.kind, ask = args.ask }
    refresh()
end)

Tick.add("scripted call", function()
    local s = Client.scripted
    if not s then return end
    if not (Client.call and Client.call.scripted) then Client.scripted, Client.callCaption = nil, nil; return end
    local t = getTimestampMs()
    if s.connectAt and t >= s.connectAt then
        s.connectAt, s.nextLine, s.line = nil, t, 0
        Client.call.status = "active"
        refresh()
    end
    if s.nextLine and t >= s.nextLine then
        s.line = s.line + 1
        local l = s.lines[s.line]
        Client.callCaption = l
        if l then
            -- The open phone shows the caption on its call screen when all of it fits there (UI/Phone.lua); else it's
            -- a popup that keeps four lines (0.2.3: a banner of three, fewer at the Large size, cut it off).
            local UI = KnoxMobile.UI
            if not (UI.callCaptionFits and UI.callCaptionFits(l)) then Client.toast(l, "caption") end
            s.nextLine = t + math.max(2500, #l * 70)
        else
            s.nextLine, s.endAt = nil, t + 800
        end
    end
    if s.endAt and t >= s.endAt then
        Client.scripted, Client.call, Client.callCaption = nil, nil, nil
        -- After 0.3.0: WKNX's request line takes your message after the beep (server/Wknx.lua).
        if s.ask == "wknx" and s.kind ~= "noAnswer" then Client.askWknx() end
        Client.toast(s.kind == "noAnswer" and T("IGUI_KnoxMobile_NoAnswer", "No answer")
            or T("IGUI_KnoxMobile_CallEnded", "Call ended"), "call")
        refresh()
    end
end, 100)

function Client.askWknx()
    local w, h = 360, 150
    local box = ISTextBox:new((getCore():getScreenWidth() - w) / 2, (getCore():getScreenHeight() - h) / 2, w, h,
        T("IGUI_KnoxMobile_WknxAsk", "After the beep (a song request or a message for the county):"), "", nil,
        function(_, button)
            if button.internal ~= "OK" then return end
            local text = button.parent.entry:getText()
            if text and text ~= "" then Net.toServer(me(), "wknxMessage", { text = text:sub(1, 200) }) end
        end)
    box:initialise()
    box:addToUIManager()
end

function Client.placeCall(phone, number)
    Client.dialingPhone = phone:getID()
    Net.toServer(me(), "placeCall", { phoneId = phone:getID(), to = number })
end

function Client.answer()
    if Client.call then Net.toServer(me(), "answerCall", { callId = Client.call.id }) end
end

-- Hang up the payphone's receiver (its menu); the phone's own side of the same call ends with it.
function Client.hangUpPayphone()
    local pc = Client.payphoneCall
    if not pc then return end
    Client.payphoneCall = nil
    Net.toServer(me(), "endCall", { callId = pc.id })
    if Client.call and Client.call.id == pc.id then
        if KnoxMobile.Audio then KnoxMobile.Audio.stopRing(); KnoxMobile.Audio.endCall() end
        Client.call = nil
    end
    refresh()
end

function Client.hangUp()
    if Client.call then
        if not Client.call.scripted then Net.toServer(me(), "endCall", { callId = Client.call.id }) end
        Client.scripted = nil
        if KnoxMobile.Audio then KnoxMobile.Audio.stopRing(); KnoxMobile.Audio.endCall() end
        Client.call = nil
        refresh()
    end
end

function Client.setting(phone, key, value)
    Net.toServer(me(), "phoneSetting", { phoneId = phone:getID(), key = key, value = value })
end

-- StartingPhone = PickAtCreation: the server asks which phone to start with (spec §4.4).
Net.onClient("pickPhone", function(args)
    if KnoxMobile.UI.showPicker then KnoxMobile.UI.showPicker(args.models or {}) end
end)

function Client.pickPhone(modelId, color)
    Net.toServer(me(), "pickPhone", { model = modelId, color = color })
end

-- Join, new characters and picked-up phones ------------------------------------------------------
local function hello()
    local p = me()
    if not p then return end
    Net.toServer(p, "hello", {})
    Net.toServer(p, "newCharacter", {})
end

Events.OnGameStart.Add(Util.safe("hello", hello))

-- One line in console.txt proving the client side loaded: apps per family and the UI pieces.
Events.OnGameBoot.Add(Util.safe("client ready", function()
    local counts = {}
    for _, f in ipairs({ "SegmentLCD", "ModernAndroid" }) do counts[#counts + 1] = f .. " " .. #KnoxMobile.Apps.forFamily(f) end
    Util.log("client ready; apps:", table.concat(counts, ", "), "; phone UI", KnoxMobilePhonePanel ~= nil,
        "; audio", KnoxMobile.Audio ~= nil, "; actions", KnoxMobileAction ~= nil)
end))
-- On a server the new character's inventory reaches the client a moment after it is created: the starting SIM
-- and phone are asked for a few seconds later there, so they land in an inventory the client has.
local newCharacterAt = nil
Events.OnCreatePlayer.Add(Util.safe("new player", function(_, player)
    if not (player and player == me()) then return end
    if isClient() then newCharacterAt = getTimestampMs() + 3000 else Net.toServer(player, "newCharacter", {}) end
end))
Tick.add("new player (server)", function()
    if not newCharacterAt or getTimestampMs() < newCharacterAt then return end
    newCharacterAt = nil
    local p = me()
    if p then Net.toServer(p, "newCharacter", {}) end
end, 500)

-- A phone that appears in our inventory catches up on the drain it missed while lying around.
Events.EveryOneMinute.Add(Util.safe("picked up phones", function()
    local p = me()
    if not p or p:isDead() then return end
    local seen = {}
    local any = false
    for _, item in ipairs(Phones.inventoryPhones(p)) do
        local id = item:getID()
        seen[id] = true
        any = true
        if not Client.knownPhones[id] then Net.toServer(p, "pickedUp", { phoneId = id }) end
    end
    Client.knownPhones = seen
    -- First phone this character ever carries: say how to use it, once (Client.markSeen).
    if any and not Client.seen(p, "KnoxMobileHinted") then
        Client.markSeen(p, "KnoxMobileHinted")
        local key = getKeyName and getKeyName(KnoxMobile.Options.openKey()) or "K"
        Client.toast(T("IGUI_KnoxMobile_HintShort", "Press %1 for your phone. Right-click for more.", key))
    end
end))

return Client
