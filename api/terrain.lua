-- Terrain class
--- Provides functions for accessing info about the currently loaded
--- terrain. This class is not directly accessible via the mission
--- environment. Do `local Terrain = require("terrain")` to gain
--- access to the class before sanitization.
--- @class Terrain
local Terrain = {}

--- Get some config information about the loaded terrain. Some of the
-- cfg strings that can be used are:
-- "id" - gets the map name
-- "SummerTimeDelta" - gets the map timezone, likely the daylight
--    savings offset
-- "Airdromes" - presumably returns airbase info for the map
--       airbaseinfo = {
--       }
-- @param cfgstr string Name of the configuration element of the loaded
-- terrain.
-- @return variable depending on the config entry requested
function Terrain.GetTerrainConfig(cfgstr) end

--- Get radio frequency information of airdromes on the loaded map,
-- used in <DCS>/Scripts/UI/BriefingDialog.lua.
-- @return radio info table, probably looks a lot like
-- <DCS>/Mods/terrains/Caucasus/Radio.lua
function Terrain.getRadio() end

--- Get the maps radio beacons built into the map, used in
-- <DCS>/Scripts/UI/DTC_manager/DTC_manager_PanelCommon.lua.
-- @return beacon table, probably looks a lot like
-- <DCS>/Mods/terrains/Caucasus/Beacons.lua
function Terrain.getBeacons() end

--- Get the heigh if a map position.
-- @param x the x coordinate
-- @param y the y coordinate
-- @return terrain height in meters, a negative value represents
-- below sea level.
function Terrain.GetHeight(x, y) end

--- Create the terrain instance for a map before any terrain queries
-- can be made.
function Terrain.Create() end

--- Find the terrain point nearest to a map position.
-- @param x the x coordinate
-- @param z the z coordinate
-- @return the nearest terrain point
function Terrain.FindNearestPoint(x, z) end

--- Find an optimal traversal path between two map positions.
-- @param x1 the starting x coordinate
-- @param z1 the starting z coordinate
-- @param x2 the destination x coordinate
-- @param z2 the destination z coordinate
-- @return ordered table of path points from start to destination
function Terrain.FindOptimalPath(x1, z1, x2, z2) end

--- Get the season definitions for the loaded map.
-- @return table of season information for the map
function Terrain.GetSeasons() end

--- Get the surface height at a map position, including the seabed
-- below sea level.
-- @param x the x coordinate
-- @param z the z coordinate
-- @return two tuple: number (height above sea level), number (seabed
-- depth)
function Terrain.GetSurfaceHeightWithSeabed(x, z) end

--- Get the surface type at a map position.
-- @param x the x coordinate
-- @param z the z coordinate
-- @return surface type matching land.SurfaceType: LAND,
-- SHALLOW_WATER, WATER, ROAD or RUNWAY
function Terrain.GetSurfaceType(x, z) end

--- Initialize the terrain subsystem for the loaded map.
function Terrain.Init() end

--- Initialize lighting for the loaded terrain.
function Terrain.InitLight() end

--- Release terrain resources when the loaded map is unloaded.
function Terrain.Release() end

--- Convert latitude/longitude to DCS map coordinates.
-- @param lat latitude in degrees
-- @param lon longitude in degrees
-- @return two tuple: number (x), number (z)
function Terrain.convertLatLonToMeters(lat, lon) end

--- Convert an MGRS grid reference to DCS map coordinates.
-- @param mgrs the MGRS coordinate, probably a string
-- @return two tuple: number (x), number (z)
function Terrain.convertMGRStoMeters(mgrs) end

--- Convert DCS coordinates to lat/long.
-- @param x the x coordinate of a Vec3
-- @param z the z coordinate of a Vec3, because DCS uses a rotated
-- right-hand rule coordinate system where the 'y' axis represents
-- altitude
-- @return two tuple: number (latitude), number (longitude)
function Terrain.convertMetersToLatLon(x, z) end

--- Find a route along roads between two map positions.
-- @param roadType road type to follow, "roads" or "rails"
-- @param x the starting x coordinate
-- @param z the starting z coordinate
-- @param destX the destination x coordinate
-- @param destZ the destination z coordinate
-- @return ordered table of points along the road
function Terrain.findPathOnRoads(roadType, x, z, destX, destZ) end

--- Get the point on the road network closest to a map position.
-- @param roadType road type to search, "roads" or "railroads"
-- @param x the x coordinate
-- @param z the z coordinate
-- @return the closest point on the road network
function Terrain.getClosestPointOnRoads(roadType, x, z) end

--- Get the closest valid terrain point to a map position.
-- @param x the x coordinate
-- @param z the z coordinate
-- @return the closest valid point
function Terrain.getClosestValidPoint(x, z) end

--- Get the cross parameter for a map position. The exact purpose is
-- unclear from the live class dump.
function Terrain.getCrossParam() end

--- Get the position of a terrain object. The parameters are not
-- observable from the live class dump.
function Terrain.getObjectPosition() end

--- Get the objects registered at a map point.
-- @param x the x coordinate
-- @param z the z coordinate
-- @return table of objects at the point
function Terrain.getObjectsAtMapPoint(x, z) end

--- Get the heading of a runway. The parameters are not observable
-- from the live class dump.
function Terrain.getRunwayHeading() end

--- Get the list of runways on the loaded map.
-- @return table of runway information
function Terrain.getRunwayList() end

--- Get the list of parking stands on the loaded map.
-- @return table of stand information
function Terrain.getStandList() end

--- Get the scenery tech skin used for a date.
-- @param date the date to query, format not documented
-- @return tech skin for the date
function Terrain.getTechSkinByDate(date) end

--- Get the temperature range for a date on the loaded map. Note the
-- DCS spelling of "temperature" in the function name.
-- @param date the date to query, format not documented
-- @return two tuple: number (minimum), number (maximum) temperature
function Terrain.getTempratureRangeByDate(date) end

--- Get the terrain "shpare" for the loaded map. The DCS spelling is
-- reproduced verbatim; the exact purpose is unclear from the live
-- class dump.
function Terrain.getTerrainShpare() end

--- Check whether the terrain blocks the line of sight between two
-- points.
-- @param x1 the starting x coordinate
-- @param z1 the starting z coordinate
-- @param x2 the ending x coordinate
-- @param z2 the ending z coordinate
-- @return true if the terrain does not obstruct the two points
function Terrain.isVisible(x1, z1, x2, z2) end

--- Convert DCS coordinates to an MGRS grid reference string.
-- @param x the x coordinate
-- @param z the z coordinate
-- @return MGRS coordinate string
function Terrain.GetMGRScoordinates(x, z) end

-- There is also an MGRS conversion function, GetMGRScoordinates(x, z),
-- but this seems redundant as these are already exposed via the
-- coords singleton.

return Terrain
