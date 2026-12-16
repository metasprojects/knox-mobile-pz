-- Server: command handlers, timers, repeaters, calls, new characters, phones on zombies (spec §7, §9.7, §13).
-- Runs on a dedicated server and in single player.
local Calls = require "KnoxMobile/Core/Calls"
local Sim = require "KnoxMobile/Core/Sim"
local MessageQueue = require "KnoxMobile/Core/MessageQueue"
local Repeaters = require "KnoxMobile/Core/Repeaters"
local Rng = require "KnoxMobile/Core/Rng"
local Loot = require "KnoxMobile/Core/Loot"
local Period = require "KnoxMobile/Core/Period"
local Story = require "KnoxMobile/Core/Story"
local Lang = require "KnoxMobile/Core/Lang"
local FamilyCall = require "KnoxMobile/Core/FamilyCall"
local Damage = require "KnoxMobile/Core/Damage"
local AudioGear = require "KnoxMobile/Core/AudioGear"
local Upkeep = require "KnoxMobile/Core/Upkeep"
local Power = require "KnoxMobile/Core/Power"
local ItemIds = require "KnoxMobile/ItemIds"
local Accessories = require "KnoxMobile/Data/Accessories"
local Phones = require "KnoxMobile/Game/Phones"
local WorldModel = require "KnoxMobile/Game/WorldModel"
local Util = require "KnoxMobile/Game/Util"
local ALife = require "KnoxMobile/Game/ALife"
local FactionChatter = require "KnoxMobile/Core/FactionChatter"
local ClanChatter = require "KnoxMobile/Core/ClanChatter"
local Photos = require "KnoxMobile/Core/Photos"
local Cordon = require "KnoxMobile/Core/Cordon"
local Memos = require "KnoxMobile/Core/Memos"
local Airtime = require "KnoxMobile/Core/Airtime"
local Registry = require "KnoxMobile/Core/Registry"
local Bandits = require "KnoxMobile/Game/Bandits"
local Names = require "KnoxMobile/Story/Names"
local PhoneState = require "KnoxMobile/Core/PhoneState"
local Net = require "KnoxMobile/Game/Net"
local State = require "KnoxMobile/State"
local Messaging = require "KnoxMobile/Messaging"
local CameraSpec = require "KnoxMobile/Core/CameraSpec"
local PhoneTick = require "KnoxMobile/PhoneTick"
local HuntWorld = require "KnoxMobile/Hunt"
local Pagers = require "KnoxMobile/Pagers"
local Tick = require "KnoxMobile/Game/Tick"
local Recordings = require "KnoxMobile/Core/Recordings"
local Mod = require "KnoxMobile/Core/Mod"
local Machine = require "KnoxMobile/Core/Machine"
local Burners = require "KnoxMobile/Burners"
local Payphones = require "KnoxMobile/Payphones"
local ClueWorld = require "KnoxMobile/ClueWorld"

local Server = {}
KnoxMobile.Server = Server

local function phoneOf(player, args)
    local item = args and args.phoneId and Phones.findById(player, args.phoneId)
    if not item or not Phones.isPhone(item) then return nil end
    local state, model = Phones.get(item)
    return item, state, model
end

local function broadcastWorld() Net.toAll("world", State.worldMessage()) end

-- setup(item) runs before the item is sent to the client, so its name and data arrive with it.
local function addItem(player, fullType, setup)
    local inv = player:getInventory()
    local item = inv:AddItem(fullType)
    if item then
        if setup then setup(item) end
        if isServer() then sendAddItemToContainer(inv, item) end
    end
    return item
end
Server.addItem = addItem

-- Into the character's wallet when they carry one (spec §4.5, "starts with their own SIM in their wallet").
local function addToWallet(player, fullType, setup)
    local wallet = player:getInventory():getFirstEvalRecurse(function(it)
        return tostring(it:getFullType()):find("^Base%.Wallet") ~= nil and it.getInventory ~= nil
    end)
    -- On a server the new character's wallet may not be on the client yet, and an item put in it never arrived
    -- (second pass: the hosted character had no SIM): there it goes in the main inventory.
    if not wallet or isServer() then return addItem(player, fullType, setup) end
    local inv = wallet:getInventory()
    local item = inv:AddItem(fullType)
    if item then
        if setup then setup(item) end
        if isServer() then sendAddItemToContainer(inv, item) end
    end
    return item
end

-- A phone of your own comes with your own SIM already in it: the SIM you carry (in your wallet or bag)
-- moves into the phone. A phone that already has a SIM, or a player with no SIM of their own, is left alone.
local function fitOwnSim(player, phone)
    local state = Phones.get(phone)
    if not state or state.sim then return end
    local key = Util.playerKey(player)
    local simItem = player:getInventory():getFirstEvalRecurse(function(it)
        return Phones.isSim(it) and Phones.simData(it).owner == key
    end)
    if not simItem then return end
    state.sim = PhoneState.copy(Phones.simData(simItem))
    local c = simItem:getContainer()
    if c then
        c:Remove(simItem)
        sendRemoveItemFromContainer(c, simItem)
    end
end
Server.fitOwnSim = fitOwnSim

-- Single player, once per character: an older build keyed this character by "Bob", its username or its player number
-- (Util.playerKey). The own SIMs it carries under one of those keys become its own again, with what was keyed the
-- same way: its number and identity, its family hunt site, its repeaters and its Classifieds listings (r8: an r7 save
-- got a third own SIM). Keys no SIM it carries uses are left alone: they may be a dead character's.
function Server.adoptLegacy(player)
    local md = player:getModData()
    local legacy = md.KnoxMobileLegacy
    md.KnoxMobileLegacy = nil
    if type(legacy) ~= "table" then return end
    local key = Util.playerKey(player)
    local old, found = {}, {}
    for _, k in pairs(legacy) do
        if type(k) == "string" and k ~= "" and k ~= key then old[k] = true end
    end
    local function take(sim)
        if type(sim) == "table" and sim.owner and old[sim.owner] then
            found[sim.owner] = true
            sim.owner = key
            return true
        end
        return false
    end
    local loose = player:getInventory():getAllEvalRecurse(function(it) return Phones.isSim(it) end)
    for i = 0, loose:size() - 1 do take(Phones.simData(loose:get(i))) end
    for _, phone in ipairs(Phones.inventoryPhones(player)) do
        local state = Phones.get(phone)
        if state and take(state.sim) then Phones.save(phone, player) end
    end
    if Util.isEmpty(found) then return end
    local st = State.get()
    local board = require("KnoxMobile/SocialData").data().board
    for k in pairs(found) do
        if st.players[k] ~= nil and st.players[key] == nil then st.players[key] = st.players[k] end
        st.players[k] = nil
        for site, v in pairs(st.huntTaken) do if v == k then st.huntTaken[site] = key end end
        for _, rep in ipairs(st.repeaters) do if rep.owner == k then rep.owner = key end end
        if board then
            for _, post in ipairs(board.posts or {}) do if post.key == k then post.key = key end end
        end
        Util.log("adopted what an older build keyed as", k, "for", key)
    end
end

Events.OnGameStart.Add(Util.safe("adopt older keys", function()
    if not Util.isSingleplayer() then return end
    for _, p in ipairs(Util.players()) do Util.playerKey(p); Server.adoptLegacy(p) end
end))

local function giveStartingPhone(player, model, rng, color)
    if not model then return end
    color = color or (rng and rng:pick(model.colors)) or model.colors[1]
    addItem(player, ItemIds.full(ItemIds.phone(model, color)), function(phone)
        phone:getModData().KnoxMobileOrigin = "start"
        Phones.get(phone)
        fitOwnSim(player, phone)
    end)
end

-- Join -----------------------------------------------------------------------------------------
Net.onServer("hello", function(player)
    -- Nobody is cranking on join. A save or disconnect mid-crank leaves the flag on, and it would charge forever.
    player:getModData().KnoxMobileCranking = nil
    Net.toClient(player, "world", State.worldMessage())
    local passwords = player:getModData().KnoxMobilePasswords
    if type(passwords) == "table" then Net.toClient(player, "passwords", { list = passwords }) end
    -- The once-only notices this character has seen, in case the client's copy of the character lost them.
    local seen = {}
    for key in pairs(Util.SEEN) do
        if player:getModData()[key] == true then seen[#seen + 1] = key end
    end
    -- And what it has come across (0.2.4).
    local kept, any = {}, false
    for key in pairs(Util.KEPT) do
        local t = player:getModData()[key]
        if type(t) == "table" and not Util.isEmpty(t) then kept[key], any = t, true end
    end
    if #seen > 0 or any then Net.toClient(player, "seen", { keys = seen, kept = kept }) end
    Messaging.deliverTo(player)
end)

-- A once-only notice the client has shown (client Client.markSeen), kept on the server's copy of the character too,
-- so mod data the server sends the client never brings it back (0.2.3).
Net.onServer("seen", function(player, args)
    if Util.SEEN[args.key] then player:getModData()[args.key] = true end
end)

-- What the client keeps (Util.KEPT, client Client.keep): a code is a list of { pin, label }, the rest are true.
local function keptValue(key, value)
    if key ~= "KnoxMobileKnownPins" then return value == true or nil end
    if type(value) ~= "table" then return nil end
    local list = {}
    for i, e in ipairs(value) do
        if i > 10 then break end
        if type(e) == "table" and type(e.pin) == "string" and e.pin:match("^%d%d%d%d$") then
            list[#list + 1] = { pin = e.pin, label = type(e.label) == "string" and e.label:sub(1, 60) or nil }
        end
    end
    return #list > 0 and list or nil
end

-- One entry of what a character has come across, kept on the server's copy too (0.2.4), up to the key's cap.
Net.onServer("keep", function(player, args)
    local cap, entry = Util.KEPT[args.key], args.entry
    if not cap or type(entry) ~= "string" or entry == "" or #entry > 64 then return end
    local value = keptValue(args.key, args.value)
    if value == nil then return end
    local md = player:getModData()
    if type(md[args.key]) ~= "table" then md[args.key] = {} end
    local t = md[args.key]
    if t[entry] == nil then
        local n = 0
        for _ in pairs(t) do n = n + 1 end
        if n >= cap then return end
    end
    t[entry] = value
end)

-- Phone > Add a contact (0.2.4, a Workshop request: "a way to add someone as a contact so I don't need to memorize
-- their numbers"): onto the SIM in that phone, which keeps its contacts wherever it goes.
Net.onServer("addContact", function(player, args)
    local item, state = phoneOf(player, args)
    if not item or not state.sim then return end
    local name = type(args.name) == "string" and args.name:match("^%s*(.-)%s*$") or ""
    local number = type(args.number) == "string" and Sim.dialable(args.number) or nil
    if name == "" or not number then return end
    local ok, why = Sim.addContact(state.sim, name, number)
    if ok then Phones.save(item, player) end
    Net.toClient(player, "contactSaved", { name = name, ok = ok == true, why = why })
end)

-- Multiplayer: everyone hears whose phone screen is on, for the glow others see (client/KnoxMobile/Glow.lua).
local function tellGlow(player, on)
    if not isServer() then return end
    local id = player:getOnlineID()
    for _, p in ipairs(Util.players()) do
        if p ~= player then Net.toClient(p, "screenGlow", { id = id, on = on }) end
    end
end

Net.onServer("activity", function(player, args)
    local key = Util.playerKey(player)
    if args.closed then
        if PhoneTick.activity[key] then tellGlow(player, false) end
        PhoneTick.activity[key] = nil
        return
    end
    if not PhoneTick.activity[key] then tellGlow(player, true) end
    local allowed = { idle = true, screen = true, audio = true, games = true, video = true }
    PhoneTick.activity[key] = {
        phoneId = args.phoneId, state = allowed[args.state] and args.state or "screen",
        flashlight = args.flashlight == true, noService = args.noService == true,
    }
end)

Net.onServer("pickedUp", function(player, args)
    local item = args.phoneId and Phones.findById(player, args.phoneId)
    if item and Phones.isPhone(item) then
        PhoneTick.catchUp(player, item)
        Messaging.deliverTo(player)
    end
end)

-- Texts ----------------------------------------------------------------------------------------
Net.onServer("sendText", function(player, args)
    local item = phoneOf(player, args)
    if not item then return end
    -- A pager number (or the Messages app's "Send page") goes to the pager path: numbers only.
    if args.page == true or Pagers.isPagerNumber(args.to) then
        local status, reason = Pagers.send(player, item, args.to, args.body)
        Net.toClient(player, "textResult", { status = status, reason = reason, to = args.to, page = true })
        return
    end
    local _, tState, tModel = phoneOf(player, args)
    local prepaid = Airtime.isPrepaid(tModel)
    if prepaid and not Airtime.canUse(tState, args.to) then
        Net.toClient(player, "textResult", { status = "failed", reason = "noAirtime", to = args.to })
        return
    end
    -- 0.3.0: "[Loc]" (Share my location) carries where the sender really stands (Core/Locate).
    local Locate = require "KnoxMobile/Core/Locate"
    local note = Locate.isAsk(args.body)
    if note then args.body = Locate.text(player:getX(), player:getY(), note) end
    local status, reason = Messaging.sendText(player, item, args.to, args.body)
    if prepaid and status ~= "failed" then Airtime.charge(tState, Airtime.TEXT); Phones.save(item, player) end
    Net.toClient(player, "textResult", { status = status, reason = reason, to = args.to })
end)

-- Phone settings: battery saver, sound mode, PIN set and unlock (spec §6.2, §8.5) ------------------
local SOUND_MODES = { ring = true, vibrate = true, silent = true }
local AUDIO_ROUTES = { speaker = true, earbuds = true, oneEarbud = true, headphones = true }
local RINGTONES = { classic = true, chiptune = true, custom = true, brand = true }
local Composer = require "KnoxMobile/Core/Composer"
local WALLPAPERS = 6

Net.onServer("phoneSetting", function(player, args)
    local item, state, model = phoneOf(player, args)
    if not item then return end
    local now = Util.nowMinutes()
    if args.key == "saver" then
        state.power.saver = args.value == true and (model.family == "ModernAndroid" or model.family == "ModernPear")
    elseif args.key == "soundMode" and SOUND_MODES[args.value] then
        state.look.soundMode = args.value
    elseif args.key == "setPin" then
        if state.security.locked or not Phones.pinsOn() then return end
        if args.value == nil or args.value == "" then
            state.security.pin = nil
        elseif type(args.value) == "string" and args.value:match("^%d%d%d%d$") then
            state.security.pin = args.value
        end
    elseif args.key == "lock" then
        if state.security.pin and Phones.pinsOn() then state.security.locked = true end
    elseif args.key == "unlock" then
        -- The PIN pad only shows on a running phone. An off found phone has no PIN yet, so "unlock" would skip it.
        if not state.power.on then return end
        local sec = state.security
        local result
        if sec.lockoutUntil and now < sec.lockoutUntil then
            result = "lockedOut"
        elseif not sec.pin or args.value == sec.pin then
            sec.locked, sec.failedAttempts = false, 0
            result = "ok"
        else
            sec.failedAttempts = (sec.failedAttempts or 0) + 1
            if sec.failedAttempts >= 5 then
                sec.lockoutUntil, sec.failedAttempts = now + 60, 0
                result = "lockedOut"
            else
                result = "wrong"
            end
        end
        -- left: the tries before the hour's lockout (0.2.2: the lock screen says how many).
        Net.toClient(player, "unlockResult", { phoneId = item:getID(), result = result,
            left = result == "wrong" and (5 - (sec.failedAttempts or 0)) or nil })
    elseif args.key == "photo" and type(args.value) == "string" and #args.value > 0 and #args.value <= 160 then
        -- A photo of your own without the Java part (Photos: + Take a photo): its caption, kept on the phone, as
        -- many as the phone's memory holds (Core/CameraSpec).
        state.contents.photos = state.contents.photos or {}
        local spec = CameraSpec.forFamily(model.family)
        local full = #state.contents.photos >= (spec and spec.max or 50)
        Net.toClient(player, "photoSaved", { ok = not full, phoneId = item:getID() })
        if full then return end
        local day, minute = Messaging.stamp()
        table.insert(state.contents.photos, { text = args.value, day = day, minute = minute })
    elseif args.key == "audioRoute" and AUDIO_ROUTES[args.value] then
        -- The gear has to fit this phone's plug (spec §9.2): 3.5 mm until about 2016, Pear plug, USB-C, wireless.
        local gear, dongle = Phones.audioGear(player)
        if AudioGear.choose(model, gear, args.value, { dongle = dongle }) then
            state.look.audioRoute = args.value
        else
            Net.toClient(player, "notify", { kind = "audio", event = "noGear", route = args.value, phoneId = item:getID() })
            return
        end
    elseif args.key == "ringtone" and RINGTONES[args.value] then
        if args.value == "chiptune" and model.family == "SegmentLCD" then return end
        if args.value == "custom" and not state.look.tune then return end
        if args.value == "brand" and not require("KnoxMobile/Core/BrandTones").forModel(model) then return end
        state.look.ringtone = args.value
    elseif args.key == "tune" and type(args.value) == "string" and #args.value <= 240 then
        -- The ringtone composer (Core/Composer): a tune that parses becomes this phone's ringtone.
        if not Composer.parse(args.value) then return end
        state.look.tune, state.look.ringtone = args.value, "custom"
    elseif args.key == "wallpaper" and tonumber(args.value) then
        local family = Phones.registry:family(model.family)
        local n = math.floor(tonumber(args.value))
        if not (family and family.wallpapers) or n < 0 or n > WALLPAPERS then return end
        state.look.wallpaper = n > 0 and n or nil
        state.look.wallpaperPhoto = nil
    elseif args.key == "wallpaperPhoto" and CameraSpec.validId(args.value) then
        -- One of the phone's own photos as its wallpaper (Photos: Set as wallpaper).
        local family = Phones.registry:family(model.family)
        local have = false
        for _, p in ipairs(state.contents.photos or {}) do if p.id == args.value then have = true end end
        if not (family and family.wallpapers and have) then return end
        state.look.wallpaperPhoto = args.value
    elseif args.key == "volume" and tonumber(args.value) then
        state.look.volume = math.max(0, math.min(1, tonumber(args.value)))
    elseif args.key == "ice" then
        -- In case of emergency (0.2.0): one of the SIM's contacts, shown on the lock screen for whoever finds the phone.
        state.ice = nil
        for _, c in ipairs(state.sim and state.sim.contacts or {}) do
            if c.number == args.value then state.ice = { name = c.name, number = c.number } end
        end
    elseif args.key == "markRead" then
        for _, conv in ipairs(state.contents.texts) do
            for _, m in ipairs(conv.messages) do m.unread = nil end
        end
    else
        return
    end
    Phones.save(item, player)
end)

-- "Look at the back" (0.2.2): someone else's locked phone, turned over. The code is there when its clue is "tape",
-- and on every locked found phone the clue code never saw (from before 0.2.2, or a container it missed).
Net.onServer("lookBack", function(player, args)
    local item, state = phoneOf(player, args)
    if not item then return end
    local md = item:getModData()
    local clue = type(md.KnoxMobileClue) == "table" and md.KnoxMobileClue or nil
    if not clue and state.security.locked and state.owner and state.owner.kind == "generated" then
        clue = ClueWorld.ensure(item, state.security.pin)
        if not state.security.pin and state.power.on then state.security.pin = clue.pin end
    end
    local text = clue and clue.kind == "tape" and ClueWorld.tapeText(item, clue.pin) or nil
    Phones.save(item, player)
    Net.toClient(player, "lookBack", { phoneId = item:getID(), text = text, pin = text and clue.pin or nil })
end)

-- Calls (spec §9.7) ----------------------------------------------------------------------------

local function contactName(state, number)
    for _, c in ipairs(state.sim and state.sim.contacts or {}) do
        if c.number == number then return c.name end
    end
    return nil
end

local function payphoneNumber(md, number)
    for _, n in pairs(md.payphones or {}) do
        if n == number then return true end
    end
    return false
end

-- A number no player has (Core/FamilyCall): your family pick up now and then, ring out to voicemail, or can't be
-- reached; other numbers the world knows ring out or can't be reached; a payphone rings with nobody there; a number
-- nobody was ever given isn't in service. A call that rings goes to the phone as captions ("callScripted").
local function npcCall(player, item, state, to, fail)
    local md = State.get()
    local now = Util.nowDay() + (md.storyShift or 0)
    local rng = Rng.new(tostring(md.seed) .. ":ring:" .. tostring(to) .. ":" .. Util.nowMinutes())
    local plan = md.story[state.sim.number]
    local member = plan and FamilyCall.member(plan, to)
    local label = contactName(state, to)
    local kind, lines
    if member then
        local person = plan.hunt and plan.hunt.people and plan.hunt.people[member]
        local first = person and person.first or label or "me"
        local you = plan.hunt and plan.hunt.player and plan.hunt.player.first or Lang.t("honey")
        local place = Lang.t(Messaging.familyPlace(plan))
        local function fill(s)
            s = s:gsub("{label}", function() return label or first end)
            s = s:gsub("{first}", function() return first end)
            s = s:gsub("{you}", function() return you end)
            s = s:gsub("{place}", function() return place end)
            return Lang.tidy(s)
        end
        kind, lines = FamilyCall.outcome(rng, plan, member, now, fill, Util.settings().NetworkCongestion == false)
    elseif payphoneNumber(md, to) then
        kind = "noAnswer"
    elseif md.numbers.issued[to] and not Burners.retired(to) then
        local odds = FamilyCall.OTHER
        if Util.settings().NetworkCongestion == false then odds = FamilyCall.withoutBusy(odds) end
        kind = FamilyCall.roll(rng, odds)
        if kind == "voicemail" then lines = Lang.t(FamilyCall.GENERIC_VOICEMAIL) end
    else
        return fail("notInService")
    end
    if kind == "busy" then return fail("circuitsBusy") end
    if kind == "unreachable" then return fail("unreachable") end
    Messaging.logCall(player, item, to, false)
    Util.log("call from", state.sim.number, "to", to, ":", kind)
    Net.toClient(player, "callScripted", { to = to, kind = kind, lines = lines, name = label })
end

-- 911, the state's line, 411 and Knox County's businesses (Core/Recordings): a recording, by the day. 411 reads out the
-- nearest town's numbers, and the journal keeps them.
local function recordingCall(player, item, to, rec, fail)
    if rec.kind == "notInService" then return fail("notInService") end
    Messaging.logCall(player, item, to, false)
    Util.log("call to", to, ":", rec.kind, "(recording)")
    Net.toClient(player, "callScripted", { to = to, kind = rec.kind, lines = rec.lines, name = rec.name })
    if rec.listings and KnoxMobile.Journal then
        local parts = {}
        for _, b in ipairs(rec.listings) do parts[#parts + 1] = Lang.t(b.name) .. " " .. b.number end
        KnoxMobile.Journal.add(player, Lang.f("411 gave me: {list}.", { list = table.concat(parts, ", ") }))
    end
end

-- 0.3.0: Direct Connect (the Chirp i90). Between two Chirp phones a call connects at once, with the chirp both
-- ends hear (and zombies near them), and within talkaround range it needs no tower at all.
Server.TALKAROUND = 1500
Server.CHIRP_RADIUS = 12
local function directOK(player, model, rPlayer, rModel)
    if not (Registry.hasExtra(model, "directConnect") and rModel and Registry.hasExtra(rModel, "directConnect")) then
        return false
    end
    return math.abs(player:getX() - rPlayer:getX()) <= Server.TALKAROUND
        and math.abs(player:getY() - rPlayer:getY()) <= Server.TALKAROUND
end

-- 0.3.0: how good a call's line is, 0 to 1, for the phone-line voice (Java part CallVoice): the weaker end's bars.
function Server.lineQuality(a, aPhone, b, bPhone)
    local function bars(p, phone)
        local _, model = Phones.get(phone)
        local ok, located = pcall(function()
            return WorldModel.locatePlayer(p, model, p:getModData().KnoxMobilePasswords or {})
        end)
        return ok and located and located.bars or 2
    end
    local worst = math.min(bars(a, aPhone), bars(b, bPhone))
    return math.max(0, math.min(1, worst / 4))
end

local function onlineId(p)
    local ok, id = pcall(function() return p:getOnlineID() end)
    return ok and tonumber(id) or -1
end

local function directCall(player, item, state, to, rPlayer, rItem, fail)
    local call, why = Calls.start(State.calls, state.sim.number, to, getTimestampMs() / 1000)
    if not call then return fail(why) end
    call.callerKey, call.calleeKey = Util.playerKey(player), Util.playerKey(rPlayer)
    call.callerPhone, call.calleePhone = item:getID(), rItem:getID()
    call.direct = true
    call.connectedAt = getTimestampMs() / 1000
    Messaging.logCall(player, item, to, false)
    Messaging.logCall(rPlayer, rItem, state.sim.number, true)
    Calls.answer(State.calls, call.id, call.to)
    -- Direct Connect's line: clear close by, rougher toward the edge of talkaround range.
    local d = math.max(math.abs(player:getX() - rPlayer:getX()), math.abs(player:getY() - rPlayer:getY()))
    local quality = math.max(0.3, 1 - d / Server.TALKAROUND * 0.7)
    for i, p in ipairs({ player, rPlayer }) do
        addSound(p, math.floor(p:getX()), math.floor(p:getY()), math.floor(p:getZ()), Server.CHIRP_RADIUS, Server.CHIRP_RADIUS)
        local other = i == 1 and rPlayer or player
        Net.toClient(p, "callStart", { callId = call.id, channel = call.channel, direct = true, partner = onlineId(other),
            quality = quality })
    end
    Util.log("direct connect from", tostring(call.from), "to", tostring(call.to))
end

Net.onServer("placeCall", function(player, args)
    local item, state, model = phoneOf(player, args)
    local function fail(reason)
        local from = state and state.sim and state.sim.number
        Util.log("call from", tostring(from or (model and model.id)), "to", tostring(args.to), "failed:", reason)
        -- A call that got as far as dialling goes in the phone's Recent calls as failed (r8: it wasn't listed).
        if from and reason ~= "phoneOff" then Messaging.logCall(player, item, args.to, false, true) end
        Net.toClient(player, "callFailed", { reason = reason, to = args.to })
    end
    if not item then return fail("noPhone") end
    if not state.sim or not state.sim.number then return fail("noSim") end
    if not state.power.on then return fail("phoneOff") end
    if not State.voiceEnabled() then return fail("noVoice") end
    -- 0.3.0: a prepaid phone out of minutes calls 911 and nothing else (Core/Airtime).
    if Airtime.isPrepaid(model) and not Airtime.canUse(state, args.to) then return fail("noAirtime") end
    local located = Messaging.service(player, model)
    if not located.network then
        -- Talkaround: Chirp to Chirp nearby, no tower needed.
        local rP, rI, _, rM = Messaging.findNumber(args.to)
        if rP and directOK(player, model, rP, rM) then return directCall(player, item, state, args.to, rP, rI, fail) end
        return fail("noService")
    end
    -- After 0.3.0: WKNX 1350's request line (server/Wknx.lua).
    if args.to == require("KnoxMobile/Core/News").REQUEST_LINE and KnoxMobile.Wknx then
        return KnoxMobile.Wknx.call(player, item, args.to)
    end
    -- 0.3.0: by days from the outbreak (Week One's week before is negative).
    local rec = Recordings.call(args.to, Util.sinceOutbreak(), Machine.town(player:getX(), player:getY()),
        Rng.new(tostring(State.get().seed) .. ":rec:" .. args.to .. ":" .. math.floor(Util.nowDay())))
    if rec then return recordingCall(player, item, args.to, rec, fail) end
    -- 0.3.0: past the cordon. Only the satellite phone can call outside the county (Core/Cordon), and it has service
    -- only under open sky (WorldModel.satellite), so getting this far means it's outside.
    if Cordon.isOutside(args.to) and Registry.hasExtra(model, "satellite") then
        return recordingCall(player, item, args.to, Cordon.call(args.to, Util.sinceOutbreak()), fail)
    end
    local rPlayer, rItem, _, rModel = Messaging.findNumber(args.to)
    -- Direct Connect skips the jammed switch too: it never goes through it.
    if rPlayer and directOK(player, model, rPlayer, rModel) then return directCall(player, item, state, args.to, rPlayer, rItem, fail) end
    if WorldModel.callFails(Rng.new(Util.nowMinutes() .. ":" .. state.sim.number)) then return fail("circuitsBusy") end
    -- A snapped SIM's number is out of service, whoever calls it (PC test 22b: it still rang through Find my phone).
    if not rPlayer and Burners.retired(args.to) then return fail("notInService") end
    -- Find my phone: your own number, its phone in nobody's hands, rings where it was last carried.
    if not rPlayer and KnoxMobile.FindPhone and KnoxMobile.FindPhone.tryRing(player, args.to) then return fail("ringsOut") end
    -- Your calls at home (server/Machines.lua): the machine picks up when you can't.
    if not rPlayer and KnoxMobile.Machines and KnoxMobile.Machines.pickUp(player, args.to) then return fail("machine") end
    if not rPlayer then return npcCall(player, item, state, args.to, fail) end
    local rLocated = Messaging.service(rPlayer, rModel)
    if rLocated.network ~= located.network then
        if KnoxMobile.Machines and KnoxMobile.Machines.pickUp(player, args.to) then return fail("machine") end
        return fail("unreachable")
    end
    local call, why = Calls.start(State.calls, state.sim.number, args.to, getTimestampMs() / 1000)
    if not call then return fail(why) end
    call.callerKey, call.calleeKey = Util.playerKey(player), Util.playerKey(rPlayer)
    call.callerPhone, call.calleePhone = item:getID(), rItem:getID()
    Messaging.logCall(player, item, args.to, false)
    call.calleeLog = Messaging.logCall(rPlayer, rItem, state.sim.number, true)
    Net.toClient(player, "callRinging", { callId = call.id, to = args.to })
    Net.toClient(rPlayer, "incomingCall", { callId = call.id, from = state.sim.number, phoneId = rItem:getID() })
end)

local function playerByKey(key)
    for _, p in ipairs(Util.players()) do if Util.playerKey(p) == key then return p end end
    return nil
end

local function endCall(call, reason)
    -- 0.3.0: a prepaid caller pays the call's minutes (Core/Airtime).
    if call.connectedAt and not call.charged then
        call.charged = true
        local caller = playerByKey(call.callerKey)
        local item = caller and call.callerPhone and Phones.findById(caller, call.callerPhone)
        local st, model = nil, nil
        if item then st, model = Phones.get(item) end
        if st and Airtime.isPrepaid(model) then
            Airtime.charge(st, Airtime.callMinutes(getTimestampMs() / 1000 - call.connectedAt))
            Phones.save(item, caller)
        end
    end
    for _, key in ipairs({ call.callerKey, call.calleeKey }) do
        local p = playerByKey(key)
        if p then Net.toClient(p, "callEnd", { callId = call.id, reason = reason }) end
    end
end

-- The first week's jammed network (sandbox Network congestion): a call between players can drop mid-word.
Server.dropCheckAt = 0
function Server.dropCalls(rng)
    if not Util.settings().NetworkCongestion then return end
    local day = Util.sinceOutbreak()
    if day < 0 or day >= 7 then return end
    for _, call in pairs(State.calls.byId) do
        if call.status == "active" and rng:chance(day < 3 and 0.05 or 0.025) then
            Calls.hangUp(State.calls, call.id, call.from)
            Util.log("call from", tostring(call.from), "to", tostring(call.to), "dropped (congestion)")
            endCall(call, "dropped")
        end
    end
end

-- Storms (Core/Weather): thunder can drop any live call.
function Server.stormDrops(rng, w)
    if not WorldModel.weatherOn() then return end
    local chance = require("KnoxMobile/Core/Weather").dropChance(w or WorldModel.weather())
    if chance <= 0 then return end
    for _, call in pairs(State.calls.byId) do
        if call.status == "active" and rng:chance(chance) then
            Calls.hangUp(State.calls, call.id, call.from)
            Util.log("call from", tostring(call.from), "to", tostring(call.to), "dropped (storm)")
            endCall(call, "storm")
        end
    end
end

Tick.add("dropped calls", function()
    if isClient() then return end
    local t = getTimestampMs()
    if t < Server.dropCheckAt then return end
    Server.dropCheckAt = t + 10000
    Server.dropCalls(Rng.new("drop:" .. tostring(t)))
    Server.stormDrops(Rng.new("storm:" .. tostring(t)))
end, 1000)

Net.onServer("answerCall", function(player, args)
    -- A conference call (server/Conference.lua) has ids "c<n>".
    if KnoxMobile.Conference and KnoxMobile.Conference.isId(args.callId) then return KnoxMobile.Conference.answer(player, args) end
    local key = Util.playerKey(player)
    local call = State.calls.byId[args.callId]
    if not call or call.calleeKey ~= key then return end
    Calls.answer(State.calls, call.id, call.to)
    call.connectedAt = getTimestampMs() / 1000
    if call.calleeLog then call.calleeLog.missed = false end
    Util.log("call from", tostring(call.from), "to", tostring(call.to), "connected")
    local caller, callee = playerByKey(call.callerKey), playerByKey(call.calleeKey)
    local quality = 0.75
    if caller and callee then
        local cPhone = Phones.findById(caller, call.callerPhone)
        local rPhone = Phones.findById(callee, call.calleePhone)
        if cPhone and rPhone then quality = Server.lineQuality(caller, cPhone, callee, rPhone) end
    end
    for _, pair in ipairs({ { caller, callee }, { callee, caller } }) do
        local p, other = pair[1], pair[2]
        if p then
            Net.toClient(p, "callStart", { callId = call.id, channel = call.channel,
                partner = other and onlineId(other) or -1, quality = quality })
        end
    end
end)

Net.onServer("endCall", function(player, args)
    if KnoxMobile.Conference and KnoxMobile.Conference.isId(args.callId) then return KnoxMobile.Conference.hangUp(player, args) end
    local call = args.callId and State.calls.byId[args.callId]
    if not call then return end
    local key = Util.playerKey(player)
    if key ~= call.callerKey and key ~= call.calleeKey then return end
    local number = key == call.callerKey and call.from or call.to
    Calls.hangUp(State.calls, call.id, number)
    endCall(call, "hungUp")
end)

-- 0.3.0: an airtime card loaded onto a prepaid phone (the phone's right-click menu, client/KnoxMobile/Menu.lua).
local Protocol0 = require "KnoxMobile/Core/Protocol"
Protocol0.register({
    loadAirtime = function(args)
        if type(args.phoneId) ~= "number" or type(args.cardId) ~= "number" then return false, "phoneId and cardId" end
        return true
    end,
})
Net.onServer("loadAirtime", function(player, args)
    local item = Phones.findById(player, args.phoneId)
    local st, model = nil, nil
    if item then st, model = Phones.get(item) end
    if not (st and Airtime.isPrepaid(model)) then return end
    local inv = player:getInventory()
    local card = inv:getItemWithIDRecursiv(args.cardId)
    if not card or card:getFullType() ~= "KnoxMobile.AirtimeCard" then return end
    local from = card:getContainer() or inv
    from:Remove(card)
    if isServer() then sendRemoveItemFromContainer(from, card) end
    st.airtime = Airtime.minutes(st) + Airtime.CARD
    Phones.save(item, player)
    Net.toClient(player, "notify", { kind = "airtime", event = "loaded", number = st.airtime, phoneId = item:getID() })
end)

-- Repeaters (spec §7.3) -------------------------------------------------------------------------
function Server.placeRepeater(player, square)
    local md = State.get()
    local id = "R" .. md.nextRepeater
    md.nextRepeater = md.nextRepeater + 1
    local grid = Util.powered(square)
    local rep = { id = id, x = square:getX(), y = square:getY(), z = square:getZ(), powered = grid, grid = grid,
        owner = Util.playerKey(player), private = false, condition = 100, battery = 0 }
    md.repeaters[#md.repeaters + 1] = rep
    Util.log("repeater", id, "placed at", rep.x, rep.y, rep.z, "powered", rep.powered)
    broadcastWorld()
    return rep
end

-- Called from timed actions (shared code) when they complete on the server -------------------------
-- A SIM going into a working phone, or a phone powering on, gets its waiting messages at once (spec §5.2 backlog).
function Server.deliverNow(player)
    Messaging.deliverTo(player)
end

function Server.activateSim(sim)
    local md = State.get()
    Sim.activate(sim, md.numbers, Rng.new(tostring(md.seed) .. ":sim:" .. tostring(Sim.issuedCount(md.numbers))))
    if sim.burner then Burners.mark(sim.number) end
    Util.log("activated SIM", sim.number, sim.burner and "(burner)" or "")
end

-- Who a found phone's owner was: always the same for one phone, so its ID card (server/Clues.lua) can show the town
-- before the phone is first turned on. Returns the identity and the rng that made it.
function Server.ownerIdentity(item)
    local md = item:getModData()
    local rng = Rng.new(tostring(State.get().seed) .. ":owner:" .. tostring(item:getID()))
    -- A birth date on their ID card sets how old they were.
    local born = tonumber(md.KnoxMobileBorn)
    -- 0.3.0: a big-button phone (the Golden Years EZ) was bought for an older owner.
    local model = Phones.model(item)
    local elder = model ~= nil and Registry.hasExtra(model, "bigButtons")
    local id = Story.identity(rng, { name = md.KnoxMobileOwnerName, female = md.KnoxMobileFemale, outfit = md.KnoxMobileOutfit,
        ageBand = born and Story.bandFor(93 - born) or (elder and "51-65" or nil) })
    return id, rng
end

-- A found phone's dead owner, made the first time it powers on (spec §5.1). The name comes from the
-- ID card the zombie carried when there was one. player (optional): who turned it on, for their journal.
function Server.fillFoundPhone(item, state, model, player)
    local md = item:getModData()
    local id, rng = Server.ownerIdentity(item)
    local nowDay, nowMinute = Messaging.stamp()
    local alife = type(md.KnoxMobileALife) == "table" and md.KnoxMobileALife or nil
    -- 0.3.0: a bandit clan's phone (Game/Bandits): the clan's own chat, written like an A-Life crew's.
    local clan = type(md.KnoxMobileBandit) == "table" and md.KnoxMobileBandit or nil
    -- An A-Life NPC or a bandit died just now, after weeks in the zone; an ordinary found phone's owner around day 0.
    local deathDay = (alife or clan) and math.max(0, nowDay) or rng:int(-3, 0)
    local dead = Story.deadPhone(rng, id, { family = model.family, camera = Photos.fits(model), deathDay = deathDay,
        foundAt = nowDay * 1440 + nowMinute })
    if alife or clan then
        local crew = alife or clan
        local extra = FactionChatter.build(rng, Story.fill, Names.male, { faction = crew.faction, owner = id.first,
            mates = crew.mates or {}, firstDay = math.max(0, deathDay - 6), deathDay = dead.deathDay,
            deathMinute = dead.deathMinute, foundAt = nowDay * 1440 + nowMinute, lines = clan and ClanChatter or nil })
        dead.groupChats = dead.groupChats or {}
        table.insert(dead.groupChats, 1, extra.chat)
        dead.texts = dead.texts or {}
        for _, conv in ipairs(extra.texts) do table.insert(dead.texts, 1, conv) end
    end
    state.contents.texts = dead.texts or {}
    state.contents.calls = dead.calls or {}
    -- Its phone rang in its pocket (Ringing.lua): the calls nobody answered, just now, from the one who kept trying.
    if tonumber(md.KnoxMobileMissed) then
        local caller = dead.texts and dead.texts[1]
        for i = 1, math.min(20, md.KnoxMobileMissed * rng:int(2, 4)) do
            local at = math.max(0, nowDay * 1440 + nowMinute - i * rng:int(10, 40))
            table.insert(state.contents.calls, 1, { with = caller and caller.with or "mom", name = caller and caller.name or Lang.t("Mom"),
                day = math.floor(at / 1440), minute = Mod.floor(at, 1440), inbound = true, missed = true })
        end
    end
    state.contents.voicemails = dead.voicemails or {}
    state.contents.notes = dead.notes or {}
    -- 0.3.0: a music phone keeps some of its owner's songs, when a music mod is running (Core/Music).
    local Music = require "KnoxMobile/Core/Music"
    if Music.capacity(model) and Music.available() and KnoxMobile.MusicWorld then
        state.contents.music = Music.found(rng, rng:int(2, 6), KnoxMobile.MusicWorld.nameOf)
    end
    -- A number to call (Core/Recordings): a local place's, written down the way people did.
    if rng:chance(0.4) then
        local b = rng:pick(Recordings.listings(id.hometown))
        local how = Lang.t(rng:pick({ "%s %s", "call %s %s", "%s - %s (ask for Dee)", "%s %s after 5", "refill: %s %s" }))
        table.insert(state.contents.notes, { body = string.format(how, Lang.t(b.name), b.number) })
    end
    -- 0.3.0: its owner's voice memos, on phones that could record them (Core/Memos).
    if Memos.fits(model) then state.contents.memos = Memos.found(rng, dead.deathDay or deathDay) end
    -- 0.3.0: a found satellite phone keeps the numbers past the cordon (Core/Cordon).
    if Registry.hasExtra(model, "satellite") then table.insert(state.contents.notes, 1, { body = Lang.t(Cordon.NOTE) }) end
    state.contents.groupChats = dead.groupChats
    state.owner = { kind = "generated", first = id.first, last = id.last, job = id.job.title, hometown = id.hometown,
        fromIdCard = md.KnoxMobileOwnerName ~= nil }
    state.story = { draft = dead.draft, lastApp = dead.lastApp, alarm = dead.alarm, photos = dead.photos, deathDay = dead.deathDay }
    -- Its way in (server/Clues.lua). A phone the clue code never saw has the code on its back.
    if state.security.locked then state.security.pin = ClueWorld.ensure(item, md.KnoxMobilePin or id.pin).pin end
    Util.log("found phone owner:", id.first, id.last, "-", id.job.title, md.KnoxMobileOwnerName and "(from ID card)" or "")
    if player and KnoxMobile.Journal then KnoxMobile.Journal.foundPhone(player, state) end
end

-- Phones left charging in the world (spec §6.5, §13.7) --------------------------------------------------
function Server.worldCharge(item, square)
    State.get().worldChargers[tostring(item:getID())] = {
        x = square:getX(), y = square:getY(), z = square:getZ(), last = Util.nowMinutes(),
    }
end

local function worldItemOn(sq, id)
    local list = sq:getWorldObjects()
    for i = 0, list:size() - 1 do
        local item = list:get(i):getItem()
        if item and tostring(item:getID()) == id then return item, list:get(i) end
    end
    return nil
end

-- Every ten minutes: loaded squares charge their phones for the time since the last check (while the square
-- has power). A phone that is no longer there was picked up, and it drops off the list.
-- Only the server's copy changes: whoever picks the phone up gets it from the server, charge and texts included.
-- (0.2.2: sending the floor phone to clients again after each charge added one more copy on every client, a pile of
-- phones nobody could pick up. transmitCompleteItemToClients is for a newly placed object, once.)
local function tickWorldChargers()
    local md = State.get()
    local ps = Util.powerSettings()
    local now = Util.nowMinutes()
    for id, entry in pairs(md.worldChargers) do
        local sq = getCell():getGridSquare(entry.x, entry.y, entry.z)
        if sq then
            local item = worldItemOn(sq, id)
            if not item then
                md.worldChargers[id] = nil
            else
                local state, model = Phones.get(item)
                local minutes = math.max(0, math.min(now - (entry.last or now), 60 * 24 * 7))
                entry.last = now
                if state and state.plug and Util.powered(sq) and minutes > 0 then
                    if state.power.on then Power.drain(state.battery, model, { state = "idle" }, minutes, ps) end
                    Power.charge(state.battery, model, "wall", minutes, {}, ps)
                    state.lastTick = now
                end
                -- A phone left in the world keeps receiving texts while it has service (spec §4.7).
                if state then Messaging.deliverToItem(state, model, entry.x, entry.y) end
            end
        end
    end
end

-- Noise from a ringing or playing phone. The server makes it, so every zombie nearby hears it.
local lastNoise = {}
Net.onServer("noise", function(player, args)
    local r = tonumber(args.radius)
    if not r or r <= 0 then return end
    -- At most one pulse a second per player (pulses come every few seconds), whatever a client sends.
    local key, now = Util.playerKey(player), getTimestampMs()
    if lastNoise[key] and now - lastNoise[key] < 1000 then return end
    lastNoise[key] = now
    r = math.min(r, 40)
    addSound(player, math.floor(player:getX()), math.floor(player:getY()), math.floor(player:getZ()), r, r)
end)

-- The hidden radio behind phone audio (client Audio.lua): the server owns inventories, so it makes and
-- removes the item; the client tunes it.
Net.onServer("audioProxy", function(player, args)
    local inv = player:getInventory()
    local list = inv:getAllTypeRecurse("KnoxMobile.PhoneAudio")
    if args.on then
        if list:size() == 0 then addItem(player, "KnoxMobile.PhoneAudio") end
        return
    end
    for i = list:size() - 1, 0, -1 do
        local it = list:get(i)
        local c = it:getContainer()
        if c then
            c:Remove(it)
            if isServer() then sendRemoveItemFromContainer(c, it) end
        end
    end
end)

-- The Map app (client/KnoxMobile/Apps/Map.lua): the places this player's story has named so far.
Net.onServer("mapPlaces", function(player, args)
    local md = State.get()
    local key = Util.playerKey(player)
    local places = {}
    local mine = md.players[key]
    local plan = mine and md.story[mine.number]
    local h = plan and plan.hunt
    -- As soon as a text has named the place (second pass: it waited for the scene to be set).
    if h and (h.state ~= "waiting" or plan.placeTold) then
        places[#places + 1] = { kind = "family", name = h.name, x = h.x, y = h.y }
    end
    for _, q in pairs(md.quests) do
        if q.player == key and q.state ~= "waiting" then
            places[#places + 1] = { kind = "stash", name = q.name, x = q.x, y = q.y }
        end
    end
    -- Found phones on you whose family said where home was (TextBack): take them back.
    for _, it in ipairs(Phones.inventoryPhones(player)) do
        local st = Phones.get(it)
        local home = st and st.story and st.story.home
        if home and not home.returned and st.owner then
            places[#places + 1] = { kind = "home", name = st.owner.first, x = home.x, y = home.y }
        end
    end
    -- 0.3.0: Find my car (server/Cars.lua): where you last got out of a vehicle.
    local car = KnoxMobile.Cars and KnoxMobile.Cars.of(player)
    if car then places[#places + 1] = { kind = "car", name = "", x = car.x, y = car.y } end
    -- 0.3.0: people who shared their location with a phone you carry, in the last hours (Core/Locate).
    do
        local Locate = require "KnoxMobile/Core/Locate"
        local nowDay, nowMinute = Messaging.stamp()
        local newest = {}
        for _, it in ipairs(Phones.inventoryPhones(player)) do
            local st = Phones.get(it)
            for _, conv in ipairs(st and st.contents and st.contents.texts or {}) do
                for _, m in ipairs(conv.messages or {}) do
                    local x, y = Locate.parse(m.body)
                    if x and m.inbound and Locate.fresh(m.day, m.minute, nowDay, nowMinute) then
                        local who = m.from or conv.with
                        local stampOf = (m.day or 0) * 1440 + (m.minute or 0)
                        if not newest[who] or newest[who].at < stampOf then
                            local name = conv.group and Messaging.contactName(st, who) or conv.name
                            newest[who] = { at = stampOf, x = x, y = y, name = name or who }
                        end
                    end
                end
            end
        end
        for _, n in pairs(newest) do places[#places + 1] = { kind = "loc", name = n.name, x = n.x, y = n.y } end
    end
    -- 0.3.0: your Knox Sentry alarms (server/Sentry.lua).
    for _, s in ipairs(KnoxMobile.SentryWorld and KnoxMobile.SentryWorld.placesFor(player) or {}) do places[#places + 1] = s end
    -- Find my phone: where your lost phone rang.
    for _, s in ipairs(KnoxMobile.FindPhone and KnoxMobile.FindPhone.placesFor(player) or {}) do places[#places + 1] = s end
    -- 0.3.0: the jobs you took (server/Jobs.lua): where they are.
    local jb = type(md.jobs) == "table" and md.jobs[key]
    for _, j in ipairs(jb and jb.list or {}) do
        if j.state == "active" and j.place then
            places[#places + 1] = { kind = "job", name = j.giver, x = j.place.x, y = j.place.y }
        end
    end
    -- 0.3.0: a bandit clan's phone on you: where the clan camps.
    for _, it in ipairs(Phones.inventoryPhones(player)) do
        local clan = it:getModData().KnoxMobileBandit
        if type(clan) == "table" and type(clan.camp) == "table" and clan.camp.x and clan.camp.y then
            places[#places + 1] = { kind = "camp", name = clan.faction, x = clan.camp.x, y = clan.camp.y }
        end
    end
    -- A phone off a dead A-Life NPC, on and in service (FactionWire): where its faction's people are, and where they
    -- are going tonight when a raid is on.
    local item = args and args.phoneId and Phones.findById(player, args.phoneId)
    if item and KnoxMobile.FactionWire then
        for _, p in ipairs(KnoxMobile.FactionWire.phones(player)) do
            if p.item == item then
                for _, m in ipairs(ALife.members(p.alife.factionId, 6)) do
                    places[#places + 1] = { kind = "faction", name = m.name, x = m.x, y = m.y }
                end
                local raid = ALife.raid()
                if raid and raid.factionId == p.alife.factionId and raid.x and raid.y then
                    places[#places + 1] = { kind = "raid", name = p.alife.faction, x = raid.x, y = raid.y }
                end
            end
        end
    end
    Net.toClient(player, "mapPlaces", { places = places })
end)

-- Drops and falls (spec §9.3) --------------------------------------------------------------------
local function damageSettings() return { damageMultiplier = Util.settings().DamageMultiplier } end

Net.onServer("dropped", function(player, args)
    local item, state, model = phoneOf(player, args)
    if not item then return end
    local result = Damage.rollDrop(Rng.new(tostring(item:getID()) .. ":drop:" .. Util.nowMinutes()), model, state, damageSettings())
    if result ~= "none" then Net.toClient(player, "notify", { kind = "damage", event = result, phoneId = item:getID() }) end
    Phones.save(item, player)
end)

Net.onServer("fell", function(player)
    for _, item in ipairs(Phones.inventoryPhones(player)) do
        local state, model = Phones.get(item)
        if state then
            local rng = Rng.new(tostring(item:getID()) .. ":fall:" .. Util.nowMinutes())
            local result = Damage.rollFall(rng, model, state, damageSettings(), Phones.inBag(player, item))
            if result ~= "none" then
                Net.toClient(player, "notify", { kind = "damage", event = result, phoneId = item:getID() })
                Phones.save(item, player)
            end
        end
    end
end)

-- Repeater upkeep from the world right-click menu (spec §7.3) ------------------------------------------
local REPEATER_REACH = 3

local function repeaterById(id)
    for _, rep in ipairs(State.get().repeaters) do if rep.id == id then return rep end end
    return nil
end

local function nearRepeater(player, rep)
    return math.abs(player:getX() - rep.x) <= REPEATER_REACH + 1 and math.abs(player:getY() - rep.y) <= REPEATER_REACH + 1
        and math.floor(player:getZ()) == rep.z
end

local function takeItem(item)
    local c = item:getContainer()
    if c then
        c:Remove(item)
        if isServer() then sendRemoveItemFromContainer(c, item) end
    end
end

Net.onServer("configureRepeater", function(player, args)
    local rep = repeaterById(args.id)
    if not rep or rep.owner ~= Util.playerKey(player) then return end
    if args.private and not Util.settings().AllowPrivateRepeaters then return end
    rep.private = args.private == true
    rep.password = rep.private and args.password or nil
    if rep.private then
        -- The owner always knows their own password.
        local md = player:getModData()
        if type(md.KnoxMobilePasswords) ~= "table" then md.KnoxMobilePasswords = {} end
        md.KnoxMobilePasswords[args.password] = true
        Net.toClient(player, "passwords", { list = md.KnoxMobilePasswords })
    end
    broadcastWorld()
end)

-- A loose car battery powers a repeater for a while (spec §7.3, "short runtime").
Net.onServer("repeaterBattery", function(player, args)
    local rep = repeaterById(args.id)
    if not rep or not nearRepeater(player, rep) then return end
    if args.attach then
        if (rep.battery or 0) > 0 then return end
        local b = Phones.findById(player, args.itemId)
        if not b or not tostring(b:getFullType()):find("^Base%.CarBattery") then return end
        rep.battery, rep.batteryType = Upkeep.batteryHours(b:getCurrentUsesFloat()), b:getFullType()
        takeItem(b)
        Net.toClient(player, "notify", { kind = "repeater", event = "batteryOn", id = rep.id, hours = math.floor(rep.battery) })
    elseif (rep.battery or 0) > 0 or rep.batteryType then
        local hours = rep.battery or 0
        addItem(player, rep.batteryType or "Base.CarBattery1", function(b) b:setCurrentUsesFloat(Upkeep.batteryCharge(hours)) end)
        rep.battery, rep.batteryType = 0, nil
    end
    local sq = getCell():getGridSquare(rep.x, rep.y, rep.z)
    Upkeep.repeaterTick(rep, 0, sq ~= nil and Util.powered(sq))
    broadcastWorld()
end)

-- Maintenance: electronics scrap and a screwdriver restore half the repeater's condition.
Net.onServer("maintainRepeater", function(player, args)
    local rep = repeaterById(args.id)
    if not rep or not nearRepeater(player, rep) then return end
    local inv = player:getInventory()
    local scrap = inv:getFirstTypeRecurse("Base.ElectronicsScrap")
    if not scrap or not Phones.hasScrewdriver(player) then return end
    takeItem(scrap)
    Upkeep.maintain(rep)
    pcall(function() addXp(player, Perks.Electricity, 3) end)
    Net.toClient(player, "notify", { kind = "repeater", event = "maintained", id = rep.id })
    broadcastWorld()
end)

local MAX_PASSWORDS = 50 -- known network passwords per character (saved with the player and sent on every join)

local function knownPasswordCount(list)
    local n = 0
    for _ in pairs(list) do n = n + 1 end
    return n
end

Net.onServer("joinRepeater", function(player, args)
    if type(args.password) ~= "string" or #args.password == 0 or #args.password > 32 then return end
    local md = player:getModData()
    if type(md.KnoxMobilePasswords) ~= "table" then md.KnoxMobilePasswords = {} end
    if not md.KnoxMobilePasswords[args.password] and knownPasswordCount(md.KnoxMobilePasswords) >= MAX_PASSWORDS then return end
    md.KnoxMobilePasswords[args.password] = true
    -- The client draws its own status bar, so it needs the passwords too.
    Net.toClient(player, "passwords", { list = md.KnoxMobilePasswords })
end)

local function repeaterStillThere(sq, id)
    local objects = sq:getWorldObjects()
    for i = 0, objects:size() - 1 do
        local o = objects:get(i)
        local item = o.getItem and o:getItem()
        if item and item:getFullType() == "KnoxMobile.Repeater" then
            local placed = item:getModData().KnoxMobileRepeaterId
            if placed == nil or placed == id then return true end
        end
    end
    return false
end

-- Every ten minutes: presence, power and wear (Core/Upkeep). Loaded squares are checked directly; an
-- unloaded repeater keeps its last grid state, but an attached car battery still runs down.
local function checkRepeaters(minutes)
    local md = State.get()
    local changed, keep = false, {}
    for _, rep in ipairs(md.repeaters) do
        local sq = getCell():getGridSquare(rep.x, rep.y, rep.z)
        local wasActive = Repeaters.isActive(rep)
        if sq and not repeaterStillThere(sq, rep.id) then
            rep.destroyed = true
            Util.log("repeater", rep.id, "is gone")
        else
            if sq then rep.grid = Util.powered(sq) end
            for _, e in ipairs(Upkeep.repeaterTick(rep, minutes, rep.grid == true)) do Util.log("repeater", rep.id, e) end
        end
        if Repeaters.isActive(rep) ~= wasActive or rep.destroyed then changed = true end
        if not rep.destroyed then keep[#keep + 1] = rep end
    end
    md.repeaters = keep
    if changed then broadcastWorld() end
end

local function purgeLost()
    local md = State.get()
    local alive = {}
    for _, rep in ipairs(md.repeaters) do if Repeaters.isActive(rep) then alive[rep.id] = true end end
    local lost = MessageQueue.purgeLost(md.queue, alive, #WorldModel.liveTowers() > 0)
    if #lost > 0 then Util.log(#lost, "queued messages lost with their network") end
end

-- New characters: their own SIM, and a phone if the sandbox says so (spec §4.4, §4.5) --------------
Net.onServer("newCharacter", function(player)
    local md = player:getModData()
    -- The flag lives on the character and in the world data (by account and character name), so a
    -- reconnect never hands out a second SIM.
    local who = Util.playerKey(player) .. ":" .. tostring(Messaging.fullName(player))
    local started = State.get().started
    if md.KnoxMobileStarted or started[who] then return end
    md.KnoxMobileStarted, started[who] = true, true
    local settings = Util.settings()
    if settings.StartWithOwnSim then
        addToWallet(player, "KnoxMobile.SimCard", function(simItem)
            local sim = Phones.simData(simItem)
            Messaging.setupOwnSim(player, sim)
            Phones.nameSim(simItem, sim.number)
        end)
    end
    if settings.StartingPhone == "Random" then
        local list = Phones.registry:spawnable(settings)
        local rng = Rng.new(State.get().seed .. ":start:" .. Util.playerKey(player))
        giveStartingPhone(player, rng:pick(list), rng)
    elseif settings.StartingPhone == "PickAtCreation" then
        -- The client shows a picker; the choice comes back as "pickPhone" (spec §4.4).
        md.KnoxMobilePickPending = true
        local list = {}
        for _, m in ipairs(Phones.registry:spawnable(settings)) do list[#list + 1] = m.id end
        Net.toClient(player, "pickPhone", { models = list })
    end
end)

Net.onServer("pickPhone", function(player, args)
    local md = player:getModData()
    if not md.KnoxMobilePickPending or Util.settings().StartingPhone ~= "PickAtCreation" then return end
    local model = type(args.model) == "string" and Phones.registry:getPhone(args.model)
    if not model then return end
    local allowed = false
    for _, m in ipairs(Phones.registry:spawnable(Util.settings())) do if m == model then allowed = true end end
    if not allowed then return end
    local color = model.colors[1]
    for _, c in ipairs(model.colors) do if c == args.color then color = c end end
    md.KnoxMobilePickPending = nil
    giveStartingPhone(player, model, nil, color)
end)

-- Phones on zombies (spec §4.4, §5.1): the owner's name comes from the ID card they carry ---------
-- Build 42 names cards in Java with IGUI_ItemWithDisplayName, "%1: %2": "ID Card: Forename Surname".
local ID_TYPES = { ["Base.IDcard"] = true, ["Base.IDcard_Female"] = true, ["Base.IDcard_Male"] = true }

function Server.nameFromIdCard(cardName)
    -- "ID Card: Dana Price (born 03/14/61)": the birth date is a PIN clue (Core/Clues), not part of the name. French,
    -- Spanish and Thai name cards '%1 ("%2")' instead.
    local text = cardName and tostring(cardName):gsub("%s*%(born [^)]*%)%s*$", "") or ""
    local person = text:match(":%s*(.-)%s*$") or text:match('%("(.-)"%)%s*$')
    if person and person:match("%S") then return person end
    return nil
end

local function idCardName(inv)
    local list = inv:getAllEvalRecurse(function(it) return ID_TYPES[it:getFullType()] == true end)
    for i = 0, list:size() - 1 do
        local person = Server.nameFromIdCard(list:get(i):getName())
        if person then return person, list:get(i) end
    end
    return nil
end

-- The zombie's own name: the game prints it on the ID cards, dog tags and badges it puts on the body.
local function descriptorName(zombie)
    local ok, name = pcall(function()
        local d = zombie:getDescriptor()
        local first, last = d and d:getForename(), d and d:getSurname()
        if type(first) == "string" and first ~= "" and type(last) == "string" and last ~= "" then return first .. " " .. last end
        return nil
    end)
    return ok and name or nil
end

local ZOMBIE_CHANCE = 0.06
local zombieDeaths = 0

Events.OnZombieDead.Add(Util.safe("zombie phone", function(zombie)
    if isClient() then return end
    -- A Project A-Life NPC's body is that mod's: no found phone, wallet or ID card, and never a family member.
    if ALife.isNPC(zombie) then return end
    -- A family member from the family hunt carries their own phone instead.
    if HuntWorld.onZombieDead(zombie) then return end
    local settings = Util.settings()
    -- 0.3.0: one of the Bandits mod's people. A hostile clan member often carries the clan's phone; anyone else
    -- (a Week One citizen, a companion) gets the ordinary chance, under their own name.
    local bandit = Bandits.info(zombie)
    if bandit and bandit.hostile then
        Server.banditPhone(zombie, bandit, settings)
        return
    end
    -- Every death gets its own roll. (The online id is -1 for every zombie in single player, so it alone made all
    -- zombies killed in the same minute share one roll: phones came in all-or-nothing clumps.)
    zombieDeaths = zombieDeaths + 1
    local rng = Rng.new(tostring(State.get().seed) .. ":z:" .. tostring(zombie:getOnlineID()) .. ":" .. tostring(Util.nowMinutes())
        .. ":" .. math.floor(zombie:getX()) .. "," .. math.floor(zombie:getY()) .. ":" .. zombieDeaths)
    local chance = (settings.ZombiePhoneChance and settings.ZombiePhoneChance / 100 or ZOMBIE_CHANCE)
    local outfit = zombie.getOutfitName and zombie:getOutfitName() or nil
    -- 0.3.7 Period mode: in 1993 it was the suits, doctors, cops and dealers who carried one (Core/Period).
    local period = Period.on(settings)
    if period then chance = chance * Period.zombieFactor(outfit) end
    -- One whose phone rang in its pocket, or one killed where a phone rang lately (Ringing.lua), always has it.
    local rang = KnoxMobile.Ringing and KnoxMobile.Ringing.claim(zombie, zombie:getX(), zombie:getY())
    if not rang and not rng:chance(chance * (settings.RarityMultiplier or 1)) then return end
    local inv = zombie:getInventory()
    local item = Server.addFoundPhone(inv, rng, settings, period and Period.onBody or nil)
    if not item then return end
    local md = item:getModData()
    md.KnoxMobileOwnerName = (bandit and bandit.name) or descriptorName(zombie) or idCardName(inv)
    md.KnoxMobileOutfit = outfit
    md.KnoxMobileFemale = zombie:isFemale()
    md.KnoxMobileMissed = rang
    -- The wallet, ID card and badge aren't on the body yet: the game adds them when someone first opens it, and the
    -- way in goes on then (server/Clues.lua, from the loot hook).
    if Phones.pinsOn() then md.KnoxMobileCluePending = true end
end))

-- A found phone in a container: the same model mix as the houses (Loot.share: 2 or 3 smartphones in 10). Returns the
-- item, or nil. allow (optional): model -> true for the models that may be picked (0.3.7: no car phone on a body).
function Server.addFoundPhone(inv, rng, settings, allow)
    local list = Phones.registry:spawnable(settings)
    local weights = {}
    for _, m in ipairs(list) do
        if not allow or allow(m) then weights[#weights + 1] = { m, Loot.share(m, settings, list) } end
    end
    local model = rng:weighted(weights)
    if not model then return nil end
    local item = inv:AddItem(ItemIds.full(ItemIds.phone(model, rng:pick(model.colors))))
    if item then item:getModData().KnoxMobileOrigin = "found" end
    return item
end

-- A hostile bandit's phone (0.3.0, Game/Bandits): the clan's chat, the owner's name from the Bandits mod, and where
-- the clan camps (where its people were spawned; the Map shows it while the phone is on you).
Server.BANDIT_PHONE_CHANCE = 0.45
function Server.banditPhone(zombie, bandit, settings)
    local rng = Rng.new(tostring(State.get().seed) .. ":bandit:" .. tostring(bandit.cid) .. ":" .. tostring(bandit.name)
        .. ":" .. tostring(Util.nowMinutes()) .. ":" .. math.floor(zombie:getX()) .. "," .. math.floor(zombie:getY()))
    if not rng:chance(Server.BANDIT_PHONE_CHANCE * (settings.RarityMultiplier or 1)) then return nil end
    -- Clans run on prepaid burners (0.3.0, the TracPhone) when the world's phone years have it; else any phone.
    local item = nil
    local burner = Phones.registry:getPhone("TracPhone")
    if burner and rng:chance(0.7) then
        for _, m in ipairs(Phones.registry:spawnable(settings)) do
            if m == burner then
                item = zombie:getInventory():AddItem(ItemIds.full(ItemIds.phone(burner, rng:pick(burner.colors))))
                if item then item:getModData().KnoxMobileOrigin = "found" end
            end
        end
    end
    item = item or Server.addFoundPhone(zombie:getInventory(), rng, settings)
    if not item then return nil end
    local md = item:getModData()
    md.KnoxMobileOwnerName = bandit.name or descriptorName(zombie)
    md.KnoxMobileFemale = zombie:isFemale()
    md.KnoxMobileBandit = { cid = bandit.cid, faction = bandit.clan or Lang.t("The clan"), camp = bandit.camp }
    -- Bandits don't lock their phones: whoever takes one reads it.
    md.KnoxMobileNoLock = true
    Util.log("bandit phone for", tostring(md.KnoxMobileOwnerName), "of", md.KnoxMobileBandit.faction)
    return item
end

-- Project A-Life NPCs carry phones of their own (0.2.0): when A-Life has put its loot on a dead NPC it calls the
-- "loot.corpse" hook of its interop layer (docs/research/ALIFE_INTEROP.md), and some of those bodies get a phone
-- that remembers who it was: the NPC's name, faction and squad mates. Server.fillFoundPhone tells the story.
local ALIFE_PHONE_CHANCE = 0.35
function Server.onALifeLoot(shell, actor)
    if isClient() or type(actor) ~= "table" or not shell then return end
    local settings = Util.settings()
    local rng = Rng.new(tostring(State.get().seed) .. ":alife:" .. tostring(actor.uid) .. ":" .. tostring(actor.generation))
    if not rng:chance(ALIFE_PHONE_CHANCE * (settings.RarityMultiplier or 1)) then return end
    local ok, inv = pcall(function() return shell:getInventory() end)
    if not ok or not inv then return end
    local item = Server.addFoundPhone(inv, rng, settings)
    if not item then return end
    local md = item:getModData()
    md.KnoxMobileOwnerName = ALife.name(actor)
    md.KnoxMobileALife = { uid = tostring(actor.uid), factionId = actor.factionId,
        faction = ALife.factionName(actor.factionId) or Lang.t("The crew"), mates = ALife.mates(actor, 5) }
    local model = Phones.model(item)
    if model then ClueWorld.forALife(item, model) end
    Util.log("A-Life phone for", tostring(md.KnoxMobileOwnerName), "of", md.KnoxMobileALife.faction)
end

local function hookALife()
    local interop = ALife.interop()
    if interop then pcall(interop.on, "loot.corpse", Server.onALifeLoot) end
end
Events.OnGameStart.Add(Util.safe("a-life hook", hookALife))
Events.OnServerStarted.Add(Util.safe("a-life hook", hookALife))

-- Debug (spec §16.1): admins and debug mode only ---------------------------------------------------
Net.onServer("debug", function(player, args)
    if not Util.debugAllowed(player) then return end
    local md = State.get()
    if args.action == "towers" then
        md.debugTowers = (args.mode == "dead" or args.mode == "alive") and args.mode or nil
        broadcastWorld()
    elseif args.action == "storyForward" then
        md.storyShift = (md.storyShift or 0) + (tonumber(args.days) or 1)
        Messaging.releaseStory()
        for _, p in ipairs(Util.players()) do Messaging.deliverTo(p) end
        broadcastWorld()
    elseif args.action == "storyPlaces" then
        -- Where this player's story points: the family hunt (and "arm" sets it up now, for testing).
        local lines = {}
        local mine = md.players[Util.playerKey(player)]
        local plan = mine and md.story[mine.number]
        local h = plan and plan.hunt
        if h then
            if args.arm == true and h.state == "waiting" then HuntWorld.arm(h) end
            lines[#lines + 1] = string.format("Family: %s (%d,%d): %s, %s", h.name, h.x, h.y, h.outcome.kind, h.state)
        end
        local key = Util.playerKey(player)
        for _, q in pairs(md.quests) do
            if q.player == key then
                lines[#lines + 1] = string.format("Stash: %s (%d,%d): %s, %s", q.name, q.x, q.y, q.trap and ("trap " .. q.trap) or "stash",
                    q.state)
            end
        end
        if #lines == 0 then lines[1] = "No story places for you (FamilyHunt and survivor texts off, or no SIM of your own)" end
        for _, l in ipairs(lines) do Util.log("story places:", l) end
        Net.toClient(player, "debugInfo", { lines = lines })
    elseif args.action == "textMe" then
        local item, state = phoneOf(player, args)
        if item and state.sim and state.sim.number then
            Messaging.queueStory("(502) 555-0100", state.sim.number, args.body or "Test message from the debug menu.")
            Messaging.deliverTo(player)
        end
    elseif args.action == "setPhone" then
        local item, state = phoneOf(player, args)
        if not item then return end
        if tonumber(args.battery) then
            state.battery.charge = math.max(0, math.min(100, tonumber(args.battery)))
            if state.battery.charge <= 0 then state.power.on = false end -- a flat battery switches the phone off
        end
        if args.condition then state.condition = args.condition end
        if args.wetness then
            -- Exposure minutes to match, or the next minute's tick dries a "damp" phone at once (wetMinutes 0).
            state.wetness = args.wetness
            state.wetMinutes = args.wetness == "dry" and 0 or Damage.DAMP_AFTER + Damage.SOAK_AFTER - 1
            state.waterDamageMinutes = 0
        end
        if args.health then state.battery.health = tonumber(args.health) or state.battery.health end
        if args.riceDone and state.rice then state.rice.since = Util.nowMinutes() - 24 * 60 end
        Phones.save(item, player)
    elseif args.action == "giveAll" then
        for _, id in ipairs(ItemIds.all()) do addItem(player, ItemIds.full(id)) end
    elseif args.action == "ownSim" then
        -- Your own SIM into the held phone (else the newest one you carry): a loose one of yours, the one in
        -- another of your phones, or a new number with its family when you have none (for call tests).
        local held = player:getSecondaryHandItem()
        if not (held and Phones.isPhone(held)) then held = player:getPrimaryHandItem() end
        if not (held and Phones.isPhone(held)) then
            local list = Phones.inventoryPhones(player)
            held = list[#list]
        end
        local state = held and Phones.get(held)
        local key = Util.playerKey(player)
        if state and not (state.sim and state.sim.owner == key) then
            local moved = false
            if not state.sim then fitOwnSim(player, held); moved = state.sim ~= nil end
            for _, other in ipairs(Phones.inventoryPhones(player)) do
                local os = other ~= held and Phones.get(other)
                if not moved and os and os.sim and os.sim.owner == key and not state.sim then
                    state.sim, os.sim = os.sim, nil
                    Phones.save(other, player)
                    moved = true
                end
            end
            if not moved and not state.sim then
                local sim = Sim.newSim()
                Messaging.setupOwnSim(player, sim)
                state.sim = sim
            end
            Phones.save(held, player)
        end
    elseif args.action == "textBackNow" then
        -- Every thread texted back on the held phone answers now, as one who answers, and will say where home is
        -- and leave a bag (both rare in play).
        local item, state = phoneOf(player, args)
        for _, r in pairs(item and state.story and state.story.replies or {}) do
            r.fate, r.done = "alive", nil
            r.home, r.stash = true, true
            if r.sent > r.answered then r.dueAt = 0 end
        end
        if KnoxMobile.TextBack then KnoxMobile.TextBack.deliver(player) end
    elseif args.action == "ringNow" then
        if KnoxMobile.Ringing then KnoxMobile.Ringing.ring(player, Rng.new("debug:" .. getTimestampMs())) end
    elseif args.action == "strangersNow" then
        local mine = State.get().players[Util.playerKey(player)]
        if mine and mine.number and KnoxMobile.Strangers then
            local rng = Rng.new("debug:" .. getTimestampMs())
            Messaging.queueStory(Sim.issueNumber(State.get().numbers, rng), mine.number, require("KnoxMobile/Core/Strangers").wrong(rng))
            KnoxMobile.Strangers.rumor(player, mine.number, rng)
            Messaging.deliverTo(player)
        end
    elseif args.action == "night" then
        local hour = getGameTime():getHour()
        if hour >= 22 or hour < 5 then
            Net.toClient(player, "debugInfo", { lines = { "It's already night." } })
        elseif hour < 7 then
            -- 5-7 AM: 22:30 the same day would put the world clock back.
            Net.toClient(player, "debugInfo", { lines = { "Wait until 7 AM: setting 22:30 now would move the clock back." } })
        else
            getGameTime():setTimeOfDay(22.5)
            Util.log("debug: time set to 22:30")
        end
    -- After 0.3.0: set up a shot or a test row now instead of waiting for the dice.
    elseif args.action == "trapText" and KnoxMobile.TrapTexts then
        KnoxMobile.TrapTexts.send(player, Rng.new("debugtrap:" .. tostring(getTimestampMs())))
    elseif args.action == "clanTrace" and KnoxMobile.ClanTrace then
        KnoxMobile.ClanTrace.lock(player, Rng.new("debugtrace:" .. tostring(getTimestampMs())), "Rattlers")
    elseif args.action == "breakPhone" then
        local phones = Phones.inventoryPhones(player)
        local item = args.phoneId and Phones.findById(player, args.phoneId) or nil
        if not item then
            item = player:getPrimaryHandItem()
            if not (item and Phones.isPhone(item)) then item = player:getSecondaryHandItem() end
            if not (item and Phones.isPhone(item)) then item = phones[1] end
        end
        local st = item and Phones.get(item)
        if st then
            st.condition, st.power.on = "broken", false
            Phones.save(item, player)
        end
    elseif args.action == "congestion" then
        -- Until the game restarts (the saved sandbox setting is not changed): test calls without
        -- "All circuits are busy" (r7: 5 of 7 early calls failed).
        SandboxVars.KnoxMobile = SandboxVars.KnoxMobile or {}
        local on = not Util.settings().NetworkCongestion
        SandboxVars.KnoxMobile.NetworkCongestion = on
        Util.log("debug: network congestion", on and "on" or "off")
        Net.toClient(player, "debugInfo", { lines = { "Network congestion " .. (on and "on" or "off") .. " (until restart)" } })
    elseif args.action == "give" and type(args.item) == "string" then
        -- Phones: origin "start" is a new phone of your own (unlocked); "found" is a dead owner's phone (PIN,
        -- owner made on first power-on), with enough charge and a screen that works, so it boots for the test.
        local origin = (args.origin == "start" or args.origin == "found") and args.origin or nil
        addItem(player, args.item, origin and function(phone)
            if not Phones.isPhone(phone) then return end
            phone:getModData().KnoxMobileOrigin = origin
            local state = Phones.get(phone)
            if origin == "found" then
                state.battery.charge = math.max(state.battery.charge, 30)
                if state.condition == "broken" then state.condition = "cracked" end
            else
                -- "New, yours" means new: never scratched or cracked (r8).
                state.condition = "mint"
                fitOwnSim(player, phone)
            end
        end)
    end
    Net.toClient(player, "debugDone", { action = args.action })
end)

-- Timers -----------------------------------------------------------------------------------------
Events.OnInitGlobalModData.Add(Util.safe("init world data", function() State.get() end))

-- A call ends when either side leaves the game or their phone stops working (dead battery, broken, off).
local function phoneWorks(player, phoneId)
    local item = player and phoneId and Phones.findById(player, phoneId)
    local state = item and Phones.get(item)
    return state ~= nil and state.power.on and state.battery.charge > 0 and state.condition ~= "broken"
end

local function checkCalls()
    local ended = {}
    for _, call in pairs(State.calls.byId) do
        local caller, callee = playerByKey(call.callerKey), playerByKey(call.calleeKey)
        -- A payphone caller has no phone: they must stay at a powered payphone.
        local callerOk
        if call.payphone then callerOk = Payphones.callerStillThere(caller, call.payphone)
        else callerOk = phoneWorks(caller, call.callerPhone) end
        if not callerOk or not phoneWorks(callee, call.calleePhone) then
            ended[#ended + 1] = call
        end
    end
    for _, call in ipairs(ended) do
        Calls.hangUp(State.calls, call.id, call.from)
        endCall(call, "dropped")
    end
end

Events.EveryOneMinute.Add(Util.safe("every minute", function()
    if isClient() then return end
    PhoneTick.run()
    for _, call in ipairs(Calls.expire(State.calls, getTimestampMs() / 1000)) do
        endCall(call, "missed")
        -- Rang out: the machine at home picks up for the caller.
        if KnoxMobile.Machines then KnoxMobile.Machines.pickUp(playerByKey(call.callerKey), call.to) end
    end
    checkCalls()
    -- Story texts land on their own minute, each player's at its own time (0.2.4).
    Messaging.deliverDue()
end))

Events.EveryTenMinutes.Add(Util.safe("every ten minutes", function()
    if isClient() then return end
    checkRepeaters(10)
    tickWorldChargers()
    Messaging.releaseStory()
    for _, p in ipairs(Util.players()) do Messaging.deliverTo(p) end
    purgeLost()
end))

local accessoryCount = #Accessories
Util.log("server ready;", accessoryCount, "accessory types;", Sim.MAX_CONTACTS, "contacts per SIM")

return Server
