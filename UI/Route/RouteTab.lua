local _, ns = ...

ns.UI.RouteTab = {}

local UI = ns.UI
local L = ns.L
local ROW_HEIGHT = 44
local SECTION_HEIGHT = 30

local function ActionLabel(model)
    if not ns.Crafter.IsProfessionOpen(model.skillLine) then
        return L.OPEN_PROFESSION
    end
    return model.kind == "gather" and L.SMELT or L.CRAFT
end

local function TitleText(entry, model)
    local step = entry.step
    local title = UI.StepTitle(step)
    if model.kind == "gather" or step.titleKey then
        return entry.status == "done" and (title .. " · " .. L.STEP_DONE) or title
    end
    if entry.status == "done" then
        return title .. " · " .. L.STEP_DONE
    end
    local tag = UI.RouteRow.RecipeTag(entry)
    return tag and (title .. " · " .. tag) or title
end

local function BindCost(row, entry, model)
    local isCraft = model.kind == "craft"
    local pending = entry.status ~= "done"
    local showCrafts = isCraft and pending and not entry.step.unlocksCap
    row.crafts:SetText(showCrafts and string.format(L.CRAFTS_LEFT, entry.remainingCrafts) or "")
    row.cost:SetText(isCraft and pending and UI.Money(entry.cost, entry.costKnown) or "")
end

local function BindAction(row, entry, model)
    local canAct = entry.status ~= "done" and model.hasProfession and entry.step.itemID ~= nil
    row.action:SetShown(canAct)
    row.action:SetText(ActionLabel(model))
    row.OnAction = function()
        ns.Crafter.Craft(model.skillLine, entry.step.itemID, entry.remainingCrafts or math.huge)
    end
end

local function BindTitle(row, entry, model)
    local detail = model.kind == "gather" and UI.RouteRow.GatherDetail(entry) or UI.RouteRow.CraftDetail(entry)
    row.title:SetText(TitleText(entry, model))
    row.detail:SetText(detail)
end

local function BindSection(row, section)
    UI.RouteRow.SetStepShown(row, false)
    UI.RouteSection.SetShown(row, true)
    row.tooltipOverride = row.showSectionTooltip
    UI.RouteSection.Bind(row, section)
end

local function BindStep(row, data)
    UI.RouteSection.SetShown(row, false)
    UI.RouteRow.SetStepShown(row, true)
    row.tooltipOverride = nil
    local entry, model = data.entry, data.model
    local step = entry.step
    local iconItemID = UI.StepIconItem(step)
    row.itemID = iconItemID
    row.icon:SetTexture(ns.ItemInfo.Icon(iconItemID))
    row.range:SetText(step.from .. "–" .. step.to)
    BindTitle(row, entry, model)
    BindCost(row, entry, model)
    BindAction(row, entry, model)
    UI.SetRowEmphasis(row, entry.status == "current" and UI.Colors.current or nil)
    row:SetAlpha(entry.status == "done" and 0.45 or 1)
end

local function BindRow(row, data)
    if data.kind == "section" then
        BindSection(row, data)
    else
        BindStep(row, data)
    end
end

local function RowExtent(data)
    return data.kind == "section" and SECTION_HEIGHT or ROW_HEIGHT
end

function ns.UI.RouteTab.Create(parent)
    local tab = CreateFrame("Frame", nil, parent)
    tab:SetAllPoints()
    tab.list = UI.CreateScrollList(tab, ROW_HEIGHT, UI.RouteRow.Build, BindRow, RowExtent)
    function tab:Update(model)
        local items, currentIndex = ns.RouteSections.Build(model)
        self.list:SetItems(items)
        if currentIndex and self.scrolledFor ~= model.skillLine then
            self.list.box:ScrollToElementDataIndex(currentIndex, ScrollBoxConstants.AlignCenter)
            self.scrolledFor = model.skillLine
        end
    end
    return tab
end
