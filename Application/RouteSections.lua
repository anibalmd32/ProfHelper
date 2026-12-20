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
    local from = index == 1 and 1 or ranks[index - 1].cap
    return {
        kind = "section",
        skillLine = model.skillLine,
        rank = rank,
        from = from,
        to = rank.cap,
        teachers = ns.TrainingAdvisor.Trainers(model.places, rank.key, ns.Player.Faction()),
        learned = model.hasProfession and model.maxSkill >= rank.cap,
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
