local _, ns = ...

ns.TeacherOrder = {}

local RANK_ORDER = { APPRENTICE = 1, BASIC = 2, JOURNEYMAN = 2, EXPERT = 3, ARTISAN = 4, ALL = 5 }
local TEACHING_KINDS = { trainer = true, book = true, quest = true }

local function FactionTeachers(model, faction)
    local teachers = {}
    for _, place in ipairs(model.places) do
        if TEACHING_KINDS[place.kind] and ns.TrainingAdvisor.MatchesFaction(place, faction) then
            table.insert(teachers, place)
        end
    end
    return teachers
end

local function DataOrder(places)
    local order = {}
    for index, place in ipairs(places) do
        order[place] = index
    end
    return order
end

local function OtherTeachers(model, faction, needed)
    local isNeeded = {}
    for _, place in ipairs(needed) do
        isNeeded[place] = true
    end
    local others = {}
    for _, place in ipairs(FactionTeachers(model, faction)) do
        if not isNeeded[place] then
            table.insert(others, place)
        end
    end
    local order = DataOrder(model.places)
    table.sort(others, function(left, right)
        if left.rank ~= right.rank then
            return RANK_ORDER[left.rank] > RANK_ORDER[right.rank]
        end
        return order[left] < order[right]
    end)
    return others
end

function ns.TeacherOrder.Sorted(model, faction)
    local neededRank = model.training and model.training.rank.key
    local needed = neededRank and ns.TrainingAdvisor.Trainers(model.places, neededRank, faction) or {}
    local teachers = {}
    for _, place in ipairs(needed) do
        table.insert(teachers, place)
    end
    for _, place in ipairs(OtherTeachers(model, faction, needed)) do
        table.insert(teachers, place)
    end
    return teachers
end
