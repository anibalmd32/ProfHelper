local _, ns = ...

ns.PlacesBuilder = {}

local RANK_ORDER = { APPRENTICE = 1, JOURNEYMAN = 2, EXPERT = 3, ARTISAN = 4, ALL = 5 }

local function FactionPlaces(model, kind, faction)
    local places = {}
    for _, place in ipairs(model.places) do
        if place.kind == kind and ns.TrainingAdvisor.MatchesFaction(place, faction) then
            table.insert(places, place)
        end
    end
    return places
end

local function SortedTrainers(model, faction)
    local trainers = FactionPlaces(model, "trainer", faction)
    local neededRank = model.training and model.training.rank.key
    local function IsNeeded(trainer)
        return neededRank ~= nil and (trainer.rank == neededRank or trainer.rank == "ALL")
    end
    table.sort(trainers, function(left, right)
        if IsNeeded(left) ~= IsNeeded(right) then
            return IsNeeded(left)
        end
        if left.rank ~= right.rank then
            return RANK_ORDER[left.rank] > RANK_ORDER[right.rank]
        end
        return left.name < right.name
    end)
    return trainers
end

local function LearnedVendors(model)
    local vendors, seen = {}, {}
    for _, line in ipairs(model.lines) do
        local learned = ns.Database.Get().vendors[line.itemID]
        if learned and learned.mapID and not seen[line.itemID] then
            seen[line.itemID] = true
            table.insert(vendors, { kind = "vendor", name = learned.npc or "?", mapID = learned.mapID, x = learned.x, y = learned.y, sells = line.itemID })
        end
    end
    return vendors
end

local function CurrentOres(model)
    local step = model.current and model.current.step
    if not step then
        return {}
    end
    if step.ores then
        return step.ores
    end
    local ores = {}
    for _, reagent in ipairs(step.reagents or {}) do
        local smelt = ns.Items[reagent[1]] and ns.Items[reagent[1]].smelt
        for _, smeltReagent in ipairs(smelt and smelt.reagents or {}) do
            table.insert(ores, smeltReagent[1])
        end
    end
    return ores
end

local function FarmZones(model)
    local zones, seen = {}, {}
    if not ns.Player.Profession(ns.SkillLines.MINING) then
        return zones
    end
    for _, oreItemID in ipairs(CurrentOres(model)) do
        for _, zoneKey in ipairs(ns.Items[oreItemID].gather.zones) do
            zones[zoneKey] = zones[zoneKey] or { kind = "zone", zone = zoneKey, ores = {} }
            if not seen[zoneKey .. oreItemID] then
                seen[zoneKey .. oreItemID] = true
                table.insert(zones[zoneKey].ores, oreItemID)
            end
        end
    end
    local list = {}
    for _, zone in pairs(zones) do
        table.insert(list, zone)
    end
    table.sort(list, function(left, right)
        return #left.ores > #right.ores
    end)
    return list
end

local function Append(target, source)
    for _, item in ipairs(source) do
        table.insert(target, item)
    end
end

function ns.PlacesBuilder.Build(model)
    local faction = ns.Player.Faction()
    local rows = {}
    Append(rows, SortedTrainers(model, faction))
    Append(rows, FactionPlaces(model, "forge", faction))
    local vendors = LearnedVendors(model)
    Append(rows, vendors)
    if model.kind == "craft" and #vendors == 0 then
        table.insert(rows, { kind = "hint" })
    end
    Append(rows, FarmZones(model))
    return rows
end
