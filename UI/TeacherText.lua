local _, ns = ...

ns.UI.TeacherText = {}

local L = ns.L
local KIND_SUFFIX = { book = "TEACHER_KIND_BOOK", quest = "TEACHER_KIND_QUEST" }

local function Location(place)
    return place.name .. " · " .. ns.Waypoints.ZoneName(place.zone)
end

local function BookName(skillLine)
    local bookID = skillLine and ns.RankBookFor(skillLine)
    return bookID and ns.ItemInfo.Name(bookID) or nil
end

function ns.UI.TeacherText.Phrase(place, rankKey, skillLine)
    local rankName = L["RANK_" .. rankKey]
    if place.kind == "book" then
        local bookName = BookName(skillLine)
        if bookName then
            return string.format(L.TEACH_BOOK_NAMED, bookName, Location(place))
        end
        return string.format(L.TEACH_BOOK, rankName, Location(place))
    end
    if place.kind == "quest" then
        return string.format(L.TEACH_QUEST, rankName, Location(place))
    end
    return string.format(L.TEACH_TRAINER, rankName, Location(place))
end

function ns.UI.TeacherText.ListEntry(place)
    local suffixKey = KIND_SUFFIX[place.kind]
    return suffixKey and (Location(place) .. " · " .. L[suffixKey]) or Location(place)
end
