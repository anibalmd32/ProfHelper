local addonName, ns = ...

ns.AuctionSearch = {}

local pendingItemID

local function AuctionatorAPI()
    return Auctionator and Auctionator.API and Auctionator.API.v1
end

local function IsAuctionOpen()
    return AuctionHouseFrame ~= nil and AuctionHouseFrame:IsShown()
end

local function SearchWithAuctionator(text, isExact)
    local api = AuctionatorAPI()
    local search = api and (isExact and api.MultiSearchExact or api.MultiSearch)
    if not search then
        return false
    end
    return pcall(search, addonName, { text })
end

local function SearchWithBlizzardBar(text, isExact)
    local searchBar = AuctionHouseFrame.SearchBar
    if not (searchBar and searchBar.SearchBox and searchBar.StartSearch) then
        return false
    end
    searchBar.SearchBox:SetText(isExact and ("\"" .. text .. "\"") or text)
    return pcall(searchBar.StartSearch, searchBar)
end

local function OpenBuyView(itemID)
    local itemKey = C_AuctionHouse.MakeItemKey(itemID)
    if not AuctionHouseFrame.SelectBrowseResult then
        return false
    end
    if not C_AuctionHouse.GetItemKeyInfo(itemKey) then
        pendingItemID = itemID
        return true
    end
    return pcall(AuctionHouseFrame.SelectBrowseResult, AuctionHouseFrame, { itemKey = itemKey })
end

function ns.AuctionSearch.FindText(text, isExact)
    if not IsAuctionOpen() then
        ns.Print(ns.L.AUCTION_CLOSED)
        return
    end
    if not (SearchWithAuctionator(text, isExact) or SearchWithBlizzardBar(text, isExact)) then
        ns.Print(ns.L.AUCTION_SEARCH_FAILED)
    end
end

function ns.AuctionSearch.Find(itemID)
    if not IsAuctionOpen() then
        ns.Print(ns.L.AUCTION_CLOSED)
        return
    end
    local name = C_Item.GetItemNameByID(itemID)
    if name and SearchWithAuctionator(name, true) then
        return
    end
    if not (OpenBuyView(itemID) or SearchWithBlizzardBar(ns.ItemInfo.Name(itemID), true)) then
        ns.Print(ns.L.AUCTION_SEARCH_FAILED)
    end
end

ns.On("ITEM_KEY_ITEM_INFO_RECEIVED", function(itemID)
    if itemID ~= pendingItemID or not IsAuctionOpen() then
        return
    end
    pendingItemID = nil
    pcall(AuctionHouseFrame.SelectBrowseResult, AuctionHouseFrame, { itemKey = C_AuctionHouse.MakeItemKey(itemID) })
end)

function ns.AuctionSearch.HasAuctionator()
    local api = AuctionatorAPI()
    return api ~= nil and api.CreateShoppingList ~= nil and api.ConvertToSearchString ~= nil
end

local function SearchString(api, line)
    return api.ConvertToSearchString(addonName, {
        searchString = ns.ItemInfo.Name(line.itemID),
        isExact = true,
        quantity = line.missing,
    })
end

function ns.AuctionSearch.ExportToAuctionator(listName, lines)
    local api = AuctionatorAPI()
    if not ns.AuctionSearch.HasAuctionator() then
        ns.Print(ns.L.AUCTIONATOR_MISSING)
        return
    end
    local searchStrings = {}
    for _, line in ipairs(lines) do
        table.insert(searchStrings, SearchString(api, line))
    end
    local ok = pcall(api.CreateShoppingList, addonName, listName, searchStrings)
    ns.Print(ok and string.format(ns.L.AUCTIONATOR_LIST_CREATED, listName) or ns.L.AUCTIONATOR_LIST_FAILED)
end
