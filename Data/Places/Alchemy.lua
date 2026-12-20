local _, ns = ...

ns.Places = ns.Places or {}

local function Trainer(name, rank, faction, zone, x, y)
    return { kind = "trainer", name = name, rank = rank, faction = faction, zone = zone, x = x, y = y }
end

ns.Places[171] = {
    Trainer("Tel'Athir", "APPRENTICE", "Alliance", "STORMWIND", 55.5, 85.4),
    Trainer("Vosur Brakthel", "APPRENTICE", "Alliance", "IRONFORGE", 67.0, 54.2),
    Trainer("Milla Fairancora", "APPRENTICE", "Alliance", "DARNASSUS", 55.4, 22.9),
    Trainer("Alchemist Mallory", "APPRENTICE", "Alliance", "ELWYNN", 39.8, 48.4),
    Trainer("Cyndra Kindwhisper", "APPRENTICE", "Alliance", "TELDRASSIL", 57.6, 60.7),
    Trainer("Ghak Healtouch", "APPRENTICE", "Alliance", "LOCH_MODAN", 37.0, 49.3),
    Trainer("Iaadaria Bitterwind", "APPRENTICE", "Alliance", "ZEPHRAS_ISLE", 66.3, 79.5),
    Trainer("Lilyssia Nightbreeze", "JOURNEYMAN", "Alliance", "STORMWIND", 55.5, 85.4),
    Trainer("Tally Berryfizz", "JOURNEYMAN", "Alliance", "IRONFORGE", 67.2, 54.2),
    Trainer("Kylanna", "JOURNEYMAN", "Alliance", "ASHENVALE", 50.8, 67.1),
    Trainer("Alchemist Narett", "JOURNEYMAN", "Alliance", "DUSTWALLOW", 64.0, 47.6),
    Trainer("Ainethil", "EXPERT", "Alliance", "DARNASSUS", 55.5, 23.1),
    Trainer("Sylvanna Forestmoon", "EXPERT", "Alliance", "DARNASSUS", 56.1, 24.3),
    Trainer("Linzy Blackbolt", "EXPERT", "Alliance", "ALTERAC", 18.7, 62.4),
    Trainer("Patricia Egan", "EXPERT", "Alliance", "ALTERAC", 18.7, 62.4),
    Trainer("Kylanna Windwhisper", "ARTISAN", "Alliance", "FERALAS", 32.6, 43.7),

    Trainer("Whuut", "APPRENTICE", "Horde", "ORGRIMMAR", 55.5, 33.4),
    Trainer("Kray", "APPRENTICE", "Horde", "THUNDER_BLUFF", 47.1, 34.6),
    Trainer("Doctor Martin Felben", "APPRENTICE", "Horde", "UNDERCITY", 46.5, 74.6),
    Trainer("Carolai Anise", "APPRENTICE", "Horde", "TIRISFAL", 59.5, 52.3),
    Trainer("Miao'zan", "APPRENTICE", "Horde", "DUROTAR", 55.5, 74.0),
    Trainer("Yelmak", "JOURNEYMAN", "Horde", "ORGRIMMAR", 56.4, 33.8),
    Trainer("Bena Winterhoof", "JOURNEYMAN", "Horde", "THUNDER_BLUFF", 46.6, 33.2),
    Trainer("Doctor Marsh", "JOURNEYMAN", "Horde", "UNDERCITY", 51.6, 75.4),
    Trainer("Serge Hinott", "JOURNEYMAN", "Horde", "HILLSBRAD", 61.5, 19.2),
    Trainer("Doctor Herbert Halsey", "EXPERT", "Horde", "UNDERCITY", 48.3, 72.3),
    Trainer("Rogvar", "ARTISAN", "Horde", "SWAMP_OF_SORROWS", 48.3, 55.5),

    Trainer("Nyassa Swiftdraught", "APPRENTICE", "Both", "ZEPHRAS_ISLE", 43.7, 43.4),
    Trainer("Valiena Swiftgale", "APPRENTICE", "Both", "ZEPHRAS_ISLE", 59.3, 76.2),
    Trainer("Jaxin Chong", "JOURNEYMAN", "Both", "STRANGLETHORN", 28.0, 78.0),
    Trainer("Master Mycologist Shurome", "ARTISAN", "Both", "FELWOOD", 51.5, 81.9),
}
