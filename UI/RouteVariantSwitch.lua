local _, ns = ...

ns.UI.RouteVariantSwitch = {}

local UI = ns.UI
local L = ns.L
local BUTTON_GAP = 4

local function AcquireButton(switch, index)
    local button = switch.buttons[index]
    if button then
        return button
    end
    button = UI.Button(switch, "", 90, function(self)
        ns.RouteSelector.Select(switch.skillLine, self.variantKey)
        ns.UI.MainFrame.Refresh()
        ns.UI.AuctionPanel.Refresh()
    end)
    UI.AddSelectionMarker(button)
    local anchor = index == 1 and switch.label or switch.buttons[index - 1]
    button:SetPoint("LEFT", anchor, "RIGHT", index == 1 and 8 or BUTTON_GAP, 0)
    switch.buttons[index] = button
    return button
end

function ns.UI.RouteVariantSwitch.Create(parent)
    local switch = CreateFrame("Frame", nil, parent)
    switch:SetSize(260, 24)
    switch.label = UI.Text(switch, "GameFontNormal")
    switch.label:SetPoint("LEFT")
    switch.label:SetText(L.ROUTE_LABEL)
    switch.buttons = {}
    return switch
end

function ns.UI.RouteVariantSwitch.Update(switch, skillLine)
    local variants = ns.RouteSelector.Variants(skillLine)
    switch.skillLine = skillLine
    switch:SetShown(#variants > 1)
    local selected = ns.RouteSelector.Selected(skillLine)
    for index, variant in ipairs(variants) do
        local button = AcquireButton(switch, index)
        button.variantKey = variant.key
        button:SetText(L[variant.labelKey] or variant.key)
        button:Show()
        UI.SetSelected(button, variant.key == selected.key)
    end
    for index = #variants + 1, #switch.buttons do
        switch.buttons[index]:Hide()
    end
end
