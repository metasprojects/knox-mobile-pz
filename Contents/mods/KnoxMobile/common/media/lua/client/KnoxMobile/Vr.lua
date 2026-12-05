-- Client: PZVR (Workshop 3816830877; VR on top of Project Viewpoint and ZombieBuddy). 0.3.0 made the phone large and
-- its text big in VR. 0.3.1, from a VR player's report (2026-11-06: the floating phone works, the one in your hand is
-- a dead brick; with PZVR Survivor and Knox Inventory it never opened at all), put the phone's screen on your hand:
--   PZVR Survivor: its window rule for mods (zone "wrist"), so the phone rides your off hand.
--   PZVR alone (or with Emmrsed): PZVR's palm page while your off-hand palm faces you; otherwise it floats.
-- 0.3.4 (Workshop, 2026-11-26, the same player: since then "Use phone" brings up nothing in VR): the floating phone,
-- the one a VR player saw work, is the default again in every setup, and nothing stands in its way:
--   PZVR alone (or with Emmrsed): the phone always floats, also when it was already open as the headset session
--     started (PZVR keeps windows open at that moment on its HUD only, its "baseline").
--   PZVR Survivor: its rule puts the phone in front of you ("front"), and the phone is marked to float always, so
--     Survivor's filter for other mods' HUD panels can't keep it off the view.
--   A headset session that starts or ends with the phone open reopens the phone for it.
-- The screen on your hand is a mod option (VR: phone screen on your hand), off by default. On, it falls back to the
-- floating phone whenever it can't set up: PZVR's palm page switched off, or PZVR refusing the phone as its page.
-- Either way, while a headset is on the phone never goes into Viewpoint's walk-and-look mode (that left the flat phone
-- blank: nothing to see or click), never takes the mouse (PZVR clicks by pointing), isn't raised into a hand, and the
-- 3D phone in a hand hides while the screen is open (UI/Phone.lua, panel.vr).
-- Built without a headset from the VR mods' own Lua (docs/research/PZVR_INTEROP.md); every call into them is guarded,
-- and the console says what was done ("[KnoxMobile] VR:" lines) for VR players' reports.
local Util = require "KnoxMobile/Game/Util"
local Tick = require "KnoxMobile/Game/Tick"

local Vr = { cached = nil, PALM_SCALE = 0.6, CHECK_MS = 500, wrapped = false }
KnoxMobile.Vr = Vr

-- Is PZVR in the active mods? (B42 lists some ids with a leading backslash.)
function Vr.active()
    if Vr.cached ~= nil then return Vr.cached end
    local found = false
    pcall(function()
        local mods = getActivatedMods()
        for i = 0, mods:size() - 1 do
            local id = tostring(mods:get(i)):gsub("^\\", ""):upper()
            if id == "PZVR" then found = true end
        end
    end)
    Vr.cached = found
    return found
end

-- Is a headset session live right now? PZVR's own test; its VrApi exists only when its Java part loaded.
function Vr.running()
    if VrApi == nil then return false end
    local ok, status = pcall(function() return VrApi.status() end)
    return ok and tostring(status) == "VR_ACTIVE"
end

-- The hand that holds the phone's screen: the one that isn't pointing. PZVR numbers hands 0 = left, 1 = right, and
-- points with the dominant one.
function Vr.offHand()
    local ok, h = pcall(function() return VrApi.dominantHandIndex() end)
    return (ok and tonumber(h) == 0) and 1 or 0
end

-- The player's choice (Options): the phone's screen on the off hand, or floating in front of you (the default).
function Vr.wantsHand()
    local Options = KnoxMobile.Options
    return Options ~= nil and Options.vrHand ~= nil and Options.vrHand() == true
end

-- The phone's window type for PZVR Survivor. Survivor draws windows whose type starts with "Knox" on the Knox
-- Inventory screen (its "Knox" plane), so in VR with Survivor the phone goes by a name of its own. Survivor 0.9.4's
-- Java reads the type from the window's own table, and a window without one (and without a title, a close button or
-- button controls, like the phone) counts as another mod's passive HUD panel and stays off the VR view: why the phone
-- never showed with Survivor in 0.3.0. The type plus a window rule for it keep the phone on the view.
Vr.SURVIVOR_TYPE = "MobilePhonePanelKM"

-- PZVR Survivor's rule for the phone's window, by its type: in front of you, or on the off hand. Pushed again when the
-- choice changes; a player's own move of the window (grip it and let go) still wins, as Survivor keeps it.
function Vr.survivorRule()
    if not (PZVRSurvivor and PZVRSurvivor.registerWindow) then return nil end
    local zone = (Vr.wantsHand() and not Vr.wristFailed) and "wrist" or "front"
    if Vr.survivorZone == zone then return zone end
    local rule = zone == "wrist" and { zone = "wrist", scale = 0.7, force = true } or { zone = "front", force = true }
    local failed = false
    for _, kind in ipairs({ Vr.SURVIVOR_TYPE, "KnoxMobilePhonePanel" }) do
        local ok, err = pcall(PZVRSurvivor.registerWindow, kind, rule)
        if not ok then
            failed = true
            Util.log("VR: PZVR Survivor window rule (" .. zone .. ") failed: " .. tostring(err))
        end
    end
    Vr.survivorZone = zone
    if failed and zone == "wrist" then
        -- No hand rule: the phone floats in front, the way Survivor shows any window.
        Vr.wristFailed = true
        return Vr.survivorRule()
    end
    return zone
end

-- PZVR Survivor: keep the phone floating whatever Survivor's filters say (its own chest menu does the same for the
-- Knox Inventory screen). Needs the window's Java object, so it runs once the phone is on screen.
local function survivorFloat(panel, on)
    if PZVRSurvivorApi == nil or not panel.javaObject then return false end
    local ok, err = pcall(function() PZVRSurvivorApi.floatAlways(panel.javaObject, on) end)
    if not ok and not Vr.floatFailed then
        Vr.floatFailed = true
        Util.log("VR: PZVR Survivor floatAlways failed: " .. tostring(err))
    end
    return ok
end

-- The open phone while a headset is on.
local function vrPhone()
    local UI = KnoxMobile.UI
    local p = UI and UI.panel
    if p and p.vr and p.javaObject and p:isVisible() then return p end
    return nil
end

-- Is the whole phone on the screen? PZVR draws its palm page from the window's place on the 2D screen and cuts off
-- whatever is past the screen's edge (Java HandUI.rect), so a phone that doesn't fit floats instead.
function Vr.onScreen(phone)
    local ok, yes = pcall(function()
        local x, y = phone:getAbsoluteX(), phone:getAbsoluteY()
        return x >= 0 and y >= 0 and x + phone:getWidth() <= getCore():getScreenWidth()
            and y + phone:getHeight() <= getCore():getScreenHeight()
    end)
    return ok and yes == true
end

-- PZVR without Survivor, the hand option on: does the phone go on the palm page this tick? Only while your off-hand
-- palm faces you, PZVR's palm page is switched on, its full HUD (B) is closed, the whole phone is on the screen, and
-- the palm page never failed. (PZVR 0.1.5's Java: any window set as the palm page is drawn there, through the same
-- capture as its floating windows, and pointing at the palm clicks that window: nothing in it is PZVR-only.)
function Vr.palmWanted(phone)
    if not Vr.wantsHand() or Vr.palmFailed then return false end
    if phone and not Vr.onScreen(phone) then return false end
    local ok, yes = pcall(function()
        return VrApi.palmVisible() and VrApi.palmPageEnabled() and not VrApi.fullHud()
    end)
    return ok and yes == true
end

-- PZVR without Survivor: wraps PZVR's hand UI tick. The phone is a floating window, like any new window PZVR sees,
-- except while it is the palm page (the hand option). PZVR's baseline (windows open when the headset session
-- started, shown on its HUD only) never holds it.
local function wrapHandUI()
    if Vr.wrapped or PZVRSurvivor ~= nil or not (PZVRHandUI and type(PZVRHandUI.tick) == "function") then return end
    Vr.wrapped = true
    local tick = PZVRHandUI.tick
    PZVRHandUI.tick = function(p, active, ...)
        local phone = vrPhone()
        local palm = phone ~= nil and Vr.palmWanted(phone)
        if phone then
            if PZVRHandUI.baseline then PZVRHandUI.baseline[phone.javaObject] = palm or nil end
            if palm then PZVRHandUI.dismissed = true end -- PZVR's own palm pages stand aside
        end
        Vr.onPalm = palm
        tick(p, active, ...)
        if palm then
            local ok, err = pcall(function()
                VrApi.palmScale(Vr.PALM_SCALE)
                VrApi.palmPage(phone.javaObject, phone:getAbsoluteX(), phone:getAbsoluteY(), phone:getWidth(),
                    phone:getHeight())
            end)
            if not ok then
                -- From the next tick on the phone floats; PZVR's own palm pages come back.
                Vr.palmFailed, Vr.onPalm = true, false
                if PZVRHandUI.baseline then PZVRHandUI.baseline[phone.javaObject] = nil end
                PZVRHandUI.dismissed = false
                Util.log("VR: palm page failed, the phone floats instead: " .. tostring(err))
            end
        end
    end
end

-- Where the phone goes, for the console.
local function placement()
    if PZVRSurvivor ~= nil then
        return Vr.survivorZone == "wrist" and "PZVR Survivor, off hand" or "PZVR Survivor, in front"
    end
    if not Vr.wrapped then return "PZVR floats it, hand UI not wrapped" end
    if Vr.wantsHand() and not Vr.palmFailed then return "floats; palm page while your off-hand palm faces you" end
    return "floats"
end

-- PZVR Survivor, the phone on your off hand: that hand is busy holding it, the way Survivor marks a hand holding its
-- map or chest menu. Otherwise Survivor's watch comes up on the same wrist, over the phone, as you raise that hand
-- to read it.
local BUSY = "KnoxMobilePhone"
local function survivorHold(panel)
    local busy = PZVRSurvivor and PZVRSurvivor.busy
    if type(busy) ~= "table" or Vr.survivorZone ~= "wrist" then return end
    local h = Vr.offHand()
    if busy[h] ~= nil then return end -- Survivor's own map or menu has that hand
    busy[h] = BUSY
    panel.vrBusyHand = h
end

local function survivorLetGo(panel)
    local h = panel.vrBusyHand
    panel.vrBusyHand = nil
    local busy = PZVRSurvivor and PZVRSurvivor.busy
    if h ~= nil and type(busy) == "table" and busy[h] == BUSY then busy[h] = nil end
end

-- UI.open: the phone panel, opened with a headset on (before it goes on screen).
function Vr.opened(panel)
    if not panel.vr then return end
    if PZVRSurvivor ~= nil then
        -- Survivor reads a window's Type from the window itself (rawget), not from its class.
        panel.Type = Vr.SURVIVOR_TYPE
        Vr.survivorRule()
        survivorHold(panel)
    end
    local palmOn = "?"
    pcall(function() palmOn = tostring(VrApi.palmPageEnabled()) end)
    Util.log("VR: phone open (" .. placement() .. "), hand " .. Vr.offHand() .. ", palm page enabled " .. palmOn)
end

-- UI.close: Survivor's float mark goes with the window; PZVR's own palm pages come back at once.
function Vr.closed(panel)
    if not panel.vr then return end
    if panel.vrFloat then
        panel.vrFloat = nil
        survivorFloat(panel, false)
    end
    survivorLetGo(panel)
    if Vr.onPalm and PZVRHandUI then
        Vr.onPalm = false
        PZVRHandUI.dismissed = false
    end
end

-- Twice a second while PZVR is active: Survivor's float mark for a phone that just came on screen, and a headset
-- session that started or ended with the phone open (seen twice in a row, so a short session hiccup doesn't count).
-- Opened on the flat screen in Viewpoint's first person the phone may be in walk-and-look mode, which draws nothing
-- on the flat phone: in the headset it reopens as a VR phone.
function Vr.check()
    if not Vr.active() then return end
    local UI = KnoxMobile.UI
    local p = UI and UI.panel
    if not p then Vr.flips = nil; return end
    if p.vr and PZVRSurvivor ~= nil and not p.vrFloat and p.javaObject then
        p.vrFloat = survivorFloat(p, true) or nil
    end
    local now = Vr.running()
    if (p.vr == true) == now then Vr.flips = nil; return end
    Vr.flips = (Vr.flips or 0) + 1
    if Vr.flips < 2 then return end
    Vr.flips = nil
    Util.log("VR: headset session " .. (now and "started" or "ended") .. " with the phone open; reopening it")
    local player, item = p.player, p.item
    if now then UI.walk = false end
    UI.reopen(player, item)
    -- Back on the flat screen the phone goes up into a hand again (in VR it wasn't raised).
    if not now and KnoxMobile.Hold and UI.panel then KnoxMobile.Hold.raise(player, item) end
end

Tick.add("vr phone", function() Vr.check() end, Vr.CHECK_MS)

function Vr.setup()
    if not Vr.active() then return end
    Vr.survivorRule()
    wrapHandUI()
    local status = "?"
    pcall(function() status = tostring(VrApi.status()) end)
    Util.log("VR: PZVR " .. (VrApi ~= nil and ("loaded, " .. status) or "enabled, Java part not loaded")
        .. (PZVRSurvivor ~= nil and ", PZVR Survivor" or "")
        .. (EmmrsedVR ~= nil and ", Emmrsed" or "") .. (Vr.wrapped and ", hand UI wrapped" or "")
        .. ", phone screen on your hand " .. (Vr.wantsHand() and "on" or "off"))
end

Events.OnGameStart.Add(Util.safe("vr setup", function() Vr.setup() end))

return Vr
