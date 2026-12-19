local _, ns = ...

local FISHING = 356

local COASTAL_STARTER = { "DARKSHORE", "TELDRASSIL", "WESTFALL", "DUROTAR", "SILVERPINE", "BARRENS", "TIRISFAL" }
local STARTER_INLAND = { "ELWYNN", "DUN_MOROGH", "DUROTAR", "MULGORE", "TELDRASSIL", "TIRISFAL" }
local CITIES = { "DARNASSUS", "IRONFORGE", "STORMWIND", "ORGRIMMAR", "THUNDER_BLUFF" }
local MID_INLAND = { "ARATHI", "ASHENVALE", "DUSKWOOD", "REDRIDGE", "STONETALON", "THOUSAND_NEEDLES" }
local TROUT_WATERS = { "DUSTWALLOW", "ALTERAC", "STRANGLETHORN", "WESTERN_PLAGUELANDS", "MOONGLADE", "FERALAS", "FELWOOD", "HINTERLANDS" }
local HIGH_INLAND = { "FERALAS", "FELWOOD", "MOONGLADE", "HINTERLANDS", "UNGORO", "WESTERN_PLAGUELANDS" }

local function Fish(englishName, minSkill, zones)
    return { en = englishName, gather = { skill = FISHING, minSkill = minSkill, zones = zones } }
end

ns.DefineItems({
    [6303] = Fish("Raw Slitherskin Mackerel", 1, COASTAL_STARTER),
    [6291] = Fish("Raw Brilliant Smallfish", 1, STARTER_INLAND),
    [6289] = Fish("Raw Longjaw Mud Snapper", 1, CITIES),
    [6308] = Fish("Raw Bristle Whisker Catfish", 51, MID_INLAND),
    [8365] = Fish("Raw Mithril Head Trout", 126, TROUT_WATERS),
    [13758] = Fish("Raw Redgill", 201, HIGH_INLAND),
})
