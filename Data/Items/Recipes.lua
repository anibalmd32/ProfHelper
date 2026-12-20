local _, ns = ...

local function Recipe(englishName, craftedItemID)
    return { en = englishName, recipeFor = craftedItemID }
end

local function RankBook(englishName, skillLine)
    return { en = englishName, rankBookFor = skillLine }
end

ns.DefineItems({
    [3870] = Recipe("Plans: Green Iron Shoulders", 3840),
    [7993] = Recipe("Plans: Dazzling Mithril Rapier", 7944),
    [12819] = Recipe("Plans: Ornate Thorium Handaxe", 12773),

    [6326] = Recipe("Recipe: Slitherskin Mackerel", 787),
    [6328] = Recipe("Recipe: Longjaw Mud Snapper", 4592),
    [6330] = Recipe("Recipe: Bristle Whisker Catfish", 4593),
    [17062] = Recipe("Recipe: Mithril Head Trout", 8364),
    [13941] = Recipe("Recipe: Filet of Redgill", 13930),

    [16112] = Recipe("Manual: Heavy Silk Bandage", 6451),
    [16113] = Recipe("Manual: Mageweave Bandage", 8544),
    [255723] = Recipe("Manual: Greater Healing Potion", 1710),
    [255725] = Recipe("Manual: Superior Healing Potion", 3928),
    [255729] = Recipe("Manual: Major Healing Potion", 13446),

    [5640] = Recipe("Recipe: Rage Potion", 5631),
    [5643] = Recipe("Recipe: Great Rage Potion", 5633),
    [6057] = Recipe("Recipe: Nature Protection Potion", 6052),
    [6663] = Recipe("Recipe: Elixir of Giant Growth", 6662),
    [4624] = Recipe("Recipe: Lesser Stoneshield Potion", 4623),

    [16072] = RankBook("Expert Cookbook", 185),
    [16084] = RankBook("Expert First Aid - Under Wraps", 129),
    [16083] = RankBook("Expert Fishing - The Bass and You", 356),
})

function ns.RecipeItemFor(craftedItemID)
    for itemID, definition in pairs(ns.Items) do
        if definition.recipeFor == craftedItemID then
            return itemID
        end
    end
    return nil
end

function ns.RankBookFor(skillLine)
    for itemID, definition in pairs(ns.Items) do
        if definition.rankBookFor == skillLine then
            return itemID
        end
    end
    return nil
end
