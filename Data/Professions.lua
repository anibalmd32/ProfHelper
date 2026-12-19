local _, ns = ...

ns.SkillLines = {
    BLACKSMITHING = 164,
    MINING = 186,
    SKINNING = 393,
}

ns.TrainingRanks = {
    { key = "APPRENTICE", cap = 75, learnAt = 1 },
    { key = "JOURNEYMAN", cap = 150, learnAt = 50 },
    { key = "EXPERT", cap = 225, learnAt = 125 },
    { key = "ARTISAN", cap = 300, learnAt = 200 },
}

ns.Professions = {
    [164] = {
        kind = "craft",
        icon = "Interface\\Icons\\Trade_BlackSmithing",
        fallbackName = "Herrería",
    },
    [186] = {
        kind = "gather",
        icon = "Interface\\Icons\\Trade_Mining",
        fallbackName = "Minería",
    },
}

ns.ProfessionOrder = { 164, 186 }
