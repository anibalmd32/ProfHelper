local _, ns = ...

ns.Places = ns.Places or {}

local function Trainer(name, rank, faction, zone, x, y)
    return { kind = "trainer", name = name, rank = rank, faction = faction, zone = zone, x = x, y = y }
end

ns.Places[186] = {
    Trainer("Kelsey Fargo", "APPRENTICE", "Alliance", "ELWYNN", 47.1, 32.3),
    Trainer("Sally Swiftwrench", "APPRENTICE", "Alliance", "DUN_MOROGH", 28.7, 67.8),
    Trainer("Fanorran Stilloak", "APPRENTICE", "Alliance", "TELDRASSIL", 58.2, 41.3),
    Trainer("Gelman Stonehand", "ALL", "Alliance", "STORMWIND", 59.1, 37.7),
    Trainer("Geofram Bouldertoe", "ALL", "Alliance", "IRONFORGE", 50.3, 28.0),
    Trainer("Yarr Hammerstone", "ALL", "Alliance", "DUN_MOROGH", 50.0, 50.4),
    Trainer("Dank Drizzlecut", "ALL", "Alliance", "DUN_MOROGH", 69.1, 55.5),
    Trainer("Brock Stoneseeker", "ALL", "Alliance", "LOCH_MODAN", 37.2, 46.9),
    Trainer("Kurdram Stonehammer", "ALL", "Alliance", "DARKSHORE", 38.2, 41.0),
    Trainer("Matt Johnson", "ALL", "Alliance", "DUSKWOOD", 74.0, 49.6),

    Trainer("Norzsh", "APPRENTICE", "Horde", "DUROTAR", 40.5, 68.0),
    Trainer("Vartha Rockmane", "APPRENTICE", "Horde", "MULGORE", 44.2, 78.2),
    Trainer("Walter Mason", "APPRENTICE", "Horde", "TIRISFAL", 32.3, 65.7),
    Trainer("Makaru", "ALL", "Horde", "ORGRIMMAR", 73.0, 27.0),
    Trainer("Brek Stonehoof", "ALL", "Horde", "THUNDER_BLUFF", 34.5, 57.5),
    Trainer("Brom Killian", "ALL", "Horde", "UNDERCITY", 55.9, 36.0),
    Trainer("Krunn", "ALL", "Horde", "DUROTAR", 51.8, 40.7),
    Trainer("Johan Focht", "ALL", "Horde", "SILVERPINE", 43.3, 40.6),

    Trainer("Pikkle", "ALL", "Both", "TANARIS", 51.0, 28.0),
    Trainer("Grungle", "ALL", "Both", "RIVERGLADES", 77.7, 51.9),
    Trainer("Halavuul Cragwind", "ALL", "Both", "ZEPHRAS_ISLE", 65.4, 80.4),
    Trainer("Messana Crestwind", "ALL", "Both", "ZEPHRAS_ISLE", 44.7, 44.5),
}
