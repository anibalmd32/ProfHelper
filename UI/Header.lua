local _, ns = ...

ns.UI.Header = {}

local UI = ns.UI
local L = ns.L

local function CreateSkillBar(header)
    local bar = CreateFrame("StatusBar", nil, header)
    bar:SetSize(280, 14)
    bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
    bar:SetStatusBarColor(0.0, 0.55, 0.15)
    local background = bar:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints()
    background:SetColorTexture(0, 0, 0, 0.5)
    bar.value = UI.Text(bar, "GameFontHighlightSmall", "CENTER")
    bar.value:SetPoint("CENTER")
    return bar
end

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
    header.skillBar = CreateSkillBar(header)
    header.skillBar:SetPoint("TOPLEFT", header.title, "BOTTOMLEFT", 0, -8)
    CreateCostBlock(header)
    CreateBanner(header)
    return header
end

local function TrainingText(training, maxSkill)
    local rankName = L["RANK_" .. training.rank.key]
    if not training.canLearnNow then
        return string.format(L.TRAINING_LOCKED, rankName, training.rank.learnAt)
    end
    local text = string.format(L.TRAINING_NEEDED, rankName, maxSkill)
    local trainer = training.trainers[1]
    if trainer then
        text = text .. " " .. string.format(L.TRAINING_AT, trainer.name, ns.Waypoints.ZoneName(trainer.zone))
    end
    return text
end

local function BannerFor(model)
    if not model.hasProfession then
        return UI.Colorize(UI.Colors.muted, L.NOT_LEARNED), nil
    end
    if model.training then
        local color = model.training.blocked and UI.Colors.warning or UI.Colors.current
        return UI.Colorize(color, TrainingText(model.training, model.maxSkill)), model.training.trainers[1]
    end
    if model.totals.unknownPrices > 0 then
        return UI.Colorize(UI.Colors.muted, string.format(L.PRICES_MISSING, model.totals.unknownPrices)), nil
    end
    return UI.Colorize(UI.Colors.muted, string.format(L.ROUTE_SOURCE, model.routeSource)), nil
end

function ns.UI.Header.Update(header, model)
    header.title:SetText(model.name)
    local cap = math.max(model.maxSkill, 1)
    header.skillBar:SetMinMaxValues(0, cap)
    header.skillBar:SetValue(model.skill)
    header.skillBar.value:SetText(string.format(L.SKILL_FORMAT, model.skill, model.maxSkill))
    local isCraft = model.kind == "craft"
    header.costLabel:SetShown(isCraft)
    header.cost:SetText(isCraft and UI.Money(model.totals.missing) or "")
    header.buyAll:SetText(isCraft and string.format(L.ROUTE_BUY_ALL, UI.Money(model.totals.buyAll)) or "")
    header.ifFarming:SetText(isCraft and string.format(L.ROUTE_IF_FARMING, UI.Money(model.totals.missingIfFarming)) or "")
    local bannerText, place = BannerFor(model)
    header.banner:SetText(bannerText)
    header.bannerPlace = place
    header.bannerAction:SetShown(place ~= nil)
end
