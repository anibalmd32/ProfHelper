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

function ns.RouteProgress.Evaluate(steps, skill)
    local entries = {}
    for index, step in ipairs(steps) do
        entries[index] = {
            step = step,
            status = Status(step, skill),
            remainingCrafts = RemainingCrafts(step, skill),
        }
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
