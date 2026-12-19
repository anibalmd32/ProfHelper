local _, ns = ...

ns.AuctionScanner = {}

local QUERY_TIMEOUT_SECONDS = 4
local PRICE_ASCENDING = { { sortOrder = Enum.AuctionHouseSortOrder.Price, reverseSort = false } }

local queue = {}
local total = 0
local waitingFor = nil
local isOpen = false

local SendNext

local function Finish()
    queue, waitingFor = {}, nil
    ns.Send("PRICE_SCAN_PROGRESS", total, total)
end

local function Advance(answeredItemID)
    if waitingFor ~= answeredItemID then
        return
    end
    waitingFor = nil
    ns.Send("PRICE_SCAN_PROGRESS", total - #queue, total)
    SendNext()
end

SendNext = function()
    if not isOpen or #queue == 0 then
        return Finish()
    end
    if not C_AuctionHouse.IsThrottledMessageSystemReady() then
        return
    end
    local itemID = table.remove(queue, 1)
    waitingFor = itemID
    C_AuctionHouse.SendSearchQuery(C_AuctionHouse.MakeItemKey(itemID), PRICE_ASCENDING, false)
    C_Timer.After(QUERY_TIMEOUT_SECONDS, function()
        Advance(itemID)
    end)
end

function ns.AuctionScanner.Start(itemIDs)
    if not isOpen then
        ns.Print(ns.L.AUCTION_CLOSED)
        return
    end
    queue = CopyTable(itemIDs)
    total = #queue
    ns.Send("PRICE_SCAN_PROGRESS", 0, total)
    SendNext()
end

function ns.AuctionScanner.IsAuctionOpen()
    return isOpen
end

function ns.AuctionScanner.IsBusy()
    return waitingFor ~= nil or #queue > 0
end

ns.Listen("AUCTION_QUOTE_STORED", Advance)

ns.On("AUCTION_HOUSE_THROTTLED_SYSTEM_READY", function()
    if not waitingFor and #queue > 0 then
        SendNext()
    end
end)

ns.On("AUCTION_HOUSE_SHOW", function()
    isOpen = true
    ns.Send("AUCTION_STATE_CHANGED", true)
end)

ns.On("AUCTION_HOUSE_CLOSED", function()
    isOpen = false
    queue, waitingFor = {}, nil
    ns.Send("AUCTION_STATE_CHANGED", false)
end)
