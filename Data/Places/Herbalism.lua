local _, ns = ...

ns.Places = ns.Places or {}

local function Trainer(name, rank, faction, zone, x, y)
    return { kind = "trainer", name = name, rank = rank, faction = faction, zone = zone, x = x, y = y }
end

ns.Places[182] = {
    Trainer("Nancy Songflower", "APPRENTICE", "Alliance", "ELWYNN", 52.4, 43.8),
    Trainer("Emrys Flintbeard", "APPRENTICE", "Alliance", "DUN_MOROGH", 28.8, 66.7),
    Trainer("Eleyna Duskbreeze", "APPRENTICE", "Alliance", "TELDRASSIL", 59.8, 41.3),
    Trainer("Shylamiir", "ALL", "Alliance", "STORMWIND", 31.4, 62.9),
    Trainer("Tannysa", "ALL", "Alliance", "STORMWIND", 54.5, 83.9),
    Trainer("Reyna Stonebranch", "ALL", "Alliance", "IRONFORGE", 55.6, 58.0),
    Trainer("Firodren Mooncaller", "ALL", "Alliance", "DARNASSUS", 47.9, 68.6),
    Trainer("Herbalist Pomeroy", "ALL", "Alliance", "ELWYNN", 39.9, 48.3),
    Trainer("Malorne Bladeleaf", "ALL", "Alliance", "TELDRASSIL", 57.7, 60.6),
    Trainer("Kali Healtouch", "ALL", "Alliance", "LOCH_MODAN", 36.6, 48.4),
    Trainer("Alma Jainrose", "ALL", "Alliance", "REDRIDGE", 16.8, 46.8),
    Trainer("Telurinon Moonshadow", "ALL", "Alliance", "WETLANDS", 8.0, 55.9),
    Trainer("Cylania Rootstalker", "ALL", "Alliance", "ASHENVALE", 50.6, 67.0),
    Trainer("Brant Jasperbloom", "ALL", "Alliance", "DUSTWALLOW", 64.1, 47.5),
    Trainer("Edward Egan", "ALL", "Alliance", "ALTERAC", 18.4, 63.4),

    Trainer("Zor'la", "APPRENTICE", "Horde", "DUROTAR", 42.7, 67.4),
    Trainer("Garan Sunstrider", "APPRENTICE", "Horde", "MULGORE", 44.2, 77.8),
    Trainer("Florence Nightshade", "APPRENTICE", "Horde", "TIRISFAL", 32.4, 65.2),
    Trainer("Jandi", "ALL", "Horde", "ORGRIMMAR", 55.6, 40.0),
    Trainer("Komin Winterhoof", "ALL", "Horde", "THUNDER_BLUFF", 49.7, 39.6),
    Trainer("Martha Alliestar", "ALL", "Horde", "UNDERCITY", 54.8, 50.1),
    Trainer("Mishiki", "ALL", "Horde", "DUROTAR", 55.4, 75.1),
    Trainer("Faruza", "ALL", "Horde", "TIRISFAL", 59.9, 52.1),
    Trainer("Aranae Venomblood", "ALL", "Horde", "HILLSBRAD", 61.8, 19.7),
    Trainer("Angrun", "ALL", "Horde", "STRANGLETHORN", 32.2, 27.6),
    Trainer("Ruw", "ALL", "Horde", "FERALAS", 76.0, 43.4),

    Trainer("Flora Silverwind", "ALL", "Both", "STRANGLETHORN", 27.6, 77.8),
    Trainer("Malvor", "ALL", "Both", "MOONGLADE", 45.6, 46.8),
    Trainer("Halassa Fernbreeze", "ALL", "Both", "ZEPHRAS_ISLE", 43.1, 43.5),
    Trainer("Syriel Nightrain", "ALL", "Both", "ZEPHRAS_ISLE", 57.9, 75.5),
}
