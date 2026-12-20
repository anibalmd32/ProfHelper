local _, ns = ...

ns.UI.AuctionRow = {}

local UI = ns.UI
local MATERIAL_INDENT = 18
local SEARCH_ICON = "Interface\\Common\\UI-Searchbox-Icon"

local function Search(row)
    local data = row.data
    if not data.searchable then
        return
    end
    if data.searchText then
        ns.AuctionSearch.FindText(data.searchText, false)
    else
        ns.AuctionSearch.Find(data.itemID)
    end
end

local function CreateSearchButton(row)
    local button = CreateFrame("Button", nil, row)
    button:SetSize(22, 22)
    button:SetPoint("RIGHT", -4, 0)
    button:SetNormalTexture(SEARCH_ICON)
    button:SetHighlightTexture(SEARCH_ICON, "ADD")
    button:SetScript("OnClick", function()
        Search(row)
    end)
    return button
end

local function OnEnter(row)
    if row.data.searchable then
        UI.SetRowEmphasis(row, UI.Colors.current)
    end
    UI.ItemTooltip(row, row.data.itemID)
end

local function OnLeave(row)
    UI.SetRowEmphasis(row, row.data.kind == "header" and UI.Colors.done or nil)
    UI.HideTooltip()
end

function ns.UI.AuctionRow.Build(row)
    UI.AddRowBackground(row)
    row.icon = UI.Icon(row, 26)
    row.search = CreateSearchButton(row)
    row.title = UI.Text(row, "GameFontHighlightSmall")
    row.title:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 6, 0)
    row.title:SetPoint("RIGHT", row.search, "LEFT", -4, 0)
    row.detail = UI.Text(row, "GameFontNormalSmall")
    row.detail:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 6, 0)
    row.detail:SetPoint("RIGHT", row.search, "LEFT", -4, 0)
    row:EnableMouse(true)
    row:SetScript("OnMouseUp", Search)
    row:SetScript("OnEnter", OnEnter)
    row:SetScript("OnLeave", OnLeave)
end

function ns.UI.AuctionRow.Bind(row, data)
    row.data = data
    local isHeader = data.kind == "header"
    row.icon:ClearAllPoints()
    row.icon:SetPoint("LEFT", isHeader and 6 or MATERIAL_INDENT, 0)
    row.icon:SetTexture(ns.ItemInfo.Icon(data.itemID))
    row.title:SetFontObject(isHeader and "GameFontNormal" or "GameFontHighlightSmall")
    row.title:SetText(data.title)
    row.detail:SetText(data.detail)
    row.search:SetShown(data.searchable == true)
    UI.SetRowEmphasis(row, isHeader and UI.Colors.done or nil)
end
