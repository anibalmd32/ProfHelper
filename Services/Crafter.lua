local _, ns = ...

ns.Crafter = {}

function ns.Crafter.ShowRecipe(skillLine, itemID)
    local recipe = itemID and ns.RecipeBook.ForItem(itemID)
    if recipe and C_TradeSkillUI.OpenRecipe then
        C_TradeSkillUI.OpenRecipe(recipe.recipeID)
        return
    end
    C_TradeSkillUI.OpenTradeSkill(skillLine)
end
