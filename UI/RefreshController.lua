local _, ns = ...

local REFRESH_DELAY_SECONDS = 0.25
local MESSAGES = {
    "PROFESSIONS_CHANGED",
    "INVENTORY_CHANGED",
    "PRICES_CHANGED",
    "RECIPES_CHANGED",
    "ITEM_INFO_READY",
    "AUCTION_STATE_CHANGED",
}
local EVENTS = { "TRADE_SKILL_SHOW", "TRADE_SKILL_CLOSE" }

local isScheduled = false

local function RefreshAll()
    isScheduled = false
    ns.UI.MainFrame.Refresh()
    ns.UI.AuctionPanel.Refresh()
end

local function ScheduleRefresh()
    if isScheduled then
        return
    end
    isScheduled = true
    C_Timer.After(REFRESH_DELAY_SECONDS, RefreshAll)
end

for _, message in ipairs(MESSAGES) do
    ns.Listen(message, ScheduleRefresh)
end

for _, event in ipairs(EVENTS) do
    ns.On(event, ScheduleRefresh)
end
