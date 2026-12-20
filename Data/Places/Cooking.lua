local _, ns = ...

ns.Places = ns.Places or {}

local function Trainer(name, faction, zone, x, y)
    return { kind = "trainer", name = name, rank = "BASIC", faction = faction, zone = zone, x = x, y = y }
end

ns.Places[185] = {
    Trainer("Stephen Ryback", "Alliance", "STORMWIND", 78.3, 53.1),
    Trainer("Daryl Riknussun", "Alliance", "IRONFORGE", 60.4, 38.1),
    Trainer("Alegorn", "Alliance", "DARNASSUS", 48.9, 21.3),
    Trainer("Tomas", "Alliance", "ELWYNN", 44.3, 66.0),
    Trainer("Gremlock Pilsnor", "Alliance", "DUN_MOROGH", 47.6, 52.4),
    Trainer("Cook Ghilm", "Alliance", "DUN_MOROGH", 68.4, 54.5),
    Trainer("Zarrin", "Alliance", "TELDRASSIL", 57.1, 61.2),
    Trainer("Crystal Boughman", "Alliance", "REDRIDGE", 17.7, 43.6),
    Trainer("Katherine Lee", "Alliance", "ALTERAC", 12.5, 65.7),
    Trainer("Hnaz Blunderflame", "Alliance", "MOUNT_HYJAL", 15.6, 50.2),

    Trainer("Zamja", "Horde", "ORGRIMMAR", 57.4, 53.8),
    Trainer("Aska Mistrunner", "Horde", "THUNDER_BLUFF", 51.0, 52.3),
    Trainer("Eunice Burch", "Horde", "UNDERCITY", 62.6, 44.8),
    Trainer("Cook Torka", "Horde", "DUROTAR", 51.1, 42.5),
    Trainer("Pyall Silentstride", "Horde", "MULGORE", 45.1, 61.5),
    Trainer("William Pickman", "Horde", "TIRISFAL", 61.8, 51.5),
    Trainer("Duhng", "Horde", "BARRENS", 55.2, 31.8),
    Trainer("Mudduk", "Horde", "STRANGLETHORN", 31.4, 28.0),
    Trainer("Gorg", "Horde", "RIVERGLADES", 58.8, 44.5),
    Trainer("Ortak Lomgok", "Horde", "MOUNT_HYJAL", 13.2, 52.8),

    Trainer("Nyalah Brightfire", "Both", "ZEPHRAS_ISLE", 60.6, 72.7),
    Trainer("Zerril Softbreeze", "Both", "ZEPHRAS_ISLE", 43.8, 43.9),

    { kind = "book", name = "Shandrina", rank = "EXPERT", faction = "Alliance", zone = "ASHENVALE", x = 49.6, y = 67.0 },
    { kind = "book", name = "Wulan", rank = "EXPERT", faction = "Horde", zone = "DESOLACE", x = 26.2, y = 69.8 },
    { kind = "quest", name = "Dirge Quikcleave", rank = "ARTISAN", faction = "Both", zone = "TANARIS", x = 52.6, y = 28.1 },
}
