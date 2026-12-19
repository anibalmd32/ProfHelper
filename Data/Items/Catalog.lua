local _, ns = ...

ns.Items = {}

function ns.DefineItems(definitions)
    for itemID, definition in pairs(definitions) do
        ns.Items[itemID] = definition
    end
end

function ns.AllItemIDs()
    local itemIDs = {}
    for itemID in pairs(ns.Items) do
        table.insert(itemIDs, itemID)
    end
    return itemIDs
end
