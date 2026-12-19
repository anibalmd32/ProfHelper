local _, ns = ...

ns.TrainingAdvisor = {}

local WARNING_MARGIN = 10

local function NextRank(ranks, maxSkill)
    for _, rank in ipairs(ranks) do
        if rank.cap > maxSkill then
            return rank
        end
    end
    return nil
end

function ns.TrainingAdvisor.Advise(ranks, skill, maxSkill)
    local rank = NextRank(ranks, maxSkill)
    if not rank or skill < maxSkill - WARNING_MARGIN then
        return nil
    end
    return {
        rank = rank,
        canLearnNow = skill >= rank.learnAt,
        blocked = skill >= maxSkill,
    }
end

local function MatchesFaction(place, faction)
    return place.faction == "Both" or place.faction == faction
end

local BASIC_RANKS = { APPRENTICE = true, JOURNEYMAN = true }
local TEACHING_KINDS = { trainer = true, book = true, quest = true }

local function TeachesRank(place, rankKey)
    if place.rank == "ALL" or place.rank == rankKey then
        return true
    end
    return place.rank == "BASIC" and BASIC_RANKS[rankKey] == true
end

function ns.TrainingAdvisor.Trainers(places, rankKey, faction)
    local trainers = {}
    for _, place in ipairs(places or {}) do
        if TEACHING_KINDS[place.kind] and MatchesFaction(place, faction) and TeachesRank(place, rankKey) then
            table.insert(trainers, place)
        end
    end
    return trainers
end

ns.TrainingAdvisor.MatchesFaction = MatchesFaction
ns.TrainingAdvisor.TeachesRank = TeachesRank
