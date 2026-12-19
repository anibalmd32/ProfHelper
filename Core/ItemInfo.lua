local _, ns = ...

ns.ItemInfo = {}

local QUESTION_MARK_ICON = 134400
local pendingNotify = false

function ns.ItemInfo.Name(itemID)
    local name = C_Item.GetItemNameByID(itemID)
    if name then
        return name
    end
    local definition = ns.Items[itemID]
    return definition and definition.en or ("item:" .. itemID)
end

function ns.ItemInfo.Icon(itemID)
    return C_Item.GetItemIconByID(itemID) or QUESTION_MARK_ICON
end

function ns.ItemInfo.Link(itemID)
    local _, link = C_Item.GetItemInfo(itemID)
    return link
end

function ns.ItemInfo.Preload()
    for _, itemID in ipairs(ns.AllItemIDs()) do
        C_Item.RequestLoadItemDataByID(itemID)
    end
end

local function NotifyLoaded()
    pendingNotify = false
    ns.Send("ITEM_INFO_READY")
end

ns.On("GET_ITEM_INFO_RECEIVED", function(itemID)
    if pendingNotify or not ns.Items[itemID] then
        return
    end
    pendingNotify = true
    C_Timer.After(0.3, NotifyLoaded)
end)

ns.On("PLAYER_LOGIN", ns.ItemInfo.Preload)
