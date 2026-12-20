local _, ns = ...

ns.UI.SourceText = {}

local UI = ns.UI
local L = ns.L

local FALLBACK_PROFESSION_NAMES = {
    [164] = "Herrería",
    [182] = "Herboristería",
    [186] = "Minería",
    [356] = "Pesca",
    [393] = "Desuello",
}

local function ProfessionName(skillLine)
    local name = C_TradeSkillUI.GetTradeSkillDisplayName and C_TradeSkillUI.GetTradeSkillDisplayName(skillLine)
    return name or FALLBACK_PROFESSION_NAMES[skillLine] or tostring(skillLine)
end

local function ReagentOres(reagents)
    local itemIDs = {}
    for _, reagent in ipairs(reagents) do
        table.insert(itemIDs, reagent[1])
    end
    return UI.ItemNames(itemIDs)
end

local function GatherText(source)
    if not source.hasProfession then
        return string.format(L.SOURCE_GATHER_NO_PROF, ProfessionName(source.skill))
    end
    if source.mobLevels then
        return string.format(L.SOURCE_SKIN, source.mobLevels)
    end
    if not source.available then
        return string.format(L.SOURCE_GATHER_LOW, source.minSkill, ProfessionName(source.skill))
    end
    if not source.zones or #source.zones == 0 then
        return string.format(L.SOURCE_GATHER_READY_ANYWHERE, ProfessionName(source.skill))
    end
    return string.format(L.SOURCE_GATHER_READY, UI.ZoneNames(source.zones))
end

local function SmeltText(source)
    if not source.hasProfession then
        return nil
    end
    if not source.available then
        return string.format(L.SOURCE_SMELT_LOW, source.minSkill)
    end
    return string.format(L.SOURCE_SMELT_READY, ReagentOres(source.reagents))
end

local FORMATTERS = {
    vendor = function()
        return L.SOURCE_VENDOR
    end,
    craft = function()
        return L.SOURCE_CRAFT
    end,
    gather = GatherText,
    smelt = SmeltText,
    byproduct = function(source)
        return string.format(L.SOURCE_BYPRODUCT, UI.ItemNames(source.ores))
    end,
    drop = function(source)
        return string.format(L.SOURCE_DROP, source.mobLevels)
    end,
    note = function(source)
        return L[source.noteKey]
    end,
    auction = function()
        return L.SOURCE_AUCTION
    end,
}

local function Describe(source)
    local text = FORMATTERS[source.kind](source)
    local isNeutral = source.kind == "auction" or source.kind == "vendor" or source.kind == "drop"
    if text and source.available and not isNeutral then
        return UI.Colorize(UI.Colors.ready, text)
    end
    return text
end

function ns.UI.SourceText.For(sources)
    local parts = {}
    for _, source in ipairs(sources) do
        local text = Describe(source)
        if text then
            table.insert(parts, text)
        end
    end
    return table.concat(parts, " · ")
end
