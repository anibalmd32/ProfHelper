local _, ns = ...

ns.RouteProgress = {}

local function RemainingFraction(step, skill)
    if skill >= step.to then
        return 0
    end
    if skill <= step.from then
        return 1
    end
    return (step.to - skill) / (step.to - step.from)
end

local function Status(step, skill)
    if skill >= step.to then
        return "done"
    end
    if skill >= step.from then
        return "current"
    end
    return "pending"
end

local function RemainingCrafts(step, skill)
    if not step.crafts then
        return nil
    end
    return math.ceil(step.crafts * RemainingFraction(step, skill))
end

local function MilestoneEntry(step, skill, maxSkill)
    local isDone = maxSkill >= step.unlocksCap
    local status = isDone and "done" or (skill >= step.from and "current" or "pending")
    return { step = step, status = status, remainingCrafts = isDone and 0 or step.crafts }
end

local function StepEntry(step, skill)
    return { step = step, status = Status(step, skill), remainingCrafts = RemainingCrafts(step, skill) }
end

function ns.RouteProgress.Evaluate(steps, skill, maxSkill)
    local entries = {}
    for index, step in ipairs(steps) do
        entries[index] = step.unlocksCap and MilestoneEntry(step, skill, maxSkill or 0) or StepEntry(step, skill)
    end
    return entries
end

function ns.RouteProgress.Current(entries)
    for _, entry in ipairs(entries) do
        if entry.status == "current" then
            return entry
        end
    end
    return nil
end
