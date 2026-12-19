local _, ns = ...

ns.RecipeBook = {}

local function BasicReagents(schematic)
    local reagents = {}
    for _, slot in ipairs(schematic.reagentSlotSchematics or {}) do
        local first = slot.reagents and slot.reagents[1]
        if slot.reagentType == Enum.CraftingReagentType.Basic and first and first.itemID then
            table.insert(reagents, { first.itemID, slot.quantityRequired })
        end
    end
    return reagents
end

local function RecordRecipe(recipeID, recipes, known)
    local schematic = C_TradeSkillUI.GetRecipeSchematic(recipeID, false)
    local outputItemID = schematic and schematic.outputItemID
    if not (outputItemID and ns.Items[outputItemID]) then
        return
    end
    recipes[outputItemID] = { recipeID = recipeID, reagents = BasicReagents(schematic) }
    local info = C_TradeSkillUI.GetRecipeInfo(recipeID)
    known[recipeID] = info and info.learned or false
end

local function ScanOpenProfession()
    if not C_TradeSkillUI.IsTradeSkillReady() then
        return
    end
    local recipes = ns.Database.Get().recipes
    local known = ns.Database.Character(ns.Player.Key()).known
    for _, recipeID in ipairs(C_TradeSkillUI.GetAllRecipeIDs()) do
        RecordRecipe(recipeID, recipes, known)
    end
    ns.Send("RECIPES_CHANGED")
end

function ns.RecipeBook.ForItem(itemID)
    return ns.Database.Get().recipes[itemID]
end

function ns.RecipeBook.IsKnown(itemID)
    local recipe = ns.RecipeBook.ForItem(itemID)
    if not recipe then
        return nil
    end
    return ns.Database.Character(ns.Player.Key()).known[recipe.recipeID] == true
end

ns.On("TRADE_SKILL_LIST_UPDATE", ScanOpenProfession)
ns.On("TRADE_SKILL_SHOW", function()
    C_Timer.After(0.5, ScanOpenProfession)
end)
