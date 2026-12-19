local _, ns = ...

ns.Places = ns.Places or {}

local function Trainer(name, faction, zone, x, y)
    return { kind = "trainer", name = name, rank = "BASIC", faction = faction, zone = zone, x = x, y = y }
end

ns.Places[356] = {
    Trainer("Arnold Leland", "Alliance", "STORMWIND", 55.1, 69.6),
    Trainer("Grimnur Stonebrand", "Alliance", "IRONFORGE", 48.5, 6.2),
    Trainer("Astaia", "Alliance", "DARNASSUS", 47.5, 56.5),
    Trainer("Lee Brown", "Alliance", "ELWYNN", 47.6, 62.3),
    Trainer("Paxton Ganter", "Alliance", "DUN_MOROGH", 35.6, 40.4),
    Trainer("Androl Oakhand", "Alliance", "TELDRASSIL", 55.8, 93.5),
    Trainer("Warg Deepwater", "Alliance", "LOCH_MODAN", 40.5, 39.4),
    Trainer("Matthew Hooper", "Alliance", "REDRIDGE", 21.5, 51.0),
    Trainer("Harold Riggs", "Alliance", "WETLANDS", 8.2, 58.3),
    Trainer("Donald Rabonne", "Alliance", "HILLSBRAD", 50.3, 64.3),
    Trainer("Hunter Moore", "Alliance", "HILLSBRAD", 54.0, 80.6),
    Trainer("Brannock", "Alliance", "FERALAS", 32.2, 41.4),

    Trainer("Lumak", "Horde", "ORGRIMMAR", 69.7, 29.3),
    Trainer("Kah Mistrunner", "Horde", "THUNDER_BLUFF", 56.4, 47.6),
    Trainer("Armand Cromwell", "Horde", "UNDERCITY", 81.0, 29.5),
    Trainer("Lau'Tiki", "Horde", "DUROTAR", 53.2, 81.5),
    Trainer("Uthan Stillwater", "Horde", "MULGORE", 44.2, 63.9),
    Trainer("Clyde Kellen", "Horde", "TIRISFAL", 67.1, 51.0),
    Trainer("Kil'Hiwana", "Horde", "ASHENVALE", 10.7, 33.5),
    Trainer("Lui'Mala", "Horde", "DESOLACE", 22.7, 72.7),
    Trainer("Katoom the Angler", "Horde", "HINTERLANDS", 80.5, 81.5),

    Trainer("Myizz Luckycatch", "Both", "STRANGLETHORN", 27.5, 77.2),
    Trainer("Krix", "Both", "RIVERGLADES", 79.3, 54.7),
    Trainer("Baelann Swiftcurrent", "Both", "ZEPHRAS_ISLE", 63.2, 75.7),
    Trainer("Fenn Fairweather", "Both", "ZEPHRAS_ISLE", 45.0, 48.4),

    { kind = "book", name = "Old Man Heming", rank = "EXPERT", faction = "Both", zone = "STRANGLETHORN", x = 27.4, y = 77.0 },
    { kind = "quest", name = "Nat Pagle", rank = "ARTISAN", faction = "Both", zone = "DUSTWALLOW", x = 58.6, y = 60.0 },
}
