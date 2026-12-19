local _, ns = ...

ns.UI.RouteRow = {}

local UI = ns.UI
local L = ns.L

function ns.UI.RouteRow.Build(row)
    UI.AddRowBackground(row)
    row.range = UI.Text(row, "GameFontNormal", "CENTER")
    row.range:SetPoint("LEFT", 8, 0)
    row.range:SetWidth(64)
    row.icon = UI.Icon(row, 30)
    row.icon:SetPoint("LEFT", 78, 0)
    row.action = UI.Button(row, L.CRAFT, 84, function()
        row:OnAction()
    end)
    row.action:SetPoint("RIGHT", -6, 0)
    row.cost = UI.Text(row, "GameFontHighlight", "RIGHT")
    row.cost:SetPoint("RIGHT", row.action, "LEFT", -10, 0)
    row.cost:SetWidth(120)
    row.crafts = UI.Text(row, "GameFontNormalLarge", "RIGHT")
    row.crafts:SetPoint("RIGHT", row.cost, "LEFT", -8, 0)
    row.crafts:SetWidth(56)
    row.title = UI.Text(row, "GameFontHighlight")
    row.title:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, -1)
    row.title:SetPoint("RIGHT", row.crafts, "LEFT", -8, 0)
    row.detail = UI.Text(row, "GameFontHighlightSmall")
    row.detail:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 8, 1)
    row.detail:SetPoint("RIGHT", row.crafts, "LEFT", -8, 0)
    UI.AttachDetailTooltip(row)
end

local function MaterialText(material)
    local text = material.quantity .. " " .. ns.ItemInfo.Name(material.itemID)
    if material.missing == 0 then
        return UI.Colorize(UI.Colors.ready, text)
    end
    return text
end

local function CraftDetail(entry)
    local parts = {}
    for _, material in ipairs(ns.StepMaterials.ForEntry(entry, ns.Inventory.Count)) do
        table.insert(parts, MaterialText(material))
    end
    return table.concat(parts, " · ")
end

local RECIPE_TAGS = {
    auction = "RECIPE_TAG_AUCTION",
    vendor = "RECIPE_TAG_VENDOR",
}

local function RecipeTag(entry)
    local source = entry.step.recipeSource
    local tagKey = source and RECIPE_TAGS[source.kind] or "RECIPE_TAG_TRAINER"
    if entry.known == false then
        return UI.Colorize(UI.Colors.warning, L[tagKey])
    end
    if entry.known == nil and source then
        return UI.Colorize(UI.Colors.muted, L[tagKey])
    end
    return nil
end

local function GatherDetail(entry)
    local zones = {}
    for _, oreItemID in ipairs(entry.step.ores) do
        local gather = ns.Items[oreItemID].gather
        for _, zoneKey in ipairs(gather.zones) do
            zones[zoneKey] = true
        end
    end
    local keys = {}
    for zoneKey in pairs(zones) do
        table.insert(keys, zoneKey)
    end
    table.sort(keys)
    local text = string.format(L.MINE_IN, UI.ZoneNames(keys))
    return entry.step.noteKey and (text .. " · " .. L[entry.step.noteKey]) or text
end

ns.UI.RouteRow.CraftDetail = CraftDetail
ns.UI.RouteRow.RecipeTag = RecipeTag
ns.UI.RouteRow.GatherDetail = GatherDetail
