local _, ns = ...

local HERBALISM = 182

local STARTER = { "ELWYNN", "DUN_MOROGH", "TELDRASSIL", "DUROTAR", "MULGORE", "TIRISFAL" }
local LOW = { "BARRENS", "DARKSHORE", "LOCH_MODAN", "SILVERPINE" }
local MID = { "WETLANDS", "HILLSBRAD", "STONETALON" }
local UPPER_MID = { "ARATHI", "STRANGLETHORN" }
local HIGH = { "TANARIS", "SEARING_GORGE" }
local HINTERLANDS = { "HINTERLANDS" }
local TOP = { "FELWOOD", "UNGORO" }

local function Merge(...)
    local merged = {}
    for _, zones in ipairs({ ... }) do
        for _, zone in ipairs(zones) do
            table.insert(merged, zone)
        end
    end
    return merged
end

local function Herb(englishName, minSkill, zones)
    return { en = englishName, gather = { skill = HERBALISM, minSkill = minSkill, zones = zones } }
end

ns.DefineItems({
    [2447] = Herb("Peacebloom", 1, STARTER),
    [765] = Herb("Silverleaf", 1, STARTER),
    [2449] = Herb("Earthroot", 15, STARTER),
    [785] = Herb("Mageroyal", 50, LOW),
    [2450] = Herb("Briarthorn", 70, LOW),
    [3820] = Herb("Stranglekelp", 85, LOW),
    [2453] = Herb("Bruiseweed", 100, MID),
    [3355] = Herb("Wild Steelbloom", 115, MID),
    [3369] = Herb("Grave Moss", 120, {}),
    [3356] = Herb("Kingsblood", 125, Merge(MID, UPPER_MID)),
    [3357] = Herb("Liferoot", 150, Merge(MID, UPPER_MID)),
    [3818] = Herb("Fadeleaf", 160, UPPER_MID),
    [3821] = Herb("Goldthorn", 170, UPPER_MID),
    [3358] = Herb("Khadgar's Whisker", 185, UPPER_MID),
    [3819] = Herb("Wintersbite", 195, {}),
    [4625] = Herb("Firebloom", 205, HIGH),
    [8831] = Herb("Purple Lotus", 210, Merge(HIGH, HINTERLANDS)),
    [8836] = Herb("Arthas' Tears", 220, {}),
    [8838] = Herb("Sungrass", 230, Merge(HINTERLANDS, TOP)),
    [8839] = Herb("Blindweed", 235, {}),
    [8845] = Herb("Ghost Mushroom", 245, HINTERLANDS),
    [8846] = Herb("Gromsblood", 250, TOP),
    [13464] = Herb("Golden Sansam", 260, Merge(HINTERLANDS, TOP)),
    [13463] = Herb("Dreamfoil", 270, TOP),
    [13465] = Herb("Mountain Silversage", 280, TOP),
    [13466] = Herb("Plaguebloom", 285, TOP),
    [13467] = Herb("Icecap", 290, TOP),
    [13468] = Herb("Black Lotus", 300, TOP),
})
