local _, ns = ...

ns.RouteSections = {}

local function RankIndexFor(ranks, skill)
    for index, rank in ipairs(ranks) do
        if skill < rank.cap then
            return index
        end
    end
    return #ranks
end

local function Section(model, ranks, index)
    local rank = ranks[index]
    local nextRank = ranks[index + 1]
    local from = index == 1 and 1 or ranks[index - 1].cap
    local teachers = nextRank and ns.TrainingAdvisor.Trainers(model.places, nextRank.key, ns.Player.Faction()) or {}
    return {
        kind = "section",
        rank = rank,
        from = from,
        to = rank.cap,
        nextRank = nextRank,
        teachers = teachers,
        nextLearned = nextRank ~= nil and model.maxSkill >= nextRank.cap,
        isCurrent = model.skill >= from and model.skill < rank.cap,
    }
end

function ns.RouteSections.Build(model)
    local ranks = ns.Professions[model.skillLine].ranks or ns.TrainingRanks
    local items, sectionIndex, currentIndex = {}, 0, nil
    for _, entry in ipairs(model.entries) do
        local index = RankIndexFor(ranks, entry.step.from)
        if index ~= sectionIndex then
            sectionIndex = index
            table.insert(items, Section(model, ranks, index))
        end
        table.insert(items, { kind = "step", entry = entry, model = model })
        if entry.status == "current" and not currentIndex then
            currentIndex = #items
        end
    end
    return items, currentIndex
end
