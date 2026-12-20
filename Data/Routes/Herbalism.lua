local _, ns = ...

ns.Routes = ns.Routes or {}

local function Step(from, to, gathers, zones)
    return { from = from, to = to, gathers = gathers, zones = { Both = zones } }
end

ns.Routes[182] = {
    source = "Warcraft Tavern · Herbalism Overview (WoW Forever) · 2026-10-07",
    steps = {
        Step(1, 70, { 2447, 765, 2449 }, { "ELWYNN", "DUN_MOROGH", "TELDRASSIL", "DUROTAR", "MULGORE", "TIRISFAL" }),
        Step(70, 115, { 785, 2450, 3820 }, { "BARRENS", "DARKSHORE", "LOCH_MODAN", "SILVERPINE" }),
        Step(115, 170, { 2453, 3355, 3356, 3357 }, { "WETLANDS", "HILLSBRAD", "STONETALON" }),
        Step(170, 205, { 3356, 3357, 3818, 3821, 3358 }, { "ARATHI", "STRANGLETHORN" }),
        Step(205, 230, { 8831, 4625 }, { "TANARIS", "SEARING_GORGE" }),
        Step(230, 270, { 8838, 8831, 13464, 8845 }, { "HINTERLANDS" }),
        Step(270, 300, { 8838, 8846, 13464, 13463, 13465, 13466, 13467 }, { "FELWOOD", "UNGORO" }),
    },
}
