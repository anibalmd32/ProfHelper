local _, ns = ...

ns.Routes = ns.Routes or {}

local PLANS_FROM_AUCTION = { kind = "auction" }
local PLANS_FROM_MAGNUS = { kind = "vendor", npc = "Magnus Frostwake", zone = "WESTERN_PLAGUELANDS", noteKey = "RECIPE_MAGNUS" }

local function Step(from, to, itemID, crafts, reagents, recipeSource)
    return {
        from = from,
        to = to,
        itemID = itemID,
        crafts = crafts,
        reagents = reagents,
        recipeSource = recipeSource,
    }
end

ns.Routes[164] = {
    source = "Warcraft Tavern · Blacksmithing Leveling Guide (1-300) · 2026-12-03",
    steps = {
        Step(1, 32, 2862, 36, { { 2835, 1 } }),
        Step(32, 84, 3470, 145, { { 2835, 2 } }),
        Step(84, 100, 2865, 16, { { 2841, 6 } }),
        Step(100, 118, 3486, 32, { { 2838, 3 } }),
        Step(118, 135, 2850, 19, { { 2841, 5 }, { 2319, 2 }, { 2880, 4 } }),
        Step(135, 166, 3840, 32, { { 3575, 7 }, { 3486, 1 }, { 2605, 1 } }, PLANS_FROM_AUCTION),
        Step(166, 175, 3835, 12, { { 3575, 6 }, { 2605, 1 } }),
        Step(175, 185, 7966, 30, { { 7912, 4 } }),
        Step(185, 211, 7941, 26, { { 3860, 12 }, { 3864, 2 }, { 7966, 1 }, { 4234, 4 } }),
        Step(211, 225, 7945, 14, { { 3860, 16 }, { 7971, 1 }, { 1210, 4 }, { 7966, 1 }, { 4304, 2 } }),
        Step(225, 235, 12644, 17, { { 12365, 4 } }),
        Step(235, 238, 7945, 4, { { 3860, 16 }, { 7971, 1 }, { 1210, 4 }, { 7966, 1 }, { 4304, 2 } }),
        Step(238, 249, 7944, 13, { { 3860, 14 }, { 7909, 1 }, { 1705, 2 }, { 1206, 2 }, { 7966, 1 } }, PLANS_FROM_AUCTION),
        Step(249, 267, 7947, 22, { { 3860, 12 }, { 6037, 6 }, { 7910, 2 }, { 7966, 1 }, { 4304, 2 } }, PLANS_FROM_MAGNUS),
        Step(267, 281, 12773, 30, { { 12359, 10 }, { 12799, 1 }, { 12644, 1 }, { 8170, 2 } }, PLANS_FROM_MAGNUS),
        Step(281, 300, 12414, 20, { { 12359, 26 }, { 11186, 4 } }, PLANS_FROM_AUCTION),
    },
}
