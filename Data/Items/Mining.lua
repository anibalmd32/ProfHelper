local _, ns = ...

local MINING = 186

local EARLY_ZONES = { "ELWYNN", "DUN_MOROGH", "DUROTAR", "MULGORE", "WESTFALL", "SILVERPINE", "BARRENS", "LOCH_MODAN" }
local TIN_ZONES = { "WESTFALL", "SILVERPINE", "BARRENS", "LOCH_MODAN" }
local SILVER_ZONES = { "BARRENS", "HILLSBRAD", "DUSKWOOD", "ASHENVALE" }
local MID_ZONES = { "ARATHI", "ALTERAC", "STRANGLETHORN", "THOUSAND_NEEDLES", "HILLSBRAD", "DUSKWOOD", "ASHENVALE" }
local MITHRIL_ZONES = { "BADLANDS", "SEARING_GORGE", "FERALAS", "TANARIS", "HINTERLANDS", "WESTERN_PLAGUELANDS", "BLASTED_LANDS" }
local DARK_IRON_ZONES = { "SEARING_GORGE", "BURNING_STEPPES" }
local THORIUM_ZONES = { "WINTERSPRING", "WESTERN_PLAGUELANDS", "EASTERN_PLAGUELANDS", "FERALAS", "SILITHUS", "UNGORO", "BURNING_STEPPES", "TANARIS" }

local function Ore(englishName, minSkill, zones)
    return { en = englishName, gather = { skill = MINING, minSkill = minSkill, zones = zones } }
end

local function Stone(englishName, oreItemID)
    return { en = englishName, gather = { skill = MINING, fromOre = oreItemID } }
end

local function Bar(englishName, minSkill, reagents, yield)
    return { en = englishName, smelt = { minSkill = minSkill, reagents = reagents, yield = yield or 1 } }
end

local function Gem(englishName, oreItemIDs)
    return { en = englishName, byproductOf = oreItemIDs }
end

ns.DefineItems({
    [2770] = Ore("Copper Ore", 1, EARLY_ZONES),
    [2771] = Ore("Tin Ore", 65, TIN_ZONES),
    [2775] = Ore("Silver Ore", 75, SILVER_ZONES),
    [2772] = Ore("Iron Ore", 125, MID_ZONES),
    [2776] = Ore("Gold Ore", 155, MID_ZONES),
    [3858] = Ore("Mithril Ore", 175, MITHRIL_ZONES),
    [7911] = Ore("Truesilver Ore", 230, MITHRIL_ZONES),
    [11370] = Ore("Dark Iron Ore", 230, DARK_IRON_ZONES),
    [10620] = Ore("Thorium Ore", 245, THORIUM_ZONES),

    [2835] = Stone("Rough Stone", 2770),
    [2836] = Stone("Coarse Stone", 2771),
    [2838] = Stone("Heavy Stone", 2772),
    [7912] = Stone("Solid Stone", 3858),
    [12365] = Stone("Dense Stone", 10620),

    [2840] = Bar("Copper Bar", 1, { { 2770, 1 } }),
    [3576] = Bar("Tin Bar", 65, { { 2771, 1 } }),
    [2841] = Bar("Bronze Bar", 65, { { 2770, 1 }, { 2771, 1 } }, 2),
    [2842] = Bar("Silver Bar", 75, { { 2775, 1 } }),
    [3575] = Bar("Iron Bar", 125, { { 2772, 1 } }),
    [3577] = Bar("Gold Bar", 155, { { 2776, 1 } }),
    [3860] = Bar("Mithril Bar", 175, { { 3858, 1 } }),
    [6037] = Bar("Truesilver Bar", 230, { { 7911, 1 } }),
    [12359] = Bar("Thorium Bar", 250, { { 10620, 1 } }),

    [1210] = Gem("Shadowgem", { 2770, 2771 }),
    [1206] = Gem("Moss Agate", { 2771 }),
    [1705] = Gem("Lesser Moonstone", { 2771, 2775 }),
    [3864] = Gem("Citrine", { 2772, 3858 }),
    [7909] = Gem("Aquamarine", { 2776, 3858, 7911 }),
    [7910] = Gem("Star Ruby", { 3858, 7911, 10620 }),
    [12799] = Gem("Large Opal", { 10620 }),
})
