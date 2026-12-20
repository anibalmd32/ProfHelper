local _, ns = ...

local ALCHEMY = 171
local FISHING = 356

local function Noted(englishName, noteKey)
    return { en = englishName, noteKey = noteKey }
end

local function Crafted(englishName)
    return { en = englishName }
end

ns.DefineItems({
    [5635] = Noted("Sharp Claw", "SOURCE_SHARP_CLAW"),
    [5637] = Noted("Large Fang", "SOURCE_LARGE_FANG"),
    [6359] = Noted("Firefin Snapper", "SOURCE_FIREFIN"),
    [13423] = Noted("Stonescale Oil", "SOURCE_STONESCALE_OIL"),
    [6522] = { en = "Deviate Fish", gather = { skill = FISHING, minSkill = 1, zones = { "BARRENS" } } },
    [6371] = { en = "Fire Oil", craft = { skill = ALCHEMY, reagents = { { 6359, 2 }, { 3371, 1 } } } },

    [247755] = Crafted("Elixir of Minor Force"),
    [5997] = Crafted("Elixir of Minor Defense"),
    [5631] = Crafted("Rage Potion"),
    [6662] = Crafted("Elixir of Giant Growth"),
    [6373] = Crafted("Elixir of Firepower"),
    [5633] = Crafted("Great Rage Potion"),
    [6052] = Crafted("Nature Protection Potion"),
    [4623] = Crafted("Lesser Stoneshield Potion"),
    [9179] = Crafted("Elixir of Greater Intellect"),
    [13445] = Crafted("Elixir of Greater Defense"),
})
