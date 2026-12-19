local addonName, ns = ...

ns.Database = {}

local SCHEMA_VERSION = 1

local DEFAULTS = {
    version = SCHEMA_VERSION,
    characters = {},
    prices = {},
    vendors = {},
    recipes = {},
    ui = {
        selectedSkillLine = 164,
        selectedTab = 1,
        auctionView = "total",
        auctionPanelOpen = true,
        routeVariants = {},
        layout = { width = 860, height = 580 },
    },
}

local function ApplyDefaults(target, defaults)
    for key, value in pairs(defaults) do
        if target[key] == nil then
            target[key] = type(value) == "table" and CopyTable(value) or value
        elseif type(value) == "table" and type(target[key]) == "table" then
            ApplyDefaults(target[key], value)
        end
    end
end

local function ResetIfLegacy(saved)
    if type(saved) ~= "table" or saved.version ~= SCHEMA_VERSION then
        return {}
    end
    return saved
end

function ns.Database.Get()
    return ProfHelperDB
end

function ns.Database.Character(key)
    local characters = ProfHelperDB.characters
    characters[key] = characters[key] or { known = {} }
    return characters[key]
end

ns.On("ADDON_LOADED", function(loadedName)
    if loadedName ~= addonName then
        return
    end
    ProfHelperDB = ResetIfLegacy(ProfHelperDB)
    ApplyDefaults(ProfHelperDB, DEFAULTS)
    ns.Send("DATABASE_READY")
end)
