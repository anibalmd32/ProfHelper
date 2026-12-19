local _, ns = ...

ns.Routes = ns.Routes or {}

local function Step(from, to, gathers, zones, noteKey)
    return { from = from, to = to, gathers = gathers, zones = zones, noteKey = noteKey }
end

ns.Routes[356] = {
    source = "Warcraft Tavern · Fishing Leveling Guide (1-300) · 2026-11-18",
    steps = {
        Step(1, 75, { 6303 }, {
            Alliance = { "DARKSHORE", "TELDRASSIL", "WESTFALL" },
            Horde = { "DUROTAR", "SILVERPINE", "BARRENS", "TIRISFAL" },
        }),
        Step(75, 150, { 6289 }, {
            Alliance = { "DARNASSUS", "IRONFORGE", "STORMWIND" },
            Horde = { "ORGRIMMAR", "THUNDER_BLUFF" },
        }),
        Step(150, 225, { 6308 }, {
            Both = { "ARATHI", "ASHENVALE", "DUSKWOOD", "REDRIDGE", "STONETALON", "THOUSAND_NEEDLES" },
        }, "FISHING_EXPERT_BOOK"),
        Step(225, 300, { 8365, 13758 }, {
            Both = { "FERALAS", "FELWOOD", "MOONGLADE", "HINTERLANDS", "UNGORO", "WESTERN_PLAGUELANDS" },
        }, "FISHING_ARTISAN_QUEST"),
    },
}
