local _, ns = ...

ns.UI.AuctionPanelFooter = {}

local UI = ns.UI
local L = ns.L

function ns.UI.AuctionPanelFooter.Create(owner)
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
    owner.total = UI.Text(owner, "GameFontHighlightLarge", "RIGHT")
    owner.total:SetPoint("BOTTOMRIGHT", owner.status, "TOPRIGHT", -4, 6)
    owner.unknown = UI.Text(owner, "GameFontDisableSmall", "RIGHT")
    owner.unknown:SetPoint("BOTTOMRIGHT", owner.total, "TOPRIGHT", 0, 2)
end

local function MaterialTotal(lines)
    local total, unknown = 0, 0
    for _, line in ipairs(lines) do
        total = total + (line.missingCost or 0)
        unknown = unknown + (line.unitPrice == nil and 1 or 0)
    end
    return total, unknown
end

local function RecipeTotal(items)
    local total, unknown = 0, 0
    for _, item in ipairs(items) do
        total = total + (item.cost or 0)
        unknown = unknown + ((item.cost or 0) == 0 and 1 or 0)
    end
    return total, unknown
end

function ns.UI.AuctionPanelFooter.UpdateTotal(owner, viewKey, items)
    local isRecipes = viewKey == "recipes"
    local total, unknown
    if isRecipes then
        total, unknown = RecipeTotal(items)
    else
        total, unknown = MaterialTotal(owner.lines)
    end
    owner.totalLabel:SetText(isRecipes and L.AUCTION_TOTAL_RECIPES or L.AUCTION_TOTAL)
    owner.total:SetText(UI.Money(total))
    owner.unknown:SetText(unknown > 0 and string.format(L.AUCTION_TOTAL_UNKNOWN, unknown) or "")
end
