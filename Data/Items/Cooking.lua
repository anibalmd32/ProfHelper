local _, ns = ...

local function VendorGood(englishName)
    return { en = englishName, vendor = {} }
end

local function Noted(englishName, noteKey)
    return { en = englishName, noteKey = noteKey }
end

local function Crafted(englishName)
    return { en = englishName }
end

ns.DefineItems({
    [2692] = VendorGood("Hot Spices"),
    [8932] = VendorGood("Alterac Swiss"),
    [5504] = Noted("Tangy Clam Meat", "SOURCE_TANGY_CLAM"),
    [12207] = Noted("Giant Egg", "SOURCE_GIANT_EGG"),
    [7974] = Noted("Zesty Clam Meat", "SOURCE_ZESTY_CLAM"),

    [787] = Crafted("Slitherskin Mackerel"),
    [4592] = Crafted("Longjaw Mud Snapper"),
    [4593] = Crafted("Bristle Whisker Catfish"),
    [5527] = Crafted("Goblin Deviled Clams"),
    [8364] = Crafted("Mithril Head Trout"),
    [13930] = Crafted("Filet of Redgill"),
})
