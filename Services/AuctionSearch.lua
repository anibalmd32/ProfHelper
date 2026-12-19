local addonName, ns = ...

ns.AuctionSearch = {}

local function AuctionatorAPI()
    return Auctionator and Auctionator.API and Auctionator.API.v1
end

local function SearchByText(itemID)
    local searchBar = AuctionHouseFrame and AuctionHouseFrame.SearchBar
    if not (searchBar and searchBar.SearchBox and searchBar.StartSearch) then
        return false
    end
    searchBar.SearchBox:SetText("\"" .. ns.ItemInfo.Name(itemID) .. "\"")
    searchBar:StartSearch()
    return true
end

local function OpenBuyView(itemID)
    local itemKey = C_AuctionHouse.MakeItemKey(itemID)
    if not (AuctionHouseFrame.SelectBrowseResult and C_AuctionHouse.GetItemKeyInfo(itemKey)) then
        return false
    end
    AuctionHouseFrame:SelectBrowseResult({ itemKey = itemKey })
    return true
end

function ns.AuctionSearch.Find(itemID)
    if not (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
        ns.Print(ns.L.AUCTION_CLOSED)
        return
    end
    if not OpenBuyView(itemID) and not SearchByText(itemID) then
        ns.Print(ns.L.AUCTION_SEARCH_FAILED)
    end
end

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
