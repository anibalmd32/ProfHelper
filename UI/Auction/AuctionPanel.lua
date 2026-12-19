local _, ns = ...

ns.UI.AuctionPanel = {}

local UI = ns.UI
local L = ns.L
local ROW_HEIGHT = 36
local VIEWS = {
    { key = "total", label = "AUCTION_VIEW_TOTAL", build = function(model) return UI.AuctionViews.TotalItems(model) end },
    { key = "steps", label = "AUCTION_VIEW_STEPS", build = function(model) return UI.AuctionViews.StepItems(model) end },
}

local panel

local function Settings()
    return ns.Database.Get().ui
end

local function CreateViewSwitch(owner)
    owner.viewButtons = {}
    for index, view in ipairs(VIEWS) do
        local button = UI.Button(owner, L[view.label], 136, function()
            Settings().auctionView = view.key
            ns.UI.AuctionPanel.Refresh()
        end)
        button:SetPoint("TOPLEFT", index == 1 and 10 or 152, -30)
        UI.AddSelectionMarker(button)
        owner.viewButtons[view.key] = button
    end
end

local function CreateFooter(owner)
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
    CreateViewSwitch(panel)
    CreateFooter(panel)
    local listArea = CreateFrame("Frame", nil, panel, "InsetFrameTemplate")
    listArea:SetPoint("TOPLEFT", 8, -58)
    listArea:SetPoint("BOTTOMRIGHT", -8, 104)
    panel.list = UI.CreateScrollList(listArea, ROW_HEIGHT, UI.AuctionRow.Build, UI.AuctionRow.Bind)
    panel.empty = UI.Text(listArea, "GameFontNormal", "CENTER")
    panel.empty:SetPoint("CENTER")
end

local function SelectedView()
    for _, view in ipairs(VIEWS) do
        if view.key == Settings().auctionView then
            return view
        end
    end
    return VIEWS[1]
end

local function ShowView(owner, model)
    local view = SelectedView()
    for key, button in pairs(owner.viewButtons) do
        UI.SetSelected(button, key == view.key)
    end
    local items = view.build(model)
    owner.list:SetItems(items)
    owner.empty:SetText(#items == 0 and L.NOTHING_TO_BUY or "")
end

local function CraftModel()
    local skillLine = Settings().selectedSkillLine
    local isCraft = ns.Professions[skillLine].kind == "craft"
    return ns.Planner.Build(isCraft and skillLine or ns.SkillLines.BLACKSMITHING)
end

function ns.UI.AuctionPanel.Refresh()
    if not (panel and panel:IsShown()) then
        return
    end
    local model = CraftModel()
    panel.model = model
    panel.lines = UI.ShoppingTab.AuctionLines(model)
    panel.itemIDs = {}
    for _, line in ipairs(panel.lines) do
        table.insert(panel.itemIDs, line.itemID)
    end
    panel:SetTitle(string.format(L.AUCTION_PANEL_TITLE, model.name))
    panel:SetPortraitToAsset(model.icon)
    ShowView(panel, model)
    UpdateTotal(panel)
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
