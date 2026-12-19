local _, ns = ...

ns.Routes = ns.Routes or {}

local MANUAL_VENDORS = { kind = "vendor", noteKey = "RECIPE_TAG_FIRST_AID_MANUAL" }
local TRIAGE_DOCTOR = { kind = "vendor", noteKey = "RECIPE_TAG_TRIAGE" }

local function Step(from, to, itemID, crafts, reagents, recipeSource)
    return { from = from, to = to, itemID = itemID, crafts = crafts, reagents = reagents, recipeSource = recipeSource }
end

ns.Routes[129] = {
    source = "Warcraft Tavern · First Aid Leveling Guide (1-300) · 2026-11-15",
    steps = {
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
    },
}
