local _, ns = ...

ns.Player = {}

local professionsBySkillLine = {}

local function ReadProfession(slot)
    local name, icon, rank, maxRank, _, _, skillLine = GetProfessionInfo(slot)
    if not skillLine then
        return nil
    end
    return { name = name, icon = icon, rank = rank or 0, maxRank = maxRank or 0, skillLine = skillLine }
end

local function ScanProfessions()
    local scanned = {}
    local primary, secondary = GetProfessions()
    for _, slot in ipairs({ primary, secondary }) do
        local profession = slot and ReadProfession(slot)
        if profession then
            scanned[profession.skillLine] = profession
        end
    end
    return scanned
end

function ns.Player.Key()
    return UnitGUID("player") or UnitName("player") or "unknown"
end

function ns.Player.Faction()
    return UnitFactionGroup("player") or "Neutral"
end

function ns.Player.Profession(skillLine)
    return professionsBySkillLine[skillLine]
end

function ns.Player.SkillRanks()
    local ranks = {}
    for skillLine, profession in pairs(professionsBySkillLine) do
        ranks[skillLine] = profession.rank
    end
    return ranks
end

function ns.Player.Refresh()
    professionsBySkillLine = ScanProfessions()
    ns.Database.Character(ns.Player.Key()).professions = professionsBySkillLine
    ns.Send("PROFESSIONS_CHANGED")
end

ns.On("PLAYER_LOGIN", ns.Player.Refresh)
ns.On("SKILL_LINES_CHANGED", ns.Player.Refresh)
ns.On("TRADE_SKILL_LIST_UPDATE", ns.Player.Refresh)
