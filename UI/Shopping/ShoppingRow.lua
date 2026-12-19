local _, ns = ...

ns.UI.ShoppingRow = {}

local UI = ns.UI
local L = ns.L

local PRICE_SOURCE_LABELS = {
    vendor = "PRICE_VENDOR",
    vendorEstimate = "PRICE_ESTIMATE",
    scan = "PRICE_SCAN",
    auctionator = "PRICE_AUCTIONATOR",
    unknown = "PRICE_UNKNOWN",
}

function ns.UI.ShoppingRow.Build(row)
    UI.AddRowBackground(row)
    row.icon = UI.Icon(row, 30)
    row.icon:SetPoint("LEFT", 8, 0)
    row.search = UI.Button(row, L.SEARCH, 74, function()
        ns.AuctionSearch.Find(row.itemID)
    end)
    row.search:SetPoint("RIGHT", -6, 0)
    row.total = UI.Text(row, "GameFontHighlight", "RIGHT")
    row.total:SetPoint("TOPRIGHT", row.search, "TOPLEFT", -10, 2)
    row.total:SetWidth(130)
    row.unit = UI.Text(row, "GameFontDisableSmall", "RIGHT")
    row.unit:SetPoint("BOTTOMRIGHT", row.search, "BOTTOMLEFT", -10, -2)
    row.unit:SetWidth(130)
    row.missing = UI.Text(row, "GameFontNormal", "RIGHT")
    row.missing:SetPoint("TOPRIGHT", row.total, "TOPLEFT", -10, 0)
    row.missing:SetWidth(150)
    row.owned = UI.Text(row, "GameFontDisableSmall", "RIGHT")
    row.owned:SetPoint("BOTTOMRIGHT", row.unit, "BOTTOMLEFT", -10, 0)
    row.owned:SetWidth(150)
    row.title = UI.Text(row, "GameFontHighlight")
    row.title:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, -1)
    row.title:SetPoint("RIGHT", row.missing, "LEFT", -8, 0)
    row.detail = UI.Text(row, "GameFontHighlightSmall")
    row.detail:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 8, 1)
    row.detail:SetPoint("RIGHT", row.owned, "LEFT", -8, 0)
    UI.AttachDetailTooltip(row)
end

local function PriceLabel(line)
    if line.priceSource == "scan" and ns.PriceBook.IsStale(line.scannedAt) then
        return L.PRICE_STALE
    end
    return L[PRICE_SOURCE_LABELS[line.priceSource] or "PRICE_UNKNOWN"]
end

local function MissingText(line)
    if line.intermediate then
        if line.extraCrafts > 0 then
            return string.format(L.YOU_CRAFT, line.extraCrafts)
        end
        return UI.Colorize(UI.Colors.ready, L.COVERED)
    end
    if line.missing == 0 then
        return UI.Colorize(UI.Colors.ready, L.COVERED)
    end
    return string.format(L.MISSING, line.missing)
end

function ns.UI.ShoppingRow.Bind(row, line)
    row.itemID = line.itemID
    row.icon:SetTexture(ns.ItemInfo.Icon(line.itemID))
    row.title:SetText(ns.ItemInfo.Name(line.itemID))
    row.detail:SetText(UI.SourceText.For(line.sources))
    row.missing:SetText(MissingText(line))
    row.owned:SetText(string.format(L.OWNED_OF, line.owned, line.need))
    local hasPrice = not line.intermediate and line.unitPrice ~= nil
    row.total:SetText(line.intermediate and "" or UI.Money(line.missingCost, hasPrice or line.missing == 0))
    row.unit:SetText(hasPrice and (UI.Money(line.unitPrice) .. " · " .. PriceLabel(line)) or "")
    local isVendorGood = ns.Items[line.itemID] ~= nil and ns.Items[line.itemID].vendor ~= nil
    local buyable = not line.intermediate and not isVendorGood and line.missing > 0
    row.search:SetShown(buyable)
    row.search:SetEnabled(ns.AuctionScanner.IsAuctionOpen())
    UI.SetRowEmphasis(row, nil)
    row:SetAlpha((line.missing == 0 and not line.intermediate) and 0.55 or 1)
end
