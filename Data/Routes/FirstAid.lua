local _, ns = ...

ns.Routes = ns.Routes or {}

local SOURCE = "Warcraft Tavern · First Aid Leveling Guide (1-300) · 2026-11-15"
local MANUAL_VENDORS = { kind = "vendor", noteKey = "RECIPE_TAG_FIRST_AID_MANUAL" }
local TRIAGE_DOCTOR = { kind = "vendor", noteKey = "RECIPE_TAG_TRIAGE" }
local GREATER_MANUAL = { kind = "vendor", noteKey = "RECIPE_TAG_GREATER_HEALING" }
local SUPERIOR_MANUAL = { kind = "vendor", noteKey = "RECIPE_TAG_SUPERIOR_HEALING" }
local MAJOR_MANUAL = { kind = "vendor", noteKey = "RECIPE_TAG_MAJOR_HEALING" }

local function Step(from, to, itemID, crafts, reagents, recipeSource)
    return { from = from, to = to, itemID = itemID, crafts = crafts, reagents = reagents, recipeSource = recipeSource }
end

local BANDAGES = {
    Step(1, 40, 1251, 50, { { 2589, 1 } }),
    Step(40, 80, 2581, 60, { { 2589, 2 } }),
    Step(80, 115, 3530, 50, { { 2592, 1 } }),
    Step(115, 150, 3531, 50, { { 2592, 2 } }),
    Step(150, 180, 6450, 45, { { 4306, 1 } }),
    Step(180, 210, 6451, 45, { { 4306, 2 } }, MANUAL_VENDORS),
    Step(210, 240, 8544, 50, { { 4338, 1 } }, MANUAL_VENDORS),
    Step(240, 260, 8545, 30, { { 4338, 2 } }, TRIAGE_DOCTOR),
    Step(260, 290, 14529, 45, { { 14047, 1 } }, TRIAGE_DOCTOR),
    Step(290, 300, 14530, 15, { { 14047, 2 } }, TRIAGE_DOCTOR),
}

local POTIONS = {
    Step(1, 55, 118, 55, { { 3371, 1 }, { 2678, 1 }, { 2447, 1 } }),
    Step(55, 110, 858, 60, { { 3371, 1 }, { 2678, 2 }, { 2450, 1 } }),
    Step(110, 155, 929, 60, { { 3372, 1 }, { 2692, 1 }, { 2453, 1 } }),
    Step(155, 180, 1710, 30, { { 3372, 1 }, { 2692, 3 }, { 3357, 1 } }, GREATER_MANUAL),
    Step(180, 215, 6451, 50, { { 4306, 2 } }, MANUAL_VENDORS),
    Step(215, 240, 3928, 30, { { 8925, 1 }, { 3713, 1 }, { 8838, 1 } }, SUPERIOR_MANUAL),
    Step(240, 260, 8545, 30, { { 4338, 2 } }, TRIAGE_DOCTOR),
    Step(260, 275, 14529, 25, { { 14047, 1 } }, TRIAGE_DOCTOR),
    Step(275, 300, 13446, 30, { { 8925, 1 }, { 3713, 3 }, { 13464, 1 } }, MAJOR_MANUAL),
}

ns.Routes[129] = {
    variants = {
        { key = "bandages", labelKey = "ROUTE_BANDAGES", source = SOURCE, steps = BANDAGES },
        { key = "potions", labelKey = "ROUTE_POTIONS", source = SOURCE, steps = POTIONS },
    },
}
