local _, ns = ...

ns.UI.ShoppingTab = {}

local UI = ns.UI
local L = ns.L
local ROW_HEIGHT = 44
local FOOTER_HEIGHT = 30

function ns.UI.ShoppingTab.AuctionLines(model)
    local lines = {}
    for _, line in ipairs(model.lines) do
        local definition = ns.Items[line.itemID] or {}
        if line.missing > 0 and not line.intermediate and not definition.vendor then
            table.insert(lines, line)
        end
    end
    return lines
end

local function ItemIDs(lines)
    local itemIDs = {}
    for _, line in ipairs(lines) do
        table.insert(itemIDs, line.itemID)
    end
    return itemIDs
end

local function CreateFooter(tab)
    local footer = CreateFrame("Frame", nil, tab)
    footer:SetPoint("BOTTOMLEFT", 4, 2)
    footer:SetPoint("BOTTOMRIGHT", -4, 2)
    footer:SetHeight(FOOTER_HEIGHT)
    tab.scan = UI.Button(footer, L.SCAN_PRICES, 140, function()
        ns.AuctionScanner.Start(ItemIDs(ns.UI.ShoppingTab.AuctionLines(tab.model)))
    end)
    tab.scan:SetPoint("LEFT", 4, 0)
    tab.export = UI.Button(footer, L.EXPORT_AUCTIONATOR, 150, function()
        ns.AuctionSearch.ExportToAuctionator("ProfHelper · " .. tab.model.name, ns.UI.ShoppingTab.AuctionLines(tab.model))
    end)
    tab.export:SetPoint("LEFT", tab.scan, "RIGHT", 8, 0)
    tab.status = UI.Text(footer, "GameFontHighlightSmall", "RIGHT")
    tab.status:SetPoint("RIGHT", -6, 0)
    tab.status:SetPoint("LEFT", tab.export, "RIGHT", 12, 0)
    return footer
end

local function EmptyMessage(model)
    if model.kind == "gather" then
        return L.GATHER_ONLY
    end
    return #model.lines == 0 and L.PROFESSION_DONE or nil
end

local function UpdateFooter(tab)
    local auctionOpen = ns.AuctionScanner.IsAuctionOpen()
    local hasLines = #ns.UI.ShoppingTab.AuctionLines(tab.model) > 0
    tab.scan:SetEnabled(auctionOpen and hasLines and not ns.AuctionScanner.IsBusy())
    tab.export:SetEnabled(hasLines and ns.AuctionSearch.HasAuctionator())
    tab.status:SetText(tab.scanStatus or "")
end

function ns.UI.ShoppingTab.Create(parent)
    local tab = CreateFrame("Frame", nil, parent)
    tab:SetAllPoints()
    local footer = CreateFooter(tab)
    local listArea = CreateFrame("Frame", nil, tab)
    listArea:SetPoint("TOPLEFT")
    listArea:SetPoint("BOTTOMRIGHT", footer, "TOPRIGHT", 0, 2)
    tab.list = UI.CreateScrollList(listArea, ROW_HEIGHT, UI.ShoppingRow.Build, UI.ShoppingRow.Bind)
    tab.empty = UI.Text(listArea, "GameFontNormal", "CENTER")
    tab.empty:SetPoint("CENTER")
    tab.empty:SetWordWrap(true)
    tab.empty:SetWidth(420)

    function tab:Update(model)
        self.model = model
        local emptyMessage = EmptyMessage(model)
        self.empty:SetText(emptyMessage or "")
        self.list:SetItems(model.lines)
        UpdateFooter(self)
    end

    ns.Listen("PRICE_SCAN_PROGRESS", function(done, total)
        tab.scanStatus = done < total and string.format(L.SCAN_PROGRESS, done, total) or nil
        if tab.model then
            UpdateFooter(tab)
        end
    end)
    return tab
end
