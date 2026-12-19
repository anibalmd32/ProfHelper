local _, ns = ...

ns.UI.AuctionPanelToggle = {}

local L = ns.L
local ICON = "Interface\\AddOns\\ProfHelper\\Media\\ProfHelper"

local panel
local reopenButton

local function Settings()
    return ns.Database.Get().ui
end

local function IsPreferredOpen()
    return Settings().auctionPanelOpen ~= false
end

local function Sync(isAuctionOpen)
    local showPanel = isAuctionOpen and IsPreferredOpen()
    panel:SetShown(showPanel)
    reopenButton:SetShown(isAuctionOpen and not showPanel)
    if showPanel then
        ns.UI.AuctionPanel.Refresh()
    end
end

local function SetPreferredOpen(isOpen)
    Settings().auctionPanelOpen = isOpen
    Sync(true)
end

local function ShowTooltip(button)
    GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
    GameTooltip:SetText(L.AUCTION_PANEL_SHOW, 1, 1, 1)
    GameTooltip:Show()
end

local function CreateReopenButton(owner)
    local button = CreateFrame("Button", nil, owner)
    button:SetSize(36, 36)
    button:SetPoint("TOPLEFT", owner, "TOPRIGHT", 4, -24)
    button:SetNormalTexture(ICON)
    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")
    button:SetScript("OnClick", function()
        SetPreferredOpen(true)
    end)
    button:SetScript("OnEnter", ShowTooltip)
    button:SetScript("OnLeave", GameTooltip_Hide)
    button:Hide()
    return button
end

function ns.UI.AuctionPanelToggle.Attach(auctionPanel)
    panel = auctionPanel
    reopenButton = CreateReopenButton(AuctionHouseFrame)
    if panel.CloseButton then
        panel.CloseButton:SetScript("OnClick", function()
            SetPreferredOpen(false)
        end)
    end
end

function ns.UI.AuctionPanelToggle.Sync(isAuctionOpen)
    if panel then
        Sync(isAuctionOpen)
    end
end
