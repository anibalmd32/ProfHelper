local _, ns = ...

ns.CostCalculator = {}

function ns.CostCalculator.ItemCost(itemID, quantity, catalog, costOf)
    if quantity <= 0 then
        return 0, true
    end
    local definition = catalog[itemID]
    if not (definition and definition.craft) then
        return costOf(itemID, quantity)
    end
    local total, known = 0, true
    for _, reagent in ipairs(definition.craft.reagents) do
        local cost, reagentKnown = costOf(reagent[1], reagent[2] * quantity)
        total = total + (cost or 0)
        known = known and reagentKnown
    end
    return total, known
end

function ns.CostCalculator.StepCost(entry, catalog, costOf)
    local crafts = entry.remainingCrafts or 0
    local total, known = 0, true
    for _, reagent in ipairs(entry.step.reagents or {}) do
        local cost, reagentKnown = ns.CostCalculator.ItemCost(reagent[1], reagent[2] * crafts, catalog, costOf)
        total = total + cost
        known = known and reagentKnown
    end
    return total, known
end

local function AddLine(totals, line, costOf, isFarmable)
    local buyAllCost = costOf(line.itemID, line.need)
    local missingCost, known = costOf(line.itemID, line.missing)
    totals.buyAll = totals.buyAll + (buyAllCost or 0)
    totals.missing = totals.missing + (missingCost or 0)
    if not isFarmable(line.itemID) then
        totals.missingIfFarming = totals.missingIfFarming + (missingCost or 0)
    end
    if line.missing > 0 and not known then
        totals.unknownPrices = totals.unknownPrices + 1
    end
end

function ns.CostCalculator.PlanTotals(lines, costOf, isFarmable)
    local totals = { buyAll = 0, missing = 0, missingIfFarming = 0, unknownPrices = 0 }
    for _, line in ipairs(lines) do
        if not line.intermediate then
            AddLine(totals, line, costOf, isFarmable)
        end
    end
    return totals
end
