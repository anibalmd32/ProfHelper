local _, ns = ...

ns.SourceAdvisor = {}

local MINING = 186

local function GatherSource(gather, catalog, ranks)
    local ore = gather.fromOre and catalog[gather.fromOre].gather or gather
    local rank = ranks[gather.skill]
    local minSkill = ore.minSkill or 1
    return {
        kind = "gather",
        skill = gather.skill,
        minSkill = minSkill,
        zones = ore.zones,
        mobLevels = gather.mobLevels,
        fromOre = gather.fromOre,
        hasProfession = rank ~= nil,
        available = rank ~= nil and (gather.mobLevels ~= nil or rank >= minSkill),
    }
end

local function SmeltSource(smelt, ranks)
    local rank = ranks[MINING]
    return {
        kind = "smelt",
        skill = MINING,
        minSkill = smelt.minSkill,
        reagents = smelt.reagents,
        yield = smelt.yield,
        hasProfession = rank ~= nil,
        available = rank ~= nil and rank >= smelt.minSkill,
    }
end

local function OptionalSources(definition, catalog, ranks)
    local sources = {}
    if definition.craft then
        table.insert(sources, { kind = "craft", reagents = definition.craft.reagents, available = true })
    end
    if definition.smelt then
        table.insert(sources, SmeltSource(definition.smelt, ranks))
    end
    if definition.gather then
        table.insert(sources, GatherSource(definition.gather, catalog, ranks))
    end
    if definition.byproductOf then
        table.insert(sources, { kind = "byproduct", ores = definition.byproductOf, available = ranks[MINING] ~= nil })
    end
    if definition.drop then
        table.insert(sources, { kind = "drop", mobLevels = definition.drop.mobLevels, available = true })
    end
    if definition.noteKey then
        table.insert(sources, { kind = "note", noteKey = definition.noteKey, available = true })
    end
    return sources
end

function ns.SourceAdvisor.Describe(itemID, catalog, ranks)
    local definition = catalog[itemID] or {}
    if definition.vendor then
        return { { kind = "vendor", available = true } }
    end
    local sources = OptionalSources(definition, catalog, ranks)
    table.insert(sources, { kind = "auction", available = true })
    return sources
end

function ns.SourceAdvisor.IsFarmable(itemID, catalog, ranks)
    for _, source in ipairs(ns.SourceAdvisor.Describe(itemID, catalog, ranks)) do
        local farmKind = source.kind == "gather" or source.kind == "smelt"
        if farmKind and source.available then
            return true
        end
    end
    return false
end
