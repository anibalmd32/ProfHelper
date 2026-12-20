local _, ns = ...

ns.SkillLines = {
    FIRST_AID = 129,
    ALCHEMY = 171,
    HERBALISM = 182,
    BLACKSMITHING = 164,
    COOKING = 185,
    MINING = 186,
    FISHING = 356,
    SKINNING = 393,
}

ns.TrainingRanks = {
    { key = "APPRENTICE", cap = 75, learnAt = 1 },
    { key = "JOURNEYMAN", cap = 150, learnAt = 50 },
    { key = "EXPERT", cap = 225, learnAt = 125 },
    { key = "ARTISAN", cap = 300, learnAt = 200 },
}

ns.SecondaryTrainingRanks = {
    { key = "APPRENTICE", cap = 75, learnAt = 1 },
    { key = "JOURNEYMAN", cap = 150, learnAt = 50 },
    { key = "EXPERT", cap = 225, learnAt = 125 },
    { key = "ARTISAN", cap = 300, learnAt = 225 },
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
    [171] = {
        kind = "craft",
        icon = "Interface\\Icons\\Trade_Alchemy",
        fallbackName = "Alquimia",
    },
    [182] = {
        kind = "gather",
        icon = "Interface\\Icons\\Trade_Herbalism",
        fallbackName = "Herboristería",
    },
    [185] = {
        kind = "craft",
        icon = "Interface\\Icons\\INV_Misc_Food_15",
        fallbackName = "Cocina",
        ranks = ns.SecondaryTrainingRanks,
    },
    [129] = {
        kind = "craft",
        icon = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
        fallbackName = "Primeros auxilios",
        ranks = ns.SecondaryTrainingRanks,
    },
    [356] = {
        kind = "gather",
        icon = "Interface\\Icons\\Trade_Fishing",
        fallbackName = "Pesca",
        ranks = ns.SecondaryTrainingRanks,
    },
}

ns.ProfessionOrder = { 164, 186, 171, 182, 185, 129, 356 }
