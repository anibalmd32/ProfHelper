local _, ns = ...

ns.UI.RouteSection = {}

local UI = ns.UI
local L = ns.L
local MAX_TOOLTIP_TEACHERS = 6

local function TeacherLabel(place)
    return place.name .. " · " .. ns.Waypoints.ZoneName(place.zone)
end

local function RankText(section)
    local rankName = L["RANK_" .. section.rank.key]
    if section.learned then
        return UI.Colorize(UI.Colors.ready, string.format(L.SECTION_LEARNED, rankName))
    end
    local teacher = section.teachers[1]
    if not teacher then
        return string.format(L.SECTION_LEARN_UNKNOWN, rankName)
    end
    local text = string.format(L.SECTION_LEARN_WITH, rankName, TeacherLabel(teacher))
    return section.isCurrent and UI.Colorize(UI.Colors.warning, text) or text
end

local function ShowTooltip(row)
    local section = row.section
    local rankName = L["RANK_" .. section.rank.key]
    GameTooltip:SetOwner(row, "ANCHOR_CURSOR")
    GameTooltip:AddLine(string.format(L.SECTION_TITLE, rankName, section.from, section.to))
    if not section.learned then
        GameTooltip:AddLine(string.format(L.SECTION_TEACHERS, rankName), 1, 1, 1)
        for index = 1, math.min(#section.teachers, MAX_TOOLTIP_TEACHERS) do
            GameTooltip:AddLine(TeacherLabel(section.teachers[index]), 0.8, 0.8, 0.8)
        end
    end
    GameTooltip:Show()
end

function ns.UI.RouteSection.Build(row)
    row.sectionTitle = UI.Text(row, "GameFontNormalLarge")
    row.sectionTitle:SetPoint("LEFT", 10, 0)
    row.sectionMark = UI.Button(row, L.MARK, 74, function()
        ns.Waypoints.Set(row.section.teachers[1])
    end)
    row.sectionMark:SetPoint("RIGHT", -6, 0)
    row.sectionNext = UI.Text(row, "GameFontHighlight", "RIGHT")
    row.sectionNext:SetPoint("RIGHT", row.sectionMark, "LEFT", -10, 0)
    row.sectionNext:SetPoint("LEFT", row.sectionTitle, "RIGHT", 16, 0)
    row.showSectionTooltip = ShowTooltip
end

function ns.UI.RouteSection.SetShown(row, isShown)
    row.sectionTitle:SetShown(isShown)
    row.sectionNext:SetShown(isShown)
    row.sectionMark:SetShown(isShown)
end

function ns.UI.RouteSection.Bind(row, section)
    row.section = section
    row.sectionTitle:SetText(string.format(L.SECTION_TITLE, L["RANK_" .. section.rank.key], section.from, section.to))
    row.sectionNext:SetText(RankText(section))
    local teacher = section.teachers[1]
    row.sectionMark:SetShown(not section.learned and ns.Waypoints.CanLocate(teacher))
    if teacher then
        row.sectionMark:SetText(ns.Waypoints.ActionLabel(teacher))
    end
    local currentColor = section.learned and UI.Colors.current or UI.Colors.warning
    UI.SetRowEmphasis(row, section.isCurrent and currentColor or UI.Colors.done)
    row:SetAlpha(1)
end
