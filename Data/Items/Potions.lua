local _, ns = ...

local function VendorGood(englishName)
    return { en = englishName, vendor = {} }
end

local function Crafted(englishName)
    return { en = englishName }
end

ns.DefineItems({
    [3371] = VendorGood("Empty Vial"),
    [3372] = VendorGood("Leaded Vial"),
    [8925] = VendorGood("Crystal Vial"),
    [2678] = VendorGood("Mild Spices"),
    [3713] = VendorGood("Soothing Spices"),

    [118] = Crafted("Minor Healing Potion"),
    [858] = Crafted("Lesser Healing Potion"),
    [929] = Crafted("Healing Potion"),
    [1710] = Crafted("Greater Healing Potion"),
    [3928] = Crafted("Superior Healing Potion"),
    [13446] = Crafted("Major Healing Potion"),
})
