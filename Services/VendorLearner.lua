local _, ns = ...

ns.VendorLearner = {}

local function MerchantPrice(index)
    if C_MerchantFrame and C_MerchantFrame.GetItemInfo then
        local info = C_MerchantFrame.GetItemInfo(index)
        return info and info.price, info and info.stackCount
    end
    local _, _, price, stackCount = GetMerchantItemInfo(index)
    return price, stackCount
end

local function PlayerPosition()
    local mapID = C_Map.GetBestMapForUnit("player")
    local position = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
    if not position then
        return mapID, nil, nil
    end
    local x, y = position:GetXY()
    return mapID, x * 100, y * 100
end

local function Remember(itemID, price, stackCount)
    local mapID, x, y = PlayerPosition()
    ns.Database.Get().vendors[itemID] = {
        price = math.floor(price / math.max(stackCount or 1, 1)),
        npc = UnitName("npc"),
        mapID = mapID,
        x = x,
        y = y,
        faction = ns.Player.Faction(),
    }
end

local function ScanMerchant()
    local learnedAny = false
    for index = 1, GetMerchantNumItems() do
        local itemID = GetMerchantItemID(index)
        local definition = itemID and ns.Items[itemID]
        local price, stackCount = MerchantPrice(index)
        if definition and definition.vendor and price and price > 0 then
            Remember(itemID, price, stackCount)
            learnedAny = true
        end
    end
    if learnedAny then
        ns.Send("PRICES_CHANGED")
    end
end

ns.On("MERCHANT_SHOW", function()
    C_Timer.After(0.2, ScanMerchant)
end)
