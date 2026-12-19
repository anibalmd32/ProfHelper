local _, ns = ...

ns.StepMaterials = {}

local function CraftsToShow(entry)
    local remaining = entry.remainingCrafts
    if remaining and remaining > 0 then
        return remaining
    end
    return entry.step.crafts or 1
end

function ns.StepMaterials.ForEntry(entry, countOwned)
    local crafts = CraftsToShow(entry)
    local materials = {}
    for _, reagent in ipairs(entry.step.reagents or {}) do
        local quantity = reagent[2] * crafts
        local owned = countOwned(reagent[1])
        table.insert(materials, {
            itemID = reagent[1],
            quantity = quantity,
            owned = owned,
            missing = math.max(0, quantity - owned),
        })
    end
    return materials
end
