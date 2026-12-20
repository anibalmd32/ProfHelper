local _, ns = ...

ns.Routes = ns.Routes or {}

local AUCTION = { kind = "auction" }
local RAGE_VENDORS = { kind = "vendor", noteKey = "RECIPE_TAG_RAGE" }
local GREAT_RAGE_VENDORS = { kind = "vendor", noteKey = "RECIPE_TAG_GREAT_RAGE" }
local NATURE_VENDORS = { kind = "vendor", noteKey = "RECIPE_TAG_NATURE_PROTECTION" }
local STONESHIELD_QUEST = { kind = "vendor", noteKey = "RECIPE_TAG_STONESHIELD" }

local function Step(from, to, itemID, crafts, reagents, recipeSource)
    return { from = from, to = to, itemID = itemID, crafts = crafts, reagents = reagents, recipeSource = recipeSource }
end

ns.Routes[171] = {
    source = "Warcraft Tavern · Alchemy Leveling Guide (1-300) · 2026-12-03",
    steps = {
        Step(1, 13, 247755, 13, { { 765, 1 }, { 3371, 1 } }),
        Step(13, 63, 5997, 51, { { 765, 1 }, { 2447, 1 }, { 3371, 1 } }),
        Step(63, 104, 5631, 44, { { 5635, 1 }, { 2450, 1 }, { 3371, 1 } }, RAGE_VENDORS),
        Step(104, 130, 6662, 28, { { 6522, 1 }, { 2449, 1 }, { 3371, 1 } }, AUCTION),
        Step(130, 167, 6371, 56, { { 6359, 2 }, { 3371, 1 } }),
        Step(167, 176, 6373, 11, { { 6371, 2 }, { 3356, 1 }, { 3372, 1 } }),
        Step(176, 215, 5633, 47, { { 5637, 1 }, { 3356, 1 }, { 3372, 1 } }, GREAT_RAGE_VENDORS),
        Step(215, 230, 6052, 22, { { 3357, 1 }, { 3820, 1 }, { 3372, 1 } }, NATURE_VENDORS),
        Step(230, 244, 4623, 17, { { 3858, 1 }, { 3821, 1 }, { 3372, 1 } }, STONESHIELD_QUEST),
        Step(244, 265, 9179, 25, { { 8839, 1 }, { 3358, 1 }, { 8925, 1 } }),
        Step(265, 300, 13445, 43, { { 13423, 2 }, { 8838, 1 }, { 8925, 1 } }),
    },
}
