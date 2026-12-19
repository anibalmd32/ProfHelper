local _, ns = ...

local function PrintCurrentMap()
    local mapID = C_Map.GetBestMapForUnit("player")
    local info = mapID and C_Map.GetMapInfo(mapID)
    ns.Print(string.format(ns.L.MAP_ID, tostring(mapID), info and info.name or "?"))
end

local COMMANDS = {
    [""] = ns.UI.MainFrame.Toggle,
    map = PrintCurrentMap,
}

SLASH_PROFHELPER1 = "/ph"
SLASH_PROFHELPER2 = "/profhelper"

SlashCmdList.PROFHELPER = function(input)
    local command = strtrim(input or ""):lower()
    local handler = COMMANDS[command] or ns.UI.MainFrame.Toggle
    handler()
end

ns.On("PLAYER_LOGIN", function()
    ns.Print(ns.L.LOADED)
end)
