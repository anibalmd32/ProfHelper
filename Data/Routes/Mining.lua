local _, ns = ...

ns.Routes = ns.Routes or {}

local function Step(from, to, gathers, smeltItemID, noteKey)
    return {
        from = from,
        to = to,
        gathers = gathers,
        itemID = smeltItemID,
        noteKey = noteKey,
    }
end

ns.Routes[186] = {
    source = "Warcraft Tavern · Mining Overview (WoW Forever)",
    steps = {
        Step(1, 65, { 2770 }, 2840),
        Step(65, 125, { 2771, 2770, 2775 }, 2841),
        Step(125, 175, { 2772, 2776, 2775 }, 3575),
        Step(175, 230, { 3858, 2772, 2776 }, 3860),
        Step(230, 245, { 3858, 7911, 11370 }, 6037),
        Step(245, 300, { 10620 }, 12359, "MINING_AZEROTHIUM"),
    },
}
