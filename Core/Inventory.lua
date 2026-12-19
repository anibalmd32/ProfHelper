local _, ns = ...

ns.Inventory = {}

local INCLUDE_BANK = true
local INCLUDE_USES = false
local INCLUDE_REAGENT_BANK = true
local INCLUDE_ACCOUNT_BANK = true

function ns.Inventory.Count(itemID)
    local count = C_Item.GetItemCount(itemID, INCLUDE_BANK, INCLUDE_USES, INCLUDE_REAGENT_BANK, INCLUDE_ACCOUNT_BANK)
    return count or 0
end

local pendingRefresh = false

local function NotifyChanged()
    pendingRefresh = false
    ns.Send("INVENTORY_CHANGED")
end

ns.On("BAG_UPDATE_DELAYED", function()
    if pendingRefresh then
        return
    end
    pendingRefresh = true
    C_Timer.After(0.5, NotifyChanged)
end)
