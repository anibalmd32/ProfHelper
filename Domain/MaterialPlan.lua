local _, ns = ...

ns.MaterialPlan = {}

local function Add(totals, itemID, quantity)
    totals[itemID] = (totals[itemID] or 0) + quantity
end

local function AccumulateStep(entry, needs, produced)
    local crafts = entry.remainingCrafts or 0
    if crafts == 0 or not entry.step.reagents then
        return
    end
    if entry.step.itemID then
        Add(produced, entry.step.itemID, crafts)
    end
    for _, reagent in ipairs(entry.step.reagents) do
        Add(needs, reagent[1], reagent[2] * crafts)
    end
end

local function IntermediateIDs(needs, catalog)
    local itemIDs = {}
    for itemID in pairs(needs) do
        local definition = catalog[itemID]
        if definition and definition.craft then
            table.insert(itemIDs, itemID)
        end
    end
    return itemIDs
end

local function ExpandIntermediates(needs, produced, catalog, countOwned)
    local extraCrafts = {}
    for _, itemID in ipairs(IntermediateIDs(needs, catalog)) do
        local shortfall = needs[itemID] - (produced[itemID] or 0) - countOwned(itemID)
        if shortfall > 0 then
            extraCrafts[itemID] = shortfall
            for _, reagent in ipairs(catalog[itemID].craft.reagents) do
                Add(needs, reagent[1], reagent[2] * shortfall)
            end
        end
    end
    return extraCrafts
end

local function BuildLine(itemID, need, catalog, countOwned, extraCrafts)
    local owned = countOwned(itemID)
    local definition = catalog[itemID]
    local isIntermediate = definition ~= nil and definition.craft ~= nil
    return {
        itemID = itemID,
        need = need,
        owned = owned,
        missing = isIntermediate and 0 or math.max(0, need - owned),
        intermediate = isIntermediate,
        extraCrafts = extraCrafts[itemID] or 0,
    }
end

function ns.MaterialPlan.Build(entries, catalog, countOwned)
    local needs, produced = {}, {}
    for _, entry in ipairs(entries) do
        AccumulateStep(entry, needs, produced)
    end
    local extraCrafts = ExpandIntermediates(needs, produced, catalog, countOwned)
    local lines = {}
    for itemID, need in pairs(needs) do
        table.insert(lines, BuildLine(itemID, need, catalog, countOwned, extraCrafts))
    end
    table.sort(lines, function(left, right)
        return left.itemID < right.itemID
    end)
    return lines
end
