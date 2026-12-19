local _, ns = ...

local BLACKSMITHING = 164
local SKINNING = 393

local function Leather(englishName, mobLevels)
    return { en = englishName, gather = { skill = SKINNING, mobLevels = mobLevels } }
end

local function VendorGood(englishName, estimatedPrice)
    return { en = englishName, vendor = { estimatedPrice = estimatedPrice } }
end

local function Intermediate(englishName, reagents)
    return { en = englishName, craft = { skill = BLACKSMITHING, reagents = reagents } }
end

local function Crafted(englishName)
    return { en = englishName }
end

ns.DefineItems({
    [2319] = Leather("Medium Leather", "15-25"),
    [4234] = Leather("Heavy Leather", "25-35"),
    [4304] = Leather("Thick Leather", "35-45"),
    [8170] = Leather("Rugged Leather", "45-60"),

    [2880] = VendorGood("Weak Flux", 100),
    [2605] = VendorGood("Green Dye", 100),
    [5956] = VendorGood("Blacksmith Hammer", 1600),

    [7971] = { en = "Black Pearl", noteKey = "SOURCE_CLAMS" },
    [11186] = { en = "Red Power Crystal", noteKey = "SOURCE_UNGORO_CRYSTALS" },

    [3470] = Intermediate("Rough Grinding Stone", { { 2835, 2 } }),
    [3486] = Intermediate("Heavy Grinding Stone", { { 2838, 3 } }),
    [7966] = Intermediate("Solid Grinding Stone", { { 7912, 4 } }),
    [12644] = Intermediate("Dense Grinding Stone", { { 12365, 4 } }),

    [2862] = Crafted("Rough Sharpening Stone"),
    [2865] = Crafted("Rough Bronze Leggings"),
    [2850] = Crafted("Bronze Shortsword"),
    [3840] = Crafted("Green Iron Shoulders"),
    [3835] = Crafted("Green Iron Bracers"),
    [7941] = Crafted("Heavy Mithril Axe"),
    [7945] = Crafted("Big Black Mace"),
    [7944] = Crafted("Dazzling Mithril Rapier"),
    [7947] = Crafted("Ebon Shiv"),
    [12773] = Crafted("Ornate Thorium Handaxe"),
    [12414] = Crafted("Thorium Leggings"),
})
