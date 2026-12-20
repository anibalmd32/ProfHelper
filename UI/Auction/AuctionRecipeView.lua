local _, ns = ...

ns.UI.AuctionRecipeView = {}

local UI = ns.UI
local L = ns.L
local EXPERT_CAP = 225

local function NeedsRecipe(entry)
    local step = entry.step
    return entry.status ~= "done" and entry.known ~= true and step.itemID ~= nil and step.recipeSource ~= nil
end

local function SourceText(step)
    local source = step.recipeSource
    return source.noteKey and L[source.noteKey] or L.RECIPE_TAG_AUCTION
end

local function PriceText(itemID)
    local unitPrice = itemID and ns.PriceBook.UnitPrice(itemID)
    return unitPrice and (" · " .. UI.Money(unitPrice)) or "", unitPrice or 0
end

local function RecipeItem(entry)
    local step = entry.step
    local recipeItemID = ns.RecipeItemFor(step.itemID)
    local priceText, cost = PriceText(recipeItemID)
    return {
        kind = "material",
        itemID = recipeItemID or step.itemID,
        title = recipeItemID and ns.ItemInfo.Name(recipeItemID) or string.format(L.RECIPE_FOR, ns.ItemInfo.Name(step.itemID)),
        detail = string.format(L.RECIPE_USED_AT, step.from, step.to) .. " · " .. SourceText(step) .. priceText,
        searchable = true,
        searchText = not recipeItemID and ns.ItemInfo.Name(step.itemID) or nil,
        scanItemID = recipeItemID,
        cost = cost,
    }
end

local function RankBookItem(model)
    local bookID = ns.RankBookFor(model.skillLine)
    if not bookID or model.maxSkill == 0 or model.maxSkill >= EXPERT_CAP then
        return nil
    end
    local priceText, cost = PriceText(bookID)
    return {
        kind = "material",
        itemID = bookID,
        title = ns.ItemInfo.Name(bookID),
        detail = L.RANK_BOOK_DETAIL .. priceText,
        searchable = true,
        scanItemID = bookID,
        cost = cost,
    }
end

function ns.UI.AuctionRecipeView.Items(model)
    local items, seen = {}, {}
    local book = RankBookItem(model)
    if book then
        table.insert(items, book)
    end
    for _, entry in ipairs(model.entries) do
        if NeedsRecipe(entry) and not seen[entry.step.itemID] then
            seen[entry.step.itemID] = true
            table.insert(items, RecipeItem(entry))
        end
    end
    return items
end
