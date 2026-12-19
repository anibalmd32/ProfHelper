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

local function ReagentText(reagents)
    local parts = {}
    for _, reagent in ipairs(reagents or {}) do
        table.insert(parts, reagent[2] .. " " .. ns.ItemInfo.Name(reagent[1]))
    end
    return table.concat(parts, " · ")
end

local function RecipeSourceText(source)
    if not source then
        return nil
    end
    if source.noteKey then
        return L[source.noteKey]
    end
    return L.RECIPE_FROM_AUCTION
end

local function CraftDetail(entry)
    if entry.known == false then
        local source = RecipeSourceText(entry.step.recipeSource)
        local warning = source and (L.RECIPE_UNKNOWN .. " · " .. source) or L.RECIPE_UNKNOWN
        return UI.Colorize(UI.Colors.warning, warning)
    end
    if entry.known == nil and entry.step.recipeSource then
        return UI.Colorize(UI.Colors.muted, RecipeSourceText(entry.step.recipeSource))
    end
    return ReagentText(entry.step.reagents)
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
ns.UI.RouteRow.GatherDetail = GatherDetail
