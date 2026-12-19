local _, ns = ...

ns.UI.MainFrame = {}

local UI = ns.UI
local L = ns.L
local FRAME_NAME = "ProfHelperFrame"
local TAB_LABELS = { L.TAB_ROUTE, L.TAB_SHOPPING, L.TAB_PLACES }

local frame

local function Settings()
    return ns.Database.Get().ui
end

local function CreateTabs(owner)
    owner.Tabs = {}
    for index, label in ipairs(TAB_LABELS) do
        local tab = CreateFrame("Button", FRAME_NAME .. "Tab" .. index, owner, "PanelTabButtonTemplate")
        tab:SetID(index)
        tab:SetText(label)
        PanelTemplates_TabResize(tab, 0)
        tab:SetScript("OnClick", function()
            ns.UI.MainFrame.SelectTab(index)
        end)
        local anchor = index == 1 and owner or owner.Tabs[index - 1]
        tab:SetPoint("TOPLEFT", anchor, index == 1 and "BOTTOMLEFT" or "TOPRIGHT", index == 1 and 12 or 4, index == 1 and 2 or 0)
        owner.Tabs[index] = tab
    end
    PanelTemplates_SetNumTabs(owner, #TAB_LABELS)
end

local function CreateProfessionSwitch(owner)
    owner.switches = {}
    local previous
    for _, skillLine in ipairs(ns.ProfessionOrder) do
        local button = UI.Button(owner, ns.Professions[skillLine].fallbackName, 110, function()
            Settings().selectedSkillLine = skillLine
            ns.UI.MainFrame.Refresh()
        end)
        button:SetPoint("TOPLEFT", previous or owner.header, previous and "TOPRIGHT" or "TOPLEFT", previous and 4 or 0, 0)
        owner.switches[skillLine] = button
        previous = button
    end
end

local function CreatePages(owner)
    local inset = CreateFrame("Frame", nil, owner, "InsetFrameTemplate")
    inset:SetPoint("TOPLEFT", owner.header, "BOTTOMLEFT", -56, -4)
    inset:SetPoint("BOTTOMRIGHT", -6, 6)
    owner.pages = {
        UI.RouteTab.Create(inset),
        UI.ShoppingTab.Create(inset),
        UI.PlacesTab.Create(inset),
    }
end

local function Create()
    frame = CreateFrame("Frame", FRAME_NAME, UIParent, "PortraitFrameTemplate")
    frame:SetSize(860, 580)
    frame:SetPoint("CENTER")
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    frame:SetTitle("ProfHelper")
    frame:Hide()
    table.insert(UISpecialFrames, FRAME_NAME)
    frame.header = UI.Header.Create(frame)
    frame.header:SetPoint("TOPLEFT", 62, -28)
    frame.header:SetPoint("TOPRIGHT", -6, -28)
    frame.header:SetHeight(126)
    CreateProfessionSwitch(frame)
    CreatePages(frame)
    CreateTabs(frame)
    frame:SetScript("OnShow", ns.UI.MainFrame.Refresh)
end

function ns.UI.MainFrame.SelectTab(index)
    Settings().selectedTab = index
    PanelTemplates_SetTab(frame, index)
    for pageIndex, page in ipairs(frame.pages) do
        page:SetShown(pageIndex == index)
    end
    ns.UI.MainFrame.Refresh()
end

function ns.UI.MainFrame.Refresh()
    if not (frame and frame:IsShown()) then
        return
    end
    local skillLine = Settings().selectedSkillLine
    local model = ns.Planner.Build(skillLine)
    frame:SetPortraitToAsset(model.icon)
    for switchSkillLine, button in pairs(frame.switches) do
        button:SetEnabled(switchSkillLine ~= skillLine)
    end
    UI.Header.Update(frame.header, model)
    local selected = Settings().selectedTab
    PanelTemplates_SetTab(frame, selected)
    for pageIndex, page in ipairs(frame.pages) do
        page:SetShown(pageIndex == selected)
    end
    frame.pages[selected]:Update(model)
    ns.Send("PLAN_BUILT", model)
end

function ns.UI.MainFrame.Open(tabIndex)
    if not frame then
        Create()
    end
    Settings().selectedTab = tabIndex
    frame:Show()
    ns.UI.MainFrame.SelectTab(tabIndex)
end

function ns.UI.MainFrame.Toggle()
    if not frame then
        Create()
    end
    frame:SetShown(not frame:IsShown())
end
