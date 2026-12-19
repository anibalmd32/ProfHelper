local _, ns = ...

ns.Places = ns.Places or {}

local function Trainer(name, rank, faction, zone, x, y)
    return { kind = "trainer", name = name, rank = rank, faction = faction, zone = zone, x = x, y = y }
end

local function Forge(nearNpc, faction, zone, x, y)
    return { kind = "forge", name = nearNpc, faction = faction, zone = zone, x = x, y = y }
end

ns.Places[164] = {
    Trainer("Dane Lindgren", "APPRENTICE", "Alliance", "STORMWIND", 63.8, 37.2),
    Trainer("Groum Stonebeard", "APPRENTICE", "Alliance", "IRONFORGE", 52.2, 41.4),
    Trainer("Smith Argus", "APPRENTICE", "Alliance", "ELWYNN", 41.7, 65.6),
    Trainer("Tognus Flintfire", "APPRENTICE", "Alliance", "DUN_MOROGH", 45.2, 52.1),
    Trainer("Delfrum Flintbeard", "APPRENTICE", "Alliance", "DARKSHORE", 38.2, 41.0),
    Trainer("Alphonse Dumas", "APPRENTICE", "Alliance", "RIVERGLADES", 64.4, 82.0),
    Trainer("Therum Deepforge", "JOURNEYMAN", "Alliance", "STORMWIND", 63.4, 37.0),
    Trainer("Rotgath Stonebeard", "JOURNEYMAN", "Alliance", "IRONFORGE", 51.2, 43.2),
    Trainer("Clarise Gnarltree", "JOURNEYMAN", "Alliance", "DUSKWOOD", 74.0, 48.1),
    Trainer("Bengus Deepforge", "EXPERT", "Alliance", "IRONFORGE", 51.6, 42.4),
    Trainer("Alard Schmied", "EXPERT", "Alliance", "ALTERAC", 19.7, 63.2),

    Trainer("Ug'thok", "APPRENTICE", "Horde", "ORGRIMMAR", 80.6, 23.8),
    Trainer("Thrag Stonehoof", "APPRENTICE", "Horde", "THUNDER_BLUFF", 39.9, 56.5),
    Trainer("Basil Frye", "APPRENTICE", "Horde", "UNDERCITY", 61.0, 28.4),
    Trainer("Dwukk", "APPRENTICE", "Horde", "DUROTAR", 52.1, 40.6),
    Trainer("Guillaume Sorouy", "APPRENTICE", "Horde", "SILVERPINE", 43.2, 41.0),
    Trainer("Gur'dok", "APPRENTICE", "Horde", "RIVERGLADES", 60.2, 46.1),
    Trainer("Snarl", "JOURNEYMAN", "Horde", "ORGRIMMAR", 79.8, 23.4),
    Trainer("Karn Stonehoof", "JOURNEYMAN", "Horde", "THUNDER_BLUFF", 39.7, 55.5),
    Trainer("James Van Brunt", "JOURNEYMAN", "Horde", "UNDERCITY", 61.6, 30.2),
    Trainer("Traugh", "JOURNEYMAN", "Horde", "BARRENS", 51.2, 28.8),
    Trainer("Angus Hammerhand", "JOURNEYMAN", "Horde", "TIRISFAL", 21.2, 45.8),
    Trainer("Saru Steelfury", "EXPERT", "Horde", "ORGRIMMAR", 82.4, 23.5),

    Trainer("Aedi Thriceforged", "APPRENTICE", "Both", "ZEPHRAS_ISLE", 44.8, 44.3),
    Trainer("Daeann Steelwind", "JOURNEYMAN", "Both", "ZEPHRAS_ISLE", 65.4, 80.0),
    Trainer("Brikk Keencraft", "ARTISAN", "Both", "STRANGLETHORN", 29.0, 75.5),

    Forge("Therum Deepforge", "Alliance", "STORMWIND", 63.4, 37.0),
    Forge("Bengus Deepforge", "Alliance", "IRONFORGE", 51.6, 42.4),
    Forge("Smith Argus", "Alliance", "ELWYNN", 41.7, 65.6),
    Forge("Tognus Flintfire", "Alliance", "DUN_MOROGH", 45.2, 52.1),
    Forge("Clarise Gnarltree", "Alliance", "DUSKWOOD", 74.0, 48.1),
    Forge("Saru Steelfury", "Horde", "ORGRIMMAR", 82.4, 23.5),
    Forge("Karn Stonehoof", "Horde", "THUNDER_BLUFF", 39.7, 55.5),
    Forge("James Van Brunt", "Horde", "UNDERCITY", 61.6, 30.2),
    Forge("Dwukk", "Horde", "DUROTAR", 52.1, 40.6),
    Forge("Brikk Keencraft", "Both", "STRANGLETHORN", 29.0, 75.5),
}
