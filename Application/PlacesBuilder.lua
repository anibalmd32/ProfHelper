local _, ns = ...

ns.PlacesBuilder = {}

local RANK_ORDER = { APPRENTICE = 1, BASIC = 2, JOURNEYMAN = 2, EXPERT = 3, ARTISAN = 4, ALL = 5 }
local TEACHING_KINDS = { trainer = true, book = true, quest = true }

local function FactionPlaces(model, kinds, faction)
    local places = {}
    for _, place in ipairs(model.places) do
        if kinds[place.kind] and ns.TrainingAdvisor.MatchesFaction(place, faction) then
            table.insert(places, place)
        end
    end
    return places
end

local function SortedTeachers(model, faction)
    local teachers = FactionPlaces(model, TEACHING_KINDS, faction)
    local neededRank = model.training and model.training.rank.key
    local function IsNeeded(place)
        return neededRank ~= nil and ns.TrainingAdvisor.TeachesRank(place, neededRank)
    end
    table.sort(teachers, function(left, right)
        if IsNeeded(left) ~= IsNeeded(right) then
            return IsNeeded(left)
        end
        if left.rank ~= right.rank then
            return RANK_ORDER[left.rank] > RANK_ORDER[right.rank]
        end
        return left.name < right.name
    end)
    return teachers
end

local function LearnedVendors(model)
    local vendors = {}
    for _, line in ipairs(model.lines) do
        local learned = ns.Database.Get().vendors[line.itemID]
        if learned and learned.mapID then
            table.insert(vendors, { kind = "vendor", name = learned.npc or "?", mapID = learned.mapID, x = learned.x, y = learned.y, sells = line.itemID })
        end
    end
    return vendors
end

local function GatheredFrom(itemID)
    local definition = ns.Items[itemID] or {}
    if definition.smelt then
        local ores = {}
        for _, reagent in ipairs(definition.smelt.reagents) do
            table.insert(ores, reagent[1])
        end
        return ores
    end
    return definition.gather and { itemID } or {}
end

local function CurrentGathers(step)
    if step.gathers then
        return step.gathers
    end
    local gathers = {}
    for _, reagent in ipairs(step.reagents or {}) do
        for _, itemID in ipairs(GatheredFrom(reagent[1])) do
            table.insert(gathers, itemID)
        end
    end
    return gathers
end

local function ItemZones(itemID)
    local gather = ns.Items[itemID].gather
    local source = gather.fromOre and ns.Items[gather.fromOre].gather or gather
    return source.zones or {}
end

local function ZonesFor(step, itemID, faction)
    if step.zones then
        return step.zones[faction] or step.zones.Both or {}
    end
    return ItemZones(itemID)
end

local function AddZone(zones, zoneKey, itemID, skill)
    zones[zoneKey] = zones[zoneKey] or { kind = "zone", zone = zoneKey, skill = skill, items = {}, seen = {} }
    if not zones[zoneKey].seen[itemID] then
        zones[zoneKey].seen[itemID] = true
        table.insert(zones[zoneKey].items, itemID)
    end
end

local function FarmZones(model, faction)
    local step = model.current and model.current.step
    local zones = {}
    for _, itemID in ipairs(step and CurrentGathers(step) or {}) do
        local skill = ns.Items[itemID].gather.skill
        if ns.Player.Profession(skill) then
            for _, zoneKey in ipairs(ZonesFor(step, itemID, faction)) do
                AddZone(zones, zoneKey, itemID, skill)
            end
        end
    end
    local list = {}
    for _, zone in pairs(zones) do
        table.insert(list, zone)
    end
    table.sort(list, function(left, right)
        if #left.items ~= #right.items then
            return #left.items > #right.items
        end
        return left.zone < right.zone
    end)
    return list
end

local function UsesVendorGoods(model)
    for _, line in ipairs(model.lines) do
        local definition = ns.Items[line.itemID]
        if definition and definition.vendor then
            return true
        end
    end
    return false
end

local function Append(target, source)
    for _, item in ipairs(source) do
        table.insert(target, item)
    end
end

function ns.PlacesBuilder.Build(model)
    local faction = ns.Player.Faction()
    local rows = {}
    Append(rows, SortedTeachers(model, faction))
    Append(rows, FactionPlaces(model, { forge = true }, faction))
    local vendors = LearnedVendors(model)
    Append(rows, vendors)
    if #vendors == 0 and UsesVendorGoods(model) then
        table.insert(rows, { kind = "hint" })
    end
    Append(rows, FarmZones(model, faction))
    return rows
end

ns.PlacesBuilder.ZonesFor = ZonesFor
