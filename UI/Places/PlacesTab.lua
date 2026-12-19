local _, ns = ...

ns.UI.PlacesTab = {}

local UI = ns.UI
local L = ns.L
local ROW_HEIGHT = 34

local function ZoneName(place)
    if place.mapID then
        local info = C_Map.GetMapInfo(place.mapID)
        return info and info.name or "?"
    end
    return ns.Waypoints.ZoneName(place.zone)
end

local function ZoneLabel(place)
    if not (place.x and place.y) then
        return ZoneName(place)
    end
    return string.format("%s · %.1f, %.1f", ZoneName(place), place.x, place.y)
end

local DESCRIBERS = {
    trainer = function(place)
        return string.format(L.PLACE_TRAINER, L["RANK_" .. place.rank]), place.name, ZoneLabel(place)
    end,
    book = function(place)
        return string.format(L.PLACE_BOOK, L["RANK_" .. place.rank]), place.name, ZoneLabel(place)
    end,
    quest = function(place)
        return string.format(L.PLACE_QUEST, L["RANK_" .. place.rank]), place.name, ZoneLabel(place)
    end,
    forge = function(place)
        return L.PLACE_FORGE, string.format(L.PLACE_FORGE_NEAR, place.name), ZoneLabel(place)
    end,
    vendor = function(place)
        return L.PLACE_VENDOR, place.name, string.format(L.PLACE_VENDOR_SELLS, ns.ItemInfo.Name(place.sells)) .. " · " .. ZoneLabel(place)
    end,
    zone = function(place)
        return L["PLACE_FARM_" .. place.skill] or L.PLACE_FARM, ns.Waypoints.ZoneName(place.zone), UI.ItemNames(place.items)
    end,
    hint = function()
        return L.PLACE_VENDOR, L.PLACE_VENDOR_HINT, ""
    end,
}

local function OnAction(place)
    if place.kind == "zone" then
        local mapID = ns.Waypoints.MapID(place.zone)
        if mapID then
            OpenWorldMap(mapID)
        end
        return
    end
    if place.mapID then
        ns.Waypoints.SetOnMap(place.mapID, place.x, place.y, place.name)
        return
    end
    ns.Waypoints.Set(place)
end

local function ShowFullText(row)
    GameTooltip:SetOwner(row, "ANCHOR_CURSOR")
    GameTooltip:AddLine(row.title:GetText(), 1, 1, 1)
    GameTooltip:AddLine(row.kindLabel:GetText())
    GameTooltip:AddLine(row.where:GetText(), 0.8, 0.8, 0.8, true)
    GameTooltip:Show()
end

local function BuildRow(row)
    UI.AddRowBackground(row)
    row.kindLabel = UI.Text(row, "GameFontNormal")
    row.kindLabel:SetPoint("LEFT", 10, 0)
    row.kindLabel:SetWidth(150)
    row.action = UI.Button(row, L.MARK, 74, function()
        OnAction(row.place)
    end)
    row.action:SetPoint("RIGHT", -6, 0)
    row.title = UI.Text(row, "GameFontHighlight")
    row.title:SetPoint("LEFT", row.kindLabel, "RIGHT", 8, 0)
    row.title:SetWidth(210)
    row.where = UI.Text(row, "GameFontHighlightSmall")
    row.where:SetPoint("LEFT", row.title, "RIGHT", 8, 0)
    row.where:SetPoint("RIGHT", row.action, "LEFT", -8, 0)
    row:EnableMouse(true)
    row:SetScript("OnEnter", ShowFullText)
    row:SetScript("OnLeave", UI.HideTooltip)
    row:SetScript("OnSizeChanged", UI.PlaceColumns.Apply)
end

local function BindRow(row, data)
    local place, neededRank = data.place, data.neededRank
    row.place = place
    row.columns = data.columns
    row.kindLabel:SetText(data.kindText)
    row.title:SetText(data.title)
    row.where:SetText(data.where)
    UI.PlaceColumns.Apply(row)
    local hasTarget = place.kind == "zone" or (place.x ~= nil and place.y ~= nil)
    row.action:SetShown(place.kind ~= "hint" and hasTarget)
    row.action:SetText(place.kind == "zone" and L.MAP or L.MARK)
    local isNeeded = place.rank ~= nil and neededRank ~= nil and ns.TrainingAdvisor.TeachesRank(place, neededRank)
    UI.SetRowEmphasis(row, isNeeded and UI.Colors.current or nil)
end

local function BuildItems(model)
    local neededRank = model.training and model.training.rank.key
    local items = {}
    for _, place in ipairs(ns.PlacesBuilder.Build(model)) do
        local kindText, title, where = DESCRIBERS[place.kind](place)
        table.insert(items, { place = place, neededRank = neededRank, kindText = kindText, title = title, where = where })
    end
    return items
end

function ns.UI.PlacesTab.Create(parent)
    local tab = CreateFrame("Frame", nil, parent)
    tab:SetAllPoints()
    tab.list = UI.CreateScrollList(tab, ROW_HEIGHT, BuildRow, BindRow)
    tab.measure = UI.Text(tab, "GameFontNormal")
    tab.measure:Hide()
    function tab:Update(model)
        local items = BuildItems(model)
        local columns = UI.PlaceColumns.Measure(self.measure, items)
        for _, item in ipairs(items) do
            item.columns = columns
        end
        self.list:SetItems(items)
    end
    return tab
end
