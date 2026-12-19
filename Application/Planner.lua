local _, ns = ...

ns.Planner = {}

local function EffectiveStep(step)
    local recipe = step.itemID and ns.RecipeBook.ForItem(step.itemID)
    if not (step.reagents and recipe and #recipe.reagents > 0) then
        return step
    end
    local effective = CopyTable(step)
    effective.reagents = recipe.reagents
    return effective
end

local function EffectiveSteps(steps)
    local effective = {}
    for index, step in ipairs(steps) do
        effective[index] = EffectiveStep(step)
    end
    return effective
end

local function DecorateEntries(entries)
    for _, entry in ipairs(entries) do
        entry.cost, entry.costKnown = ns.CostCalculator.StepCost(entry, ns.Items, ns.PriceBook.Cost)
        entry.known = entry.step.itemID and ns.RecipeBook.IsKnown(entry.step.itemID)
    end
end

local function DecorateLines(lines, ranks)
    for _, line in ipairs(lines) do
        line.sources = ns.SourceAdvisor.Describe(line.itemID, ns.Items, ranks)
        line.unitPrice, line.priceSource, line.scannedAt = ns.PriceBook.UnitPrice(line.itemID)
        line.missingCost = ns.PriceBook.Cost(line.itemID, line.missing)
    end
    table.sort(lines, function(left, right)
        if left.missingCost ~= right.missingCost then
            return left.missingCost > right.missingCost
        end
        return left.itemID < right.itemID
    end)
end

local function BuildTraining(skillLine, profession)
    local ranks = ns.Professions[skillLine].ranks or ns.TrainingRanks
    local advice = profession and ns.TrainingAdvisor.Advise(ranks, profession.rank, profession.maxRank)
    if advice then
        advice.trainers = ns.TrainingAdvisor.Trainers(ns.Places[skillLine], advice.rank.key, ns.Player.Faction())
    end
    return advice
end

local function Header(skillLine)
    local definition = ns.Professions[skillLine]
    local profession = ns.Player.Profession(skillLine)
    return {
        skillLine = skillLine,
        kind = definition.kind,
        name = profession and profession.name or definition.fallbackName,
        icon = profession and profession.icon or definition.icon,
        hasProfession = profession ~= nil,
        skill = profession and profession.rank or 0,
        maxSkill = profession and profession.maxRank or 0,
        training = BuildTraining(skillLine, profession),
    }
end

function ns.Planner.Build(skillLine)
    local model = Header(skillLine)
    local route = ns.RouteSelector.Selected(skillLine)
    local ranks = ns.Player.SkillRanks()
    model.routeSource = route.source
    model.entries = ns.RouteProgress.Evaluate(EffectiveSteps(route.steps), model.skill, model.maxSkill)
    model.current = ns.RouteProgress.Current(model.entries)
    DecorateEntries(model.entries)
    model.lines = ns.MaterialPlan.Build(model.entries, ns.Items, ns.Inventory.Count)
    DecorateLines(model.lines, ranks)
    model.totals = ns.CostCalculator.PlanTotals(model.lines, ns.PriceBook.Cost, function(itemID)
        return ns.SourceAdvisor.IsFarmable(itemID, ns.Items, ranks)
    end)
    model.places = ns.Places[skillLine] or {}
    return model
end
