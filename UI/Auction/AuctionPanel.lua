local _, ns = ...

ns.UI.AuctionPanel = {}

local UI = ns.UI
local L = ns.L
local ROW_HEIGHT = 36

local panel

local function BuildRow(row)
    UI.AddRowBackground(row)
    row.icon = UI.Icon(row, 26)
    row.icon:SetPoint("LEFT", 6, 0)
    row.title = UI.Text(row, "GameFontHighlightSmall")
    row.title:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 6, 0)
    row.title:SetPoint("RIGHT", -6, 0)
    row.detail = UI.Text(row, "GameFontNormalSmall")
    row.detail:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 6, 0)
    row.detail:SetPoint("RIGHT", -6, 0)
    row:EnableMouse(true)
    row:SetScript("OnMouseUp", function(self)
        ns.AuctionSearch.Find(self.itemID)
    end)
    row:SetScript("OnEnter", function(self)
        UI.SetRowEmphasis(self, UI.Colors.current)
        UI.ItemTooltip(self, self.itemID)
    end)
    row:SetScript("OnLeave", function(self)
        UI.SetRowEmphasis(self, nil)
        UI.HideTooltip()
    end)
end

local function BindRow(row, line)
    row.itemID = line.itemID
    row.icon:SetTexture(ns.ItemInfo.Icon(line.itemID))
    row.title:SetText(ns.ItemInfo.Name(line.itemID))
    row.detail:SetText(string.format(L.MISSING, line.missing) .. " · " .. UI.Money(line.missingCost, line.unitPrice ~= nil))
    UI.SetRowEmphasis(row, nil)
end

local function CreateButtons(owner)
    owner.scan = UI.Button(owner, L.SCAN_PRICES, 136, function()
        ns.AuctionScanner.Start(owner.itemIDs or {})
    end)
    owner.scan:SetPoint("BOTTOMLEFT", 10, 10)
    owner.export = UI.Button(owner, L.EXPORT_AUCTIONATOR, 136, function()
        ns.AuctionSearch.ExportToAuctionator("ProfHelper · " .. owner.model.name, owner.lines)
    end)
    owner.export:SetPoint("BOTTOMRIGHT", -10, 10)
    owner.status = UI.Text(owner, "GameFontHighlightSmall", "CENTER")
    owner.status:SetPoint("BOTTOMLEFT", owner.scan, "TOPLEFT", 0, 6)
    owner.status:SetPoint("BOTTOMRIGHT", owner.export, "TOPRIGHT", 0, 6)
    owner.totalLabel = UI.Text(owner, "GameFontNormal")
    owner.totalLabel:SetPoint("BOTTOMLEFT", owner.status, "TOPLEFT", 4, 8)
    owner.totalLabel:SetText(L.AUCTION_TOTAL)
    owner.total = UI.Text(owner, "GameFontHighlightLarge", "RIGHT")
    owner.total:SetPoint("BOTTOMRIGHT", owner.status, "TOPRIGHT", -4, 6)
    owner.unknown = UI.Text(owner, "GameFontDisableSmall", "RIGHT")
    owner.unknown:SetPoint("BOTTOMRIGHT", owner.total, "TOPRIGHT", 0, 2)
end

local function UpdateTotal(owner)
    local total, unknown = 0, 0
    for _, line in ipairs(owner.lines) do
        total = total + (line.missingCost or 0)
        unknown = unknown + (line.unitPrice == nil and 1 or 0)
    end
    owner.total:SetText(UI.Money(total))
    owner.unknown:SetText(unknown > 0 and string.format(L.AUCTION_TOTAL_UNKNOWN, unknown) or "")
end

local function Create()
    panel = CreateFrame("Frame", "ProfHelperAuctionPanel", AuctionHouseFrame, "PortraitFrameTemplate")
    panel:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT", 4, 0)
    panel:SetPoint("BOTTOMLEFT", AuctionHouseFrame, "BOTTOMRIGHT", 4, 0)
    panel:SetWidth(310)
    if panel.CloseButton then
        panel.CloseButton:Hide()
    end
    CreateButtons(panel)
    local listArea = CreateFrame("Frame", nil, panel, "InsetFrameTemplate")
    listArea:SetPoint("TOPLEFT", 8, -60)
    listArea:SetPoint("BOTTOMRIGHT", -8, 104)
    panel.list = UI.CreateScrollList(listArea, ROW_HEIGHT, BuildRow, BindRow)
    panel.empty = UI.Text(listArea, "GameFontNormal", "CENTER")
    panel.empty:SetPoint("CENTER")
end

function ns.UI.AuctionPanel.Refresh()
    if not (panel and panel:IsShown()) then
        return
    end
    local skillLine = ns.Database.Get().ui.selectedSkillLine
    local model = ns.Planner.Build(ns.Professions[skillLine].kind == "craft" and skillLine or ns.SkillLines.BLACKSMITHING)
    panel.model = model
    panel.lines = UI.ShoppingTab.AuctionLines(model)
    panel.itemIDs = {}
    for _, line in ipairs(panel.lines) do
        table.insert(panel.itemIDs, line.itemID)
    end
    panel:SetTitle(string.format(L.AUCTION_PANEL_TITLE, model.name))
    panel:SetPortraitToAsset(model.icon)
    panel.list:SetItems(panel.lines)
    UpdateTotal(panel)
    panel.empty:SetText(#panel.lines == 0 and L.NOTHING_TO_BUY or "")
    panel.scan:SetEnabled(#panel.lines > 0 and not ns.AuctionScanner.IsBusy())
    panel.export:SetEnabled(#panel.lines > 0 and ns.AuctionSearch.HasAuctionator())
end

ns.Listen("AUCTION_STATE_CHANGED", function(isOpen)
    if isOpen and not panel and AuctionHouseFrame then
        Create()
    end
    if panel then
        panel:SetShown(isOpen)
        ns.UI.AuctionPanel.Refresh()
    end
end)

ns.Listen("PRICE_SCAN_PROGRESS", function(done, total)
    if panel then
        panel.status:SetText(done < total and string.format(L.SCAN_PROGRESS, done, total) or "")
    end
end)
