local _, ns = ...

ns.Routes = ns.Routes or {}

local COOKING_VENDORS = { kind = "vendor", noteKey = "RECIPE_TAG_COOKING_VENDORS" }
local KELSEY_YANCE = { kind = "vendor", noteKey = "RECIPE_TAG_KELSEY" }

local function Step(from, to, itemID, crafts, reagents, recipeSource)
    return { from = from, to = to, itemID = itemID, crafts = crafts, reagents = reagents, recipeSource = recipeSource }
end

local function Milestone(at, unlocksCap, titleKey, iconItemID, reagents)
    return {
        from = at,
        to = at,
        unlocksCap = unlocksCap,
        titleKey = titleKey,
        iconItemID = iconItemID,
        crafts = 1,
        reagents = reagents,
    }
end

ns.Routes[185] = {
    source = "Warcraft Tavern · Cooking Leveling Guide (1-300) · 2026-11-08",
    steps = {
        Step(1, 50, 787, 55, { { 6303, 1 } }, COOKING_VENDORS),
        Step(50, 100, 4592, 60, { { 6289, 1 } }, COOKING_VENDORS),
        Step(100, 150, 4593, 60, { { 6308, 1 } }, COOKING_VENDORS),
        Step(150, 175, 5527, 30, { { 5504, 1 }, { 2692, 1 } }),
        Step(175, 225, 8364, 60, { { 8365, 1 } }, COOKING_VENDORS),
        Milestone(225, 300, "COOKING_ARTISAN_QUEST", 7974, { { 12207, 12 }, { 7974, 10 }, { 8932, 20 } }),
        Step(225, 300, 13930, 150, { { 13758, 1 } }, KELSEY_YANCE),
    },
}
