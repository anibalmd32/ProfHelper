local _, ns = ...

ns.ProfessionGroups = {}

local function Settings()
    return ns.Database.Get().ui
end

local function Split()
    local owned, others = {}, {}
    for _, skillLine in ipairs(ns.ProfessionOrder) do
        table.insert(ns.Player.Profession(skillLine) and owned or others, skillLine)
    end
    return owned, others
end

function ns.ProfessionGroups.Owned()
    local owned = Split()
    return owned
end

function ns.ProfessionGroups.IsShowingOthers()
    local owned = Split()
    return #owned == 0 or Settings().showOtherProfessions == true
end

function ns.ProfessionGroups.Visible()
    local owned, others = Split()
    if ns.ProfessionGroups.IsShowingOthers() then
        return others, #owned > 0
    end
    return owned, #others > 0
end

function ns.ProfessionGroups.ToggleOthers()
    Settings().showOtherProfessions = not ns.ProfessionGroups.IsShowingOthers()
    local visible = ns.ProfessionGroups.Visible()
    Settings().selectedSkillLine = visible[1] or Settings().selectedSkillLine
end

function ns.ProfessionGroups.EnsureSelectionVisible()
    local visible = ns.ProfessionGroups.Visible()
    for _, skillLine in ipairs(visible) do
        if skillLine == Settings().selectedSkillLine then
            return
        end
    end
    Settings().selectedSkillLine = visible[1] or Settings().selectedSkillLine
end
