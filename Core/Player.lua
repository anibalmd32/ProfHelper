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

local function ReadSkillLine(skillLine)
    local info = C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID and C_SkillInfo.GetSkillLineInfoByID(skillLine)
    local rank, maxRank = info and tonumber(info.rank) or 0, info and tonumber(info.maxRank) or 0
    if maxRank == 0 then
        return nil
    end
    local definition = ns.Professions[skillLine]
    return { name = info.name or definition.fallbackName, icon = definition.icon, rank = rank, maxRank = maxRank, skillLine = skillLine }
end

local function ScanProfessionSlots(scanned)
    local slots = { GetProfessions() }
    for index = 1, select("#", GetProfessions()) do
        local profession = slots[index] and ReadProfession(slots[index])
        if profession then
            scanned[profession.skillLine] = profession
        end
    end
end

local function ScanProfessions()
    local scanned = {}
    ScanProfessionSlots(scanned)
    for skillLine in pairs(ns.Professions) do
        scanned[skillLine] = scanned[skillLine] or ReadSkillLine(skillLine)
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
