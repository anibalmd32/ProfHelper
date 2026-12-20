local _, ns = ...

ns.Waypoints = {}

function ns.Waypoints.MapID(zoneKey)
    local zone = ns.Zones[zoneKey]
    local mapID = zone and zone.mapID
    if mapID and C_Map.GetMapInfo(mapID) then
        return mapID
    end
    return nil
end

function ns.Waypoints.ZoneName(zoneKey)
    local mapID = ns.Waypoints.MapID(zoneKey)
    local info = mapID and C_Map.GetMapInfo(mapID)
    if info and info.name then
        return info.name
    end
    local zone = ns.Zones[zoneKey]
    return zone and zone.en or zoneKey
end

local function SetWithTomTom(mapID, x, y, title)
    if not (TomTom and TomTom.AddWaypoint) then
        return false
    end
    TomTom:AddWaypoint(mapID, x / 100, y / 100, { title = title })
    return true
end

local function SetWithBlizzard(mapID, x, y)
    if not C_Map.CanSetUserWaypointOnMap(mapID) then
        return false
    end
    C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(mapID, x / 100, y / 100))
    C_SuperTrack.SetSuperTrackedUserWaypoint(true)
    return true
end

function ns.Waypoints.SetOnMap(mapID, x, y, title)
    local coordinates = string.format("%.1f, %.1f", x, y)
    if mapID and (SetWithTomTom(mapID, x, y, title) or SetWithBlizzard(mapID, x, y)) then
        ns.Print(string.format(ns.L.WAYPOINT_SET, title, coordinates))
        return
    end
    ns.Print(string.format(ns.L.WAYPOINT_TEXT_ONLY, title, coordinates))
end

local function HasCoordinates(place)
    return place.x ~= nil and place.y ~= nil
end

local function PlaceMapID(place)
    return place.mapID or ns.Waypoints.MapID(place.zone)
end

function ns.Waypoints.CanLocate(place)
    return place ~= nil and (HasCoordinates(place) or PlaceMapID(place) ~= nil)
end

function ns.Waypoints.ActionLabel(place)
    return HasCoordinates(place) and ns.L.MARK or ns.L.MAP
end

function ns.Waypoints.Set(place)
    local mapID = PlaceMapID(place)
    if not HasCoordinates(place) then
        if mapID then
            OpenWorldMap(mapID)
        end
        return
    end
    local zoneName = place.mapID and (C_Map.GetMapInfo(place.mapID) or {}).name or ns.Waypoints.ZoneName(place.zone)
    ns.Waypoints.SetOnMap(mapID, place.x, place.y, place.name .. " · " .. (zoneName or "?"))
end
