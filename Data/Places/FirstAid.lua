local _, ns = ...

ns.Places = ns.Places or {}

local function Trainer(name, faction, zone, x, y)
    return { kind = "trainer", name = name, rank = "BASIC", faction = faction, zone = zone, x = x, y = y }
end

ns.Places[129] = {
    Trainer("Shaina Fuller", "Alliance", "STORMWIND", 52.9, 44.9),
    Trainer("Nissa Firestone", "Alliance", "IRONFORGE", 54.8, 58.6),
    Trainer("Dannelor", "Alliance", "DARNASSUS", 51.5, 13.7),
    Trainer("Michelle Belle", "Alliance", "ELWYNN", 43.4, 65.7),
    Trainer("Thamner Pol", "Alliance", "DUN_MOROGH", 47.2, 52.6),
    Trainer("Byancie", "Alliance", "TELDRASSIL", 55.4, 56.9),
    Trainer("Fremal Doohickey", "Alliance", "WETLANDS", 10.8, 61.1),
    Trainer("Angelique Butler", "Alliance", "ALTERAC", 17.1, 61.0),

    Trainer("Arnok", "Horde", "ORGRIMMAR", 34.0, 84.3),
    Trainer("Pand Stonebinder", "Horde", "THUNDER_BLUFF", 29.2, 21.7),
    Trainer("Mary Edras", "Horde", "UNDERCITY", 73.5, 55.5),
    Trainer("Rawrk", "Horde", "DUROTAR", 54.0, 42.0),
    Trainer("Vira Younghoof", "Horde", "MULGORE", 46.2, 64.8),
    Trainer("Nurse Neela", "Horde", "TIRISFAL", 61.8, 52.8),

    Trainer("Melasa Fairmend", "Both", "ZEPHRAS_ISLE", 63.1, 72.6),
    Trainer("Naleeia Tattermend", "Both", "ZEPHRAS_ISLE", 43.1, 46.3),

    { kind = "book", name = "Deneb Walker", rank = "EXPERT", faction = "Alliance", zone = "ARATHI", x = 27.1, y = 58.8 },
    { kind = "book", name = "Balai Lok'Wein", rank = "EXPERT", faction = "Horde", zone = "DUSTWALLOW", x = 36.4, y = 30.4 },
    { kind = "quest", name = "Doctor Gustaf VanHowzen", rank = "ARTISAN", faction = "Alliance", zone = "DUSTWALLOW", x = 67.6, y = 48.8 },
    { kind = "quest", name = "Doctor Gregory Victor", rank = "ARTISAN", faction = "Horde", zone = "ARATHI", x = 73.4, y = 36.9 },
}
