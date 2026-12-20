local _, ns = ...

ns.UI.Header = {}

local UI = ns.UI
local L = ns.L

local function CreateCostBlock(header)
    header.costLabel = UI.Text(header, "GameFontNormalSmall", "RIGHT")
    header.costLabel:SetPoint("TOPRIGHT", -16, -30)
    header.costLabel:SetText(L.LEFT_TO_BUY)
    header.cost = UI.Text(header, "GameFontHighlightLarge", "RIGHT")
    header.cost:SetPoint("TOPRIGHT", header.costLabel, "BOTTOMRIGHT", 0, -4)
    header.buyAll = UI.Text(header, "GameFontHighlightSmall", "RIGHT")
    header.buyAll:SetPoint("TOPRIGHT", header.cost, "BOTTOMRIGHT", 0, -6)
    header.ifFarming = UI.Text(header, "GameFontHighlightSmall", "RIGHT")
    header.ifFarming:SetPoint("TOPRIGHT", header.buyAll, "BOTTOMRIGHT", 0, -3)
end

local function CreateBanner(header)
    header.banner = UI.Text(header, "GameFontNormal")
    header.banner:SetPoint("BOTTOMLEFT", 4, 6)
    header.banner:SetPoint("RIGHT", -100, 0)
    header.bannerAction = UI.Button(header, L.MARK, 80, function()
        ns.Waypoints.Set(header.bannerPlace)
    end)
    header.bannerAction:SetPoint("BOTTOMRIGHT", -16, 2)
end

function ns.UI.Header.Create(parent)
    local header = CreateFrame("Frame", nil, parent)
    header.title = UI.Text(header, "GameFontNormalLarge")
    header.title:SetPoint("TOPLEFT", 4, -34)
    header.skillBar = UI.SkillBar.Create(header)
    header.skillBar:SetPoint("TOPLEFT", header.title, "BOTTOMLEFT", 4, -12)
    header.routeSwitch = UI.RouteVariantSwitch.Create(header)
    header.routeSwitch:SetPoint("TOPLEFT", header.skillBar, "BOTTOMLEFT", -4, -10)
    CreateCostBlock(header)
    CreateBanner(header)
    return header
end

local function TrainingText(training, maxSkill, skillLine)
    local rankName = L["RANK_" .. training.rank.key]
    if not training.canLearnNow then
        return string.format(L.TRAINING_LOCKED, rankName, training.rank.learnAt)
    end
    local text = string.format(L.TRAINING_NEEDED, rankName, maxSkill)
    local trainer = training.trainers[1]
    if trainer then
        text = text .. " " .. UI.TeacherText.Phrase(trainer, training.rank.key, skillLine)
    end
    return text
end

local function BannerFor(model)
    if not model.hasProfession then
        return UI.Colorize(UI.Colors.muted, L.NOT_LEARNED), nil
    end
    if model.training then
        local color = model.training.blocked and UI.Colors.warning or UI.Colors.current
        return UI.Colorize(color, TrainingText(model.training, model.maxSkill, model.skillLine)), model.training.trainers[1]
    end
    if model.totals.unknownPrices > 0 then
        return UI.Colorize(UI.Colors.muted, string.format(L.PRICES_MISSING, model.totals.unknownPrices)), nil
    end
    return UI.Colorize(UI.Colors.muted, string.format(L.ROUTE_SOURCE, model.routeSource)), nil
end

function ns.UI.Header.Update(header, model)
    header.title:SetText(model.name)
    UI.SkillBar.Update(header.skillBar, model.skill, model.maxSkill)
    UI.RouteVariantSwitch.Update(header.routeSwitch, model.skillLine)
    local isCraft = model.kind == "craft"
    header.costLabel:SetShown(isCraft)
    header.cost:SetText(isCraft and UI.Money(model.totals.missing) or "")
    header.buyAll:SetText(isCraft and string.format(L.ROUTE_BUY_ALL, UI.Money(model.totals.buyAll)) or "")
    header.ifFarming:SetText(isCraft and string.format(L.ROUTE_IF_FARMING, UI.Money(model.totals.missingIfFarming)) or "")
    local bannerText, place = BannerFor(model)
    header.banner:SetText(bannerText)
    header.bannerPlace = place
    header.bannerAction:SetShown(ns.Waypoints.CanLocate(place))
    if place then
        header.bannerAction:SetText(ns.Waypoints.ActionLabel(place))
    end
end
