-- 0.3.7: Period mode (sandbox "Phone eras" = Period, docs/research/PLAN_NEXT_2026-12.md). The most common complaint
-- about every phone mod is "smartphones didn't exist in 1993". Period mode keeps the world to July 1993: only the
-- 1993 phones (the brick, the bag phone, the car phone), carried by the people who had them then, offices and well-off
-- homes and cars over ordinary houses, pagers everywhere. The modern phones are what the lore says they are:
-- classified prototypes, found only in army storage. Pure Lua 5.1, no game calls.
local Period = {}

function Period.on(settings)
    return type(settings) == "table" and settings.EraLimit == "Period"
end

-- Zombies: the outfits (vanilla Build 42 clothing.xml names) of people who carried a phone in 1993. Their chance is
-- the sandbox "Zombies carrying a phone" times CARRIER; anyone else's is that times OTHER.
local CARRIERS = {
    OfficeWorker = true, OfficeWorkerSkirt = true, Classy = true, Doctor = true, Golfer = true, Agent = true,
    Police = true, PoliceState = true, Sheriff_Deputy = true, Judge_Matt_Hass = true, Mayor_West_point = true,
    Thug = true,
}
Period.CARRIER, Period.OTHER = 4, 0.1

function Period.zombieFactor(outfit)
    if outfit and CARRIERS[outfit] then return Period.CARRIER end
    return Period.OTHER
end

-- A car phone is wired into a car: never in a pocket.
function Period.onBody(model)
    return model ~= nil and model.form ~= "Car phone"
end

-- Houses and cars (Core/Loot.LOOSE lists, the glove box): each list's phone budget times this. Unlisted lists: 0.35.
Period.LOOSE = {
    BedroomSidetableClassy = 1.2, BedroomDresserClassy = 1.2, LivingRoomSideTableClassy = 1.2,
    BedroomSidetable = 0.35, BedroomDresser = 0.35, LivingRoomSideTable = 0.35,
    BedroomSidetableRedneck = 0.1, BedroomDresserRedneck = 0.1, KitchenRandom = 0.2,
    OfficeDesk = 1.5, OfficeDrawers = 1.5, DeskGeneric = 1.2, OfficeDeskHome = 0.8,
}
Period.GLOVEBOX = 1.5
-- 61 million Americans carried a pager by 1994: pagers turn up this many times as often.
Period.PAGERS = 3

function Period.looseFactor(list)
    return Period.LOOSE[list] or 0.35
end

-- Classified prototypes: the modern phones, one per this many army storage containers as the game fills them
-- (server/KnoxMobile/Loot.lua), times RarityMultiplier. New and sealed ("newInBox"), never anyone's phone.
Period.PROTOTYPE_CHANCE = 0.04
local MILITARY_ROOMS = { armystorage = true, armytent = true, militarycrate = true, militarylocker = true, oldarmy = true }

function Period.isMilitaryRoom(room)
    return type(room) == "string" and MILITARY_ROOMS[room:lower()] == true
end

function Period.prototypes(registry)
    local out = {}
    for _, m in ipairs(registry.list or {}) do if m.year > 1993 then out[#out + 1] = m end end
    return out
end

return Period
