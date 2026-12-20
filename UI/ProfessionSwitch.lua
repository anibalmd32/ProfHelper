local _, ns = ...

ns.UI.ProfessionSwitch = {}

local UI = ns.UI
local L = ns.L
local GAP = 4

local function FitWidth(button)
    button:SetWidth(math.max(80, button:GetFontString():GetStringWidth() + 20))
end

local function CreateProfessionButton(switch, skillLine)
    local button = UI.Button(switch, ns.Professions[skillLine].fallbackName, 110, function()
        ns.Database.Get().ui.selectedSkillLine = skillLine
        ns.UI.MainFrame.Refresh()
    end)
    FitWidth(button)
    UI.AddSelectionMarker(button)
    return button
end

function ns.UI.ProfessionSwitch.Create(parent)
    local switch = CreateFrame("Frame", nil, parent)
    switch:SetSize(700, 22)
    switch.buttons = {}
    for _, skillLine in ipairs(ns.ProfessionOrder) do
        switch.buttons[skillLine] = CreateProfessionButton(switch, skillLine)
    end
    switch.toggle = UI.Button(switch, "", 110, function()
        ns.ProfessionGroups.ToggleOthers()
        ns.UI.MainFrame.Refresh()
    end)
    return switch
end

local function Place(button, previous)
    button:ClearAllPoints()
    if previous then
        button:SetPoint("LEFT", previous, "RIGHT", GAP, 0)
    else
        button:SetPoint("LEFT")
    end
    button:Show()
end

local function UpdateToggle(switch, previous, hasOtherGroup)
    switch.toggle:SetShown(hasOtherGroup)
    if not hasOtherGroup then
        return
    end
    local showingOthers = ns.ProfessionGroups.IsShowingOthers()
    switch.toggle:SetText(showingOthers and L.MY_PROFESSIONS or L.OTHER_PROFESSIONS)
    FitWidth(switch.toggle)
    switch.toggle:ClearAllPoints()
    switch.toggle:SetPoint("LEFT", previous or switch, previous and "RIGHT" or "LEFT", previous and 16 or 0, 0)
end

function ns.UI.ProfessionSwitch.Update(switch, selectedSkillLine)
    local visible, hasOtherGroup = ns.ProfessionGroups.Visible()
    for _, button in pairs(switch.buttons) do
        button:Hide()
    end
    local previous
    for _, skillLine in ipairs(visible) do
        local button = switch.buttons[skillLine]
        Place(button, previous)
        UI.SetSelected(button, skillLine == selectedSkillLine)
        previous = button
    end
    UpdateToggle(switch, previous, hasOtherGroup)
end
