local _, ns = ...

ns.AuctionQuotes = {}

local MAX_TIERS = 40

local function Store(itemID, tiers)
    ns.Database.Get().prices[itemID] = {
        unitPrice = tiers[1] and tiers[1].unitPrice or nil,
        tiers = tiers,
        scannedAt = time(),
    }
    ns.Send("PRICES_CHANGED")
    ns.Send("AUCTION_QUOTE_STORED", itemID)
end

local function CommodityTiers(itemID)
    local tiers = {}
    local count = math.min(C_AuctionHouse.GetNumCommoditySearchResults(itemID) or 0, MAX_TIERS)
    for index = 1, count do
        local info = C_AuctionHouse.GetCommoditySearchResultInfo(itemID, index)
        if info and info.unitPrice then
            table.insert(tiers, { unitPrice = info.unitPrice, quantity = info.quantity or 1 })
        end
    end
    return tiers
end

local function ItemTiers(itemKey)
    local tiers = {}
    local count = math.min(C_AuctionHouse.GetNumItemSearchResults(itemKey) or 0, MAX_TIERS)
    for index = 1, count do
        local info = C_AuctionHouse.GetItemSearchResultInfo(itemKey, index)
        local quantity = info and math.max(info.quantity or 1, 1)
        if info and info.buyoutAmount then
            table.insert(tiers, { unitPrice = math.floor(info.buyoutAmount / quantity), quantity = quantity })
        end
    end
    table.sort(tiers, function(left, right)
        return left.unitPrice < right.unitPrice
    end)
    return tiers
end

ns.On("COMMODITY_SEARCH_RESULTS_UPDATED", function(itemID)
    if itemID and ns.Items[itemID] then
        Store(itemID, CommodityTiers(itemID))
    end
end)

ns.On("ITEM_SEARCH_RESULTS_UPDATED", function(itemKey)
    local itemID = itemKey and itemKey.itemID
    if itemID and ns.Items[itemID] then
        Store(itemID, ItemTiers(itemKey))
    end
end)
