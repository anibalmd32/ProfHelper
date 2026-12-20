local _, ns = ...

ns.UI.AuctionPanel = {}

local UI = ns.UI
local L = ns.L
local ROW_HEIGHT = 36
local VIEWS = {
    { key = "total", label = "AUCTION_VIEW_TOTAL", build = function(model) return UI.AuctionViews.TotalItems(model) end },
    { key = "steps", label = "AUCTION_VIEW_STEPS", build = function(model) return UI.AuctionViews.StepItems(model) end },
    { key = "recipes", label = "AUCTION_VIEW_RECIPES", build = function(model) return UI.AuctionRecipeView.Items(model) end },
}

local panel

local function Settings()
    return ns.Database.Get().ui
end

local function CreateViewSwitch(owner)
    owner.viewButtons = {}
    for index, view in ipairs(VIEWS) do
        local button = UI.Button(owner, L[view.label], 94, function()
            Settings().auctionView = view.key
            ns.UI.AuctionPanel.Refresh()
        end)
        button:SetPoint("TOPLEFT", 10 + (index - 1) * 98, -62)
        UI.AddSelectionMarker(button)
        owner.viewButtons[view.key] = button
    end
end

local function Create()
    panel = CreateFrame("Frame", "ProfHelperAuctionPanel", AuctionHouseFrame, "PortraitFrameTemplate")
    panel:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT", 4, 0)
    panel:SetPoint("BOTTOMLEFT", AuctionHouseFrame, "BOTTOMRIGHT", 4, 0)
    panel:SetWidth(310)
    panel:SetTitle("ProfHelper")
    panel.cycler = UI.AuctionProfessionCycler.Create(panel, function()
        ns.UI.AuctionPanel.Refresh()
    end)
    panel.cycler:SetPoint("TOP", 0, -30)
    CreateViewSwitch(panel)
    UI.AuctionPanelFooter.Create(panel)
    local listArea = CreateFrame("Frame", nil, panel, "InsetFrameTemplate")
    listArea:SetPoint("TOPLEFT", 8, -92)
    listArea:SetPoint("BOTTOMRIGHT", -8, 104)
    panel.list = UI.CreateScrollList(listArea, ROW_HEIGHT, UI.AuctionRow.Build, UI.AuctionRow.Bind)
    panel.empty = UI.Text(listArea, "GameFontNormal", "CENTER")
    panel.empty:SetPoint("CENTER")
    UI.AuctionPanelToggle.Attach(panel)
end

local function SelectedView()
    for _, view in ipairs(VIEWS) do
        if view.key == Settings().auctionView then
            return view
        end
    end
    return VIEWS[1]
end

local function ScanItemIDs(items)
    local itemIDs = {}
    for _, item in ipairs(items) do
        if item.scanItemID then
            table.insert(itemIDs, item.scanItemID)
        end
    end
    return itemIDs
end

local function ShowView(owner, model)
    local view = SelectedView()
    for key, button in pairs(owner.viewButtons) do
        UI.SetSelected(button, key == view.key)
    end
    local items = view.build(model)
    owner.itemIDs = ScanItemIDs(items)
    owner.list:SetItems(items)
    owner.empty:SetText(#items == 0 and (view.key == "recipes" and L.NO_RECIPES_TO_BUY or L.NOTHING_TO_BUY) or "")
    UI.AuctionPanelFooter.UpdateTotal(owner, view.key, items)
end

function ns.UI.AuctionPanel.Refresh()
    if not (panel and panel:IsShown()) then
        return
    end
    local model = ns.Planner.Build(UI.AuctionProfessionCycler.Selected())
    panel.model = model
    panel.lines = UI.ShoppingTab.AuctionLines(model)
    panel:SetPortraitToAsset(model.icon)
    UI.AuctionProfessionCycler.Update(panel.cycler, model)
    ShowView(panel, model)
    panel.scan:SetEnabled(#panel.itemIDs > 0 and not ns.AuctionScanner.IsBusy())
    panel.export:SetEnabled(#panel.lines > 0 and ns.AuctionSearch.HasAuctionator())
end

ns.Listen("AUCTION_STATE_CHANGED", function(isOpen)
    if isOpen and not panel and AuctionHouseFrame then
        Create()
    end
    UI.AuctionPanelToggle.Sync(isOpen)
end)

ns.Listen("PRICE_SCAN_PROGRESS", function(done, total)
    if panel then
        panel.status:SetText(done < total and string.format(L.SCAN_PROGRESS, done, total) or "")
    end
end)
