-- The text files the mod keeps: photos on the server (server/KnoxMobile/PhotoStore.lua) and the self-test switch
-- (client/KnoxMobile/SelfTest.lua).
--
-- Build 42.23 (2026-12-14) gives each mod its own storage folder, getModStorage(). The old global getFileWriter and
-- getFileReader still work, but 42.23 routes them into that same folder and prints an upgrade notice, so they are
-- only the fallback for builds without ModStorage. Names stay as they were ("KnoxMobile/photos/<id>.txt"): ModStorage
-- reads fall back to the old Zomboid/Lua folder, so photos written before 42.23 are still found.
local Files = {}

local function storage()
    if getModStorage == nil then return nil end
    return getModStorage()
end

-- A writer with :write(text) and :close(), or nil. append keeps what the file already has.
function Files.writer(name, append)
    local s = storage()
    if s then
        if append then return s:appender(name) end
        return s:writer(name)
    end
    return getFileWriter(name, true, append == true)
end

-- A reader with :readLine() and :close(), or nil when there is no such file.
function Files.reader(name)
    local s = storage()
    if s then
        if not s:exists(name) then return nil end
        return s:reader(name)
    end
    return getFileReader(name, false)
end

-- The whole file as one string with its lines joined ("" for an empty file), or nil when there is no such file.
function Files.read(name)
    local r = Files.reader(name)
    if not r then return nil end
    local parts, line = {}, r:readLine()
    while line do
        parts[#parts + 1] = line
        line = r:readLine()
    end
    r:close()
    return table.concat(parts)
end

-- Replaces the file's contents. False when the game would not open it.
function Files.write(name, text)
    local w = Files.writer(name, false)
    if not w then return false end
    w:write(text)
    w:close()
    return true
end

return Files
