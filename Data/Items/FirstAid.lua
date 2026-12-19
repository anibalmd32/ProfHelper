local _, ns = ...

local function Cloth(englishName, mobLevels)
    return { en = englishName, drop = { mobLevels = mobLevels } }
end

local function Crafted(englishName)
    return { en = englishName }
end

ns.DefineItems({
    [2589] = Cloth("Linen Cloth", "5-15"),
    [2592] = Cloth("Wool Cloth", "15-25"),
    [4306] = Cloth("Silk Cloth", "25-35"),
    [4338] = Cloth("Mageweave Cloth", "35-45"),
    [14047] = Cloth("Runecloth", "45-60"),

    [1251] = Crafted("Linen Bandage"),
    [2581] = Crafted("Heavy Linen Bandage"),
    [3530] = Crafted("Wool Bandage"),
    [3531] = Crafted("Heavy Wool Bandage"),
    [6450] = Crafted("Silk Bandage"),
    [6451] = Crafted("Heavy Silk Bandage"),
    [8544] = Crafted("Mageweave Bandage"),
    [8545] = Crafted("Heavy Mageweave Bandage"),
    [14529] = Crafted("Runecloth Bandage"),
    [14530] = Crafted("Heavy Runecloth Bandage"),
})
