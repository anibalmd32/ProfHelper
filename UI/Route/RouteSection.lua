local _, ns = ...

ns.UI.RouteSection = {}

local UI = ns.UI
local L = ns.L
local MAX_TOOLTIP_TEACHERS = 6

local function TeacherLabel(place)
    return place.name .. " · " .. ns.Waypoints.ZoneName(place.zone)
end

local function NextRankText(section)
    if not section.nextRank then
        return UI.Colorize(UI.Colors.muted, L.SECTION_MAX_RANK)
    end
    local rankName = L["RANK_" .. section.nextRank.key]
    if section.nextLearned then
        return UI.Colorize(UI.Colors.ready, string.format(L.SECTION_NEXT_LEARNED, rankName))
    end
    local teacher = section.teachers[1]
    if not teacher then
        return string.format(L.SECTION_NEXT_UNKNOWN, rankName)
    end
    return string.format(L.SECTION_NEXT, rankName, TeacherLabel(teacher))
end

local function ShowTooltip(row)
    local section = row.section
    GameTooltip:SetOwner(row, "ANCHOR_CURSOR")
    GameTooltip:AddLine(string.format(L.SECTION_TITLE, L["RANK_" .. section.rank.key], section.from, section.to))
    if section.nextRank and not section.nextLearned then
        GameTooltip:AddLine(string.format(L.SECTION_TEACHERS, L["RANK_" .. section.nextRank.key]), 1, 1, 1)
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
    row.sectionNext:SetText(NextRankText(section))
    local teacher = section.teachers[1]
    local canMark = section.nextRank ~= nil and not section.nextLearned and teacher ~= nil and teacher.x ~= nil
    row.sectionMark:SetShown(canMark)
    UI.SetRowEmphasis(row, section.isCurrent and UI.Colors.current or UI.Colors.done)
    row:SetAlpha(1)
end
