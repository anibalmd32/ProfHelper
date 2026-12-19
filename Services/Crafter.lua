local _, ns = ...

ns.Crafter = {}

local function OpenProfessionID()
    if not C_TradeSkillUI.IsTradeSkillReady() then
        return nil
    end
    local info = C_TradeSkillUI.GetBaseProfessionInfo()
    return info and info.professionID
end

function ns.Crafter.IsProfessionOpen(skillLine)
    return OpenProfessionID() == skillLine
end

function ns.Crafter.ShowRecipe(skillLine, itemID)
    local recipe = ns.RecipeBook.ForItem(itemID)
    if recipe and C_TradeSkillUI.OpenRecipe then
        C_TradeSkillUI.OpenRecipe(recipe.recipeID)
        return
    end
    C_TradeSkillUI.OpenTradeSkill(skillLine)
end

function ns.Crafter.CraftableCount(itemID)
    local recipe = ns.RecipeBook.ForItem(itemID)
    local info = recipe and C_TradeSkillUI.GetRecipeInfo(recipe.recipeID)
    return info and info.numAvailable or 0
end

function ns.Crafter.UnmetRequirement(itemID)
    local recipe = ns.RecipeBook.ForItem(itemID)
    if not (recipe and C_TradeSkillUI.GetRecipeRequirements) then
        return nil
    end
    for _, requirement in ipairs(C_TradeSkillUI.GetRecipeRequirements(recipe.recipeID) or {}) do
        if not requirement.met then
            return requirement.name
        end
    end
    return nil
end

function ns.Crafter.Craft(skillLine, itemID, quantity)
    if not ns.Crafter.IsProfessionOpen(skillLine) then
        ns.Crafter.ShowRecipe(skillLine, itemID)
        return
    end
    local recipe = ns.RecipeBook.ForItem(itemID)
    if not recipe then
        ns.Print(ns.L.RECIPE_NOT_FOUND)
        return
    end
    ns.Crafter.ShowRecipe(skillLine, itemID)
    local requirement = ns.Crafter.UnmetRequirement(itemID)
    if requirement then
        ns.Print(string.format(ns.L.REQUIREMENT_MISSING, requirement))
        return
    end
    local count = math.min(quantity, ns.Crafter.CraftableCount(itemID))
    if count < 1 then
        ns.Print(ns.L.NOT_ENOUGH_REAGENTS)
        return
    end
    C_TradeSkillUI.CraftRecipe(recipe.recipeID, count)
end
