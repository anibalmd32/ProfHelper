local addonName, ns = ...

ns.PriceBook = {}

local STALE_AFTER_SECONDS = 24 * 60 * 60

local function VendorPrice(itemID, definition)
    local learned = ns.Database.Get().vendors[itemID]
    if learned and learned.price then
        return learned.price, "vendor"
    end
    return definition.vendor.estimatedPrice, "vendorEstimate"
end

local function AuctionatorPrice(itemID)
    local api = Auctionator and Auctionator.API and Auctionator.API.v1
    if not (api and api.GetAuctionPriceByItemID) then
        return nil
    end
    local ok, price = pcall(api.GetAuctionPriceByItemID, addonName, itemID)
    return ok and price or nil
end

local function ScannedQuote(itemID)
    local quote = ns.Database.Get().prices[itemID]
    if quote and quote.unitPrice then
        return quote
    end
    return nil
end

function ns.PriceBook.UnitPrice(itemID)
    local definition = ns.Items[itemID] or {}
    if definition.vendor then
        return VendorPrice(itemID, definition)
    end
    local quote = ScannedQuote(itemID)
    if quote then
        return quote.unitPrice, "scan", quote.scannedAt
    end
    local auctionatorPrice = AuctionatorPrice(itemID)
    if auctionatorPrice then
        return auctionatorPrice, "auctionator"
    end
    return nil, "unknown"
end

local function CostFromTiers(tiers, quantity)
    local remaining, total, lastPrice = quantity, 0, 0
    for _, tier in ipairs(tiers) do
        local taken = math.min(remaining, tier.quantity)
        total = total + taken * tier.unitPrice
        remaining = remaining - taken
        lastPrice = tier.unitPrice
        if remaining == 0 then
            return total
        end
    end
    return total + remaining * lastPrice
end

function ns.PriceBook.Cost(itemID, quantity)
    if quantity <= 0 then
        return 0, true
    end
    local quote = ScannedQuote(itemID)
    local definition = ns.Items[itemID] or {}
    if quote and quote.tiers and #quote.tiers > 0 and not definition.vendor then
        return CostFromTiers(quote.tiers, quantity), true
    end
    local unitPrice = ns.PriceBook.UnitPrice(itemID)
    if not unitPrice then
        return 0, false
    end
    return unitPrice * quantity, true
end

function ns.PriceBook.IsStale(scannedAt)
    return scannedAt ~= nil and time() - scannedAt > STALE_AFTER_SECONDS
end
