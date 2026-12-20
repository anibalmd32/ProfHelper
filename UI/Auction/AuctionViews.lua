local _, ns = ...

ns.UI.AuctionViews = {}

local UI = ns.UI
local L = ns.L

local function IsSearchable(itemID)
    local definition = ns.Items[itemID] or {}
    return definition.vendor == nil
end

local function TotalItem(line)
    return {
        kind = "material",
        itemID = line.itemID,
        title = ns.ItemInfo.Name(line.itemID),
        detail = string.format(L.MISSING, line.missing) .. " · " .. UI.Money(line.missingCost, line.unitPrice ~= nil),
        searchable = true,
        scanItemID = line.itemID,
    }
end

function ns.UI.AuctionViews.TotalItems(model)
    local items = {}
    for _, line in ipairs(UI.ShoppingTab.AuctionLines(model)) do
        table.insert(items, TotalItem(line))
    end
    return items
end

local function HeaderItem(entry)
    local step = entry.step
    return {
        kind = "header",
        itemID = UI.StepIconItem(step),
        title = string.format(L.STEP_HEADER, step.from, step.to, UI.StepTitle(step), entry.remainingCrafts),
        detail = string.format(L.STEP_COST, UI.Money(entry.cost, entry.costKnown)),
    }
end

local function MaterialDetail(material)
    local text = string.format(L.STEP_MATERIAL, material.quantity, material.owned)
    if material.missing == 0 then
        return UI.Colorize(UI.Colors.ready, text .. " · " .. L.COVERED)
    end
    return text .. " · " .. string.format(L.MISSING, material.missing)
end

local function MaterialItem(material)
    return {
        kind = "material",
        itemID = material.itemID,
        title = ns.ItemInfo.Name(material.itemID),
        detail = MaterialDetail(material),
        searchable = IsSearchable(material.itemID),
        scanItemID = IsSearchable(material.itemID) and material.itemID or nil,
    }
end

local function CreateStock()
    local stock = {}
    local function Available(itemID)
        if stock[itemID] == nil then
            stock[itemID] = ns.Inventory.Count(itemID)
        end
        return stock[itemID]
    end
    local function Consume(material)
        stock[material.itemID] = math.max(0, Available(material.itemID) - material.quantity)
    end
    return Available, Consume
end

function ns.UI.AuctionViews.StepItems(model)
    local items = {}
    local available, consume = CreateStock()
    for _, entry in ipairs(model.entries) do
        if entry.status ~= "done" and entry.step.reagents then
            table.insert(items, HeaderItem(entry))
            for _, material in ipairs(ns.StepMaterials.ForEntry(entry, available)) do
                table.insert(items, MaterialItem(material))
                consume(material)
            end
        end
    end
    return items
end
