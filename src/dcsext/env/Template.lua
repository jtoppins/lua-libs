-- SPDX-License-Identifier: LGPL-3.0

--- Template - a single spawnable unit group or static object definition.
-- Wraps one DCS spawn template (`countryid`, `category`, `data`) and adds
-- cloning, transformation, unique naming, route attachment and spawning.

local class = require("dcsext.class")
local mytable = require("dcsext.table")
local Waypoint = require("dcsext.ai.Waypoint")

local Template = class("Template")

Template.SpawnType = {
	RAMP_COLD   = "ramp_cold",
	RAMP_HOT    = "ramp_hot",
	RUNWAY      = "runway",
	GROUND_COLD = "ground_cold",
	GROUND_HOT  = "ground_hot",
}

Template.spawnTypeMap = {
	[Template.SpawnType.RAMP_COLD] = {
		termTypes = { [40] = true, [68] = true,
			[72] = true, [100] = true, [104] = true },
		waypointType = Waypoint.wpType.TAKEOFF_PARKING,
	},
	[Template.SpawnType.RAMP_HOT] = {
		termTypes = { [40] = true, [68] = true,
			[72] = true, [100] = true, [104] = true },
		waypointType = Waypoint.wpType.TAKEOFF_PARKING_HOT,
	},
	[Template.SpawnType.RUNWAY] = {
		termTypes = { [16] = true },
		waypointType = Waypoint.wpType.TAKEOFF,
	},
	[Template.SpawnType.GROUND_COLD] = {
		termTypes = nil,
		waypointType = Waypoint.wpType.TAKEOFF_GROUND,
	},
	[Template.SpawnType.GROUND_HOT] = {
		termTypes = nil,
		waypointType = Waypoint.wpType.TAKEOFF_GROUND_HOT,
	},
}

local spawnCounter = 0

local KNOT = 1852 / 3600
local AIRCRAFT_SPEED = 250 * KNOT
local AIRCRAFT_SPEED_AB = 350 * KNOT
local HELO_SPEED = 80 * KNOT
local AIRCRAFT_ALT = 10000 * 0.3048
local HELO_ALT = 1000 * 0.3048

local consumedOpts = {
	name = true,
	type = true,
	x = true,
	y = true,
	alt = true,
	speed = true,
	heading = true,
	skill = true,
	extra = true,
}

local function nextCounter()
	spawnCounter = spawnCounter + 1
	return spawnCounter
end

local function isStaticCategory(category)
	return category == Unit.Category.STRUCTURE
end

local function applyOpts(unit, opts)
	opts = opts or {}
	if type(opts.extra) == "table" then
		for k, v in pairs(opts.extra) do
			unit[k] = v
		end
	end
	for k, v in pairs(opts) do
		if not consumedOpts[k] then
			unit[k] = v
		end
	end
end

local function sideToken(countryid)
	local side
	local gcc = coalition.getCountryCoalition
	if gcc ~= nil then
		local ok, res = pcall(gcc, countryid)
		if ok then
			side = res
		end
	end
	local gcs = dcsext.world.getCoalitionString
	if side ~= nil and gcs ~= nil then
		local ok, str = pcall(gcs, side)
		if ok and str ~= nil then
			return str
		end
	end
	return tostring(countryid)
end

local function originOf(data)
	if type(data.units) == "table" and #data.units > 0 then
		local u = data.units[1]
		return u.x or 0, u.y or 0
	end
	return data.x or 0, data.y or 0
end

local function rotatePoint(px, py, ox, oy, sinv, cosv)
	local dx = px - ox
	local dy = py - oy
	return ox + dx * cosv - dy * sinv,
	       oy + dx * sinv + dy * cosv
end

-- wrap a heading angle into [0, 2*pi)
local function normalizeHeading(h)
	h = h % (2 * math.pi)
	if h < 0 then
		h = h + 2 * math.pi
	end
	return h
end

local function transformStatic(data, baseX, baseY, newX, newY,
		sinv, cosv, rotation, heading)
	local rx, ry = rotatePoint(data.x or 0, data.y or 0,
		baseX, baseY, sinv, cosv)
	data.x = rx + (newX - baseX)
	data.y = ry + (newY - baseY)
	if heading ~= nil then
		data.heading = heading
	elseif data.heading ~= nil then
		data.heading = normalizeHeading(data.heading + rotation)
	end
end

local function transformGroup(data, baseX, baseY, newX, newY,
		sinv, cosv, rotation, heading)
	local gx = data.x or 0
	local gy = data.y or 0
	local rx, ry = rotatePoint(gx, gy, baseX, baseY, sinv, cosv)
	data.x = rx + (newX - baseX)
	data.y = ry + (newY - baseY)
	if type(data.units) == "table" then
		for _, u in ipairs(data.units) do
			local ux = u.x or 0
			local uy = u.y or 0
			local rux, ruy = rotatePoint(ux, uy, baseX,
				baseY, sinv, cosv)
			u.x = rux + (newX - baseX)
			u.y = ruy + (newY - baseY)
			if heading ~= nil then
				u.heading = heading
			elseif u.heading ~= nil then
				u.heading = normalizeHeading(u.heading + rotation)
			end
		end
	end
end

local function applyUniqueNames(data, countryid, id)
	local base = data.name or "Group"
	local token = sideToken(countryid)
	data.name = string.format("%s_%s_%d", base, token, id)
	if type(data.units) == "table" then
		for i, u in ipairs(data.units) do
			u.name = string.format("%s_%s_%d:%d",
				base, token, id, i)
		end
	end
end

local function applyAlt(data, alt)
	if alt == nil then
		return
	end
	if type(data.units) == "table" then
		for _, u in ipairs(data.units) do
			u.alt = alt
		end
	end
end

local function applyUncontrolled(data, value)
	if value == nil then
		return
	end
	data.uncontrolled = value
end

local function applyRoute(data, route)
	if route == nil then
		return
	end
	local tasktbl = route:get()
	if type(tasktbl) == "table" and
	   type(tasktbl.params) == "table" and
	   type(tasktbl.params.route) == "table" then
		data.route = mytable.deepCopy(tasktbl.params.route)
	end
end

-- Consolidate the template's outfit summaries in a single walk over
-- the group's unit entries and, when present, the statics entries.
-- The attributes union merges every entry's DCS attributes
-- (normalized to names mapped to true); the counts map records how
-- many entries of each type exist. Types without a usable DCS
-- description contribute nothing to the union but are still
-- counted; entries without a type string are skipped. Descriptions
-- are looked up once per distinct type. A single-static data
-- table (a definition with a type but no units array) is counted
-- as one entry.
local function computeOutfits(data, statics)
	local attributes = {}
	local counts = {}
	local descs = {}

	local function walk(entries)
		for _, entry in ipairs(entries) do
			if type(entry) == "table" and
			   type(entry.type) == "string" then
				counts[entry.type] =
					(counts[entry.type] or 0) + 1
				local desc = descs[entry.type]
				if desc == nil then
					desc = Unit.getDescByName(entry.type)
						or false
					descs[entry.type] = desc
				end
				if type(desc) == "table" and
				   type(desc.attributes) == "table" then
					for attr in pairs(desc.attributes) do
						attributes[attr] = true
					end
				end
			end
		end
	end

	if type(data) == "table" then
		if type(data.units) == "table" then
			walk(data.units)
		elseif type(data.type) == "string" then
			-- single-static shape: the static definition
			-- itself is the data table
			walk({ data })
		end
	end
	if type(statics) == "table" then
		walk(statics)
	end
	return attributes, counts
end

local function parseInitArgs(arg1, arg2, arg3, arg4)
	if type(arg1) ~= "table" then
		return arg1, arg2, arg3, arg4 or {}
	end
	if arg1.data ~= nil or arg1.countryid ~= nil or
	   arg1.category ~= nil then
		return arg1.countryid, arg1.category, arg1.data, arg1
	end
	return nil, nil, nil, arg1
end

--- Constructor.
-- @param ... countryid, category, data and opts, or a single opts table
function Template:__init(...)
	local countryid, category, data, opts =
		parseInitArgs(...)
	opts = opts or {}
	self.countryid = opts.countryid or countryid
	self.category = opts.category or category
	self.data = mytable.deepCopy(opts.data or data or {})
	self.statics = nil
	if type(opts.statics) == "table" then
		self.statics = mytable.deepCopy(opts.statics)
	end
	self.uniqueNames = (opts.uniqueNames == true)
	self.allowedTermTypes = nil
	if type(opts.allowedTermTypes) == "table" then
		self.allowedTermTypes = mytable.deepCopy(opts.allowedTermTypes)
	end
	self.spawnType = opts.spawnType
	self.route = opts.route
	self._uncontrolled = opts.uncontrolled

	if opts.name ~= nil and type(self.data) == "table" then
		self.data.name = opts.name
	end

	self._attributes, self._unitCounts =
		computeOutfits(self.data, self.statics)
end

--- Return the consolidated DCS attributes of this template.
-- The union of every unit's and static's DCS attributes, taken
-- from `Unit.getDescByName(type).attributes` and normalized to
-- attribute names mapped to true. Computed once at construction;
-- it is not recomputed when `data` is mutated afterwards. Units
-- without a usable description contribute nothing to the union
-- but are still counted by `getUnitCounts`.
-- @return table of attribute names mapped to true
function Template:getAttributes()
	return mytable.shallowCopy(self._attributes)
end

--- Return the per-type unit counts of this template.
-- One entry per distinct unit type present in the template's
-- `data.units` and `statics` entries, the value being the number
-- of instances of that type. Computed once at construction; it is
-- not recomputed when `data` is mutated afterwards.
-- @return table of unit types mapped to counts
function Template:getUnitCounts()
	return mytable.shallowCopy(self._unitCounts)
end

--- Create a group template.
-- @param countryid country id
-- @param groupData group definition table
-- @param opts optional overrides
-- @return Template instance
function Template.group(countryid, groupData, opts)
	opts = opts or {}
	local category = opts.category
	if category == nil and type(groupData) == "table" and
	   type(groupData.units) == "table" and
	   #groupData.units > 0 then
		local desc = Unit.getDescByName(groupData.units[1].type)
		if desc == nil then
			error("invalid unit type: " ..
				tostring(groupData.units[1].type))
		end
		category = desc.category
	end
	if category == nil then
		error("unable to determine group category")
	end
	return Template(countryid, category, groupData, opts)
end

--- Create a static object template.
-- @param countryid country id
-- @param staticData static object definition table
-- @param opts optional overrides
-- @return Template instance
function Template.static(countryid, staticData, opts)
	opts = opts or {}
	local category = opts.category or Unit.Category.STRUCTURE
	return Template(countryid, category, staticData, opts)
end

--- Create a pseudo-group of static objects.
-- @param countryid country id
-- @param staticDefs array of static object definitions
-- @param opts optional overrides
-- @return Template instance
-- Note: opts.name is ignored; each static keeps its own name.
function Template.staticGroup(countryid, staticDefs, opts)
	opts = opts or {}
	if type(staticDefs) ~= "table" then
		error("staticDefs must be a table")
	end
	return Template(countryid, Unit.Category.STRUCTURE, nil,
		mytable.merge(mytable.shallowCopy(opts),
			{ statics = staticDefs }))
end

--- Wrap a mission group table.
-- @param grptbl mission group table
-- @param opts optional overrides
-- @return Template instance
function Template.fromMissionGroup(grptbl, opts)
	opts = opts or {}
	return Template(grptbl.countryid, grptbl.category,
		grptbl.data, opts)
end

--- Append a unit definition.
-- @param unitDef unit definition table
function Template:addUnit(unitDef)
	if type(self.data) ~= "table" then
		self.data = {}
	end
	if type(self.data.units) ~= "table" then
		self.data.units = {}
	end
	table.insert(self.data.units,
		mytable.shallowCopy(unitDef or {}))
end

--- Append multiple unit definitions.
-- @param unitDefs array of unit definition tables
function Template:addUnits(unitDefs)
	if type(unitDefs) ~= "table" then
		return
	end
	for _, u in ipairs(unitDefs) do
		self:addUnit(u)
	end
end

--- Build and append a generic unit definition.
-- @param name unit name
-- @param unitType DCS unit type string
-- @param x horizontal coordinate
-- @param y horizontal coordinate
-- @param opts optional overrides
function Template:newUnit(name, unitType, x, y, opts)
	opts = opts or {}
	local desc = Unit.getDescByName(unitType)
	if desc == nil then
		error("invalid unit type: " .. tostring(unitType))
	end
	local builder = Template.ground
	if desc.category == Unit.Category.AIRPLANE then
		builder = Template.aircraft
	elseif desc.category == Unit.Category.HELICOPTER then
		builder = Template.helicopter
	elseif desc.category == Unit.Category.SHIP then
		builder = Template.ship
	end
	self:addUnit(builder(name, unitType, x, y, opts))
end

--- Attach a route.
-- @param route dcsext.ai.Route instance
function Template:setRoute(route)
	self.route = route
end

--- Return the attached route.
-- @return route or nil
function Template:getRoute()
	return self.route
end

--- Clear the attached route.
function Template:clearRoute()
	self.route = nil
end

--- Set the uncontrolled flag for aircraft units.
-- @param value boolean or nil
function Template:uncontrolled(value)
	self._uncontrolled = value
end

--- Set allowed parking terminal types.
-- @param types table or nil
function Template:setAllowedTermTypes(types)
	if types == nil then
		self.allowedTermTypes = nil
	elseif type(types) == "table" then
		self.allowedTermTypes = mytable.deepCopy(types)
	else
		error("allowedTermTypes must be a table or nil")
	end
end

--- Return allowed parking terminal types.
-- @return table or nil
function Template:getAllowedTermTypes()
	return self.allowedTermTypes
end

--- Set spawn type.
-- @param spawnType spawn type enum value or nil
function Template:setSpawnType(spawnType)
	self.spawnType = spawnType
end

--- Return spawn type.
-- @return spawn type or nil
function Template:getSpawnType()
	return self.spawnType
end

-- Carrier deck: getParking occupancy is unreliable on ships
-- (deck statics, recently spawned units); let DCS auto-assign
-- the deck spot from the ship's position.
local function parkShipUnits(units, airbase)
	local pos = airbase:getPoint()
	for _, unit in ipairs(units) do
		unit.parking = nil
		unit.x = pos.x
		unit.y = pos.z
		unit.alt = nil
	end
end

local function isShipAirbase(airbase)
	if type(airbase.getDesc) == "function" then
		local desc = airbase:getDesc()
		return desc ~= nil and
			desc.category == Airbase.Category.SHIP
	end
	return false
end

-- resolve spawn type, mapping and allowed terminal types; an
-- unset spawn type defaults to RAMP_COLD so parked units always
-- get a takeoff waypoint, unknown explicit values leave the
-- mapping nil
local function resolveSpawnConfig(self, opts)
	local spawnType = opts.spawnType or self.spawnType
	if spawnType == nil then
		spawnType = Template.SpawnType.RAMP_COLD
	end
	local mapping = Template.spawnTypeMap[spawnType]
	local allowedTermTypes = opts.allowedTermTypes or
		self.allowedTermTypes
	if allowedTermTypes == nil and mapping ~= nil then
		allowedTermTypes = mapping.termTypes
	end
	return mapping, allowedTermTypes
end

local function buildTakeoffWaypoint(airbase, mapping, spot)
	local wpt = dcsext.ai.Waypoint.createLandingTakeoff(
		airbase, mapping.waypointType, 0)
	if spot ~= nil then
		wpt:setPoint({ x = spot.vTerminalPos.x,
			y = spot.vTerminalPos.z },
			mapping.waypointType)
	end
	return wpt
end

local function buildTakeoffRoute(airbase, mapping, spot)
	return dcsext.ai.Route(true,
		{ buildTakeoffWaypoint(airbase, mapping, spot) })
end

-- waypoint types that legitimately start a route at an airbase
local takeoffWpTypes = {
	[Waypoint.wpType.TAKEOFF] = true,
	[Waypoint.wpType.TAKEOFF_PARKING] = true,
	[Waypoint.wpType.TAKEOFF_PARKING_HOT] = true,
	[Waypoint.wpType.TAKEOFF_GROUND] = true,
	[Waypoint.wpType.TAKEOFF_GROUND_HOT] = true,
}

-- Ensure an attached route starts with a takeoff waypoint bound to
-- the airbase. The route passed in is a per-spawn copy so shared
-- routes are never modified: a missing or non takeoff first
-- waypoint is prefixed with a built one, a takeoff waypoint missing
-- its airbase link key gets the key set, anything else is left
-- untouched.
local function ensureTakeoffWaypoint(route, airbase, mapping, spot)
	local wpt = route.waypoints[1]
	if wpt ~= nil and takeoffWpTypes[wpt.type] then
		if wpt.airdromeId == nil and wpt.helipadId == nil and
		   wpt.linkUnit == nil then
			dcsext.ai.Waypoint.setAirbaseLink(wpt, airbase)
		end
		return
	end
	route:addWaypoint(buildTakeoffWaypoint(airbase, mapping, spot), 1)
end

-- Core group spawn defined near Template:spawn below; declared
-- here so spawnAtAirbase can hand it its private clone data
-- without paying for a second deep copy.
local spawnOwned

--- Spawn this template at an airbase.
-- Land airbases select parking spots via getParking(true), filtered
-- by allowedTermTypes (Term_Type) and excluding spots with
-- TO_AC == false. Aircraft carrier spawns ignore parking options
-- entirely: the game auto-assigns a deck spot from the carrier's
-- position. The takeoff waypoint is always bound to the airbase:
-- when no route is attached a default one is built, and an attached
-- route is copied per spawn and fixed up so its first waypoint is
-- a takeoff waypoint with the airbase link key (a non takeoff first
-- waypoint is prefixed with a built one). Templates without unit
-- tables (single statics) ignore the airbase and spawn at their
-- original coordinates.
-- @param airbase DCS Airbase object
-- @param opts spawn and parking overrides
-- @return spawned DCS object
function Template:spawnAtAirbase(airbase, opts)
	opts = opts or {}
	local isShip = isShipAirbase(airbase)
	local mapping, allowedTermTypes = resolveSpawnConfig(self, opts)
	if type(self.data) ~= "table" or
	   type(self.data.units) ~= "table" then
		return self:spawn(opts)
	end
	local clone = self:clone()
	local spot
	if isShip then
		parkShipUnits(clone.data.units, airbase)
	else
		spot = Template.parkUnits(clone.data.units, airbase,
			opts, allowedTermTypes)[1]
	end
	if mapping ~= nil then
		if clone.route ~= nil then
			clone:setRoute(clone.route:clone())
			ensureTakeoffWaypoint(clone.route, airbase,
				mapping, spot)
		else
			clone:setRoute(buildTakeoffRoute(airbase, mapping,
				spot))
		end
	end
	return spawnOwned(clone, opts, clone.data)
end

--- Deep-copy this template.
-- @return Template instance
function Template:clone()
	local route = self.route
	if route ~= nil and type(route.clone) == "function" then
		route = route:clone()
	end
	local opts = {
		uniqueNames = self.uniqueNames,
		allowedTermTypes = self.allowedTermTypes,
		spawnType = self.spawnType,
		route = route,
		uncontrolled = self._uncontrolled,
	}
	if type(self.statics) == "table" then
		opts.statics = self.statics
	end
	return Template(self.countryid, self.category, self.data, opts)
end

local function applyUniqueIfNeeded(data, countryid, opts, self)
	local unique = opts.uniqueNames
	if unique == nil then
		unique = self.uniqueNames
	end
	if unique then
		applyUniqueNames(data, countryid, nextCounter())
	end
end

local function resolveOrigin(self, opts)
	local baseX, baseY = originOf(self.data or {})
	local newX, newY = baseX, baseY
	local pos = opts.position or opts.point or opts.at
	if pos ~= nil then
		newX = pos.x or baseX
		newY = pos.y or baseY
	end
	return baseX, baseY, newX, newY
end

local function applyGroupSpawnOptions(self, data, opts)
	local alt = opts.alt
	if alt ~= nil then
		applyAlt(data, alt)
	end
	local unc = opts.uncontrolled
	if unc == nil then
		unc = self._uncontrolled
	end
	applyUncontrolled(data, unc)
	local route = opts.route
	if route == nil then
		route = self.route
	end
	applyRoute(data, route)
end

local function staticGroupOrigin(statics)
	if type(statics) == "table" and #statics > 0 then
		local s = statics[1]
		return s.x or 0, s.y or 0
	end
	return 0, 0
end

local function resolveStaticGroupOrigin(self, opts)
	local baseX, baseY = staticGroupOrigin(self.statics or {})
	local newX, newY = baseX, baseY
	local pos = opts.position or opts.point or opts.at
	if pos ~= nil then
		newX = pos.x or baseX
		newY = pos.y or baseY
	end
	return baseX, baseY, newX, newY
end

local function applyStaticUniqueName(s, token, id, index)
	local base = s.name or "Static"
	s.name = string.format("%s_%s_%d:%d", base, token, id, index)
end

local function spawnStaticGroup(self, opts)
	opts = opts or {}
	local countryid = opts.countryid or self.countryid
	local statics = mytable.deepCopy(self.statics or {})
	local baseOriginX, baseOriginY, newOriginX, newOriginY =
		resolveStaticGroupOrigin(self, opts)
	local rotation = opts.rotation or 0
	local sinv = math.sin(rotation)
	local cosv = math.cos(rotation)
	local heading = opts.heading
	local unique = opts.uniqueNames
	if unique == nil then
		unique = self.uniqueNames
	end
	local id
	local token
	if unique then
		id = nextCounter()
		token = sideToken(countryid)
	end
	local result = {}
	for i, s in ipairs(statics) do
		if unique then
			applyStaticUniqueName(s, token, id, i)
		end
		transformStatic(s, baseOriginX, baseOriginY,
			newOriginX, newOriginY, sinv, cosv,
			rotation, heading)
		local tpl = {
			countryid = countryid,
			category = Unit.Category.STRUCTURE,
			data = s,
		}
		table.insert(result, dcsext.world.spawn(tpl))
	end
	return result
end

--- Spawn the template into the world.
-- @param opts spawn overrides
-- @return spawned DCS object or nil, or an array of spawned
-- objects for static-group templates
function Template:spawn(opts)
	opts = opts or {}
	if type(self.statics) == "table" then
		return spawnStaticGroup(self, opts)
	end
	return spawnOwned(self, opts,
		mytable.deepCopy(self.data or {}))
end

-- Core group spawn; `data` must be exclusively owned by the
-- caller and may be mutated in place. spawnAtAirbase hands it
-- the data of its private clone so the spawn path does not deep
-- copy the same group data twice.
spawnOwned = function(self, opts, data)
	opts = opts or {}
	local countryid = opts.countryid or self.countryid
	local category = opts.category or self.category
	local isStatic = isStaticCategory(category)

	if opts.name ~= nil then
		data.name = opts.name
	end

	applyUniqueIfNeeded(data, countryid, opts, self)

	local baseOriginX, baseOriginY, newOriginX, newOriginY =
		resolveOrigin(self, opts)

	local rotation = opts.rotation or 0
	local sinv = math.sin(rotation)
	local cosv = math.cos(rotation)
	local heading = opts.heading

	if isStatic then
		transformStatic(data, baseOriginX, baseOriginY,
			newOriginX, newOriginY, sinv, cosv,
			rotation, heading)
	else
		transformGroup(data, baseOriginX, baseOriginY,
			newOriginX, newOriginY, sinv, cosv,
			rotation, heading)
	end

	if not isStatic then
		applyGroupSpawnOptions(self, data, opts)
	end

	local tpl = {
		countryid = countryid,
		category = category,
		data = data,
	}
	return dcsext.world.spawn(tpl)
end

--- Build a generic unit definition.
-- @param name unit name
-- @param unitType DCS unit type string
-- @param x horizontal coordinate
-- @param y horizontal coordinate
-- @param opts optional overrides
-- @return unit definition table
function Template.unit(name, unitType, x, y, opts)
	opts = opts or {}
	local unit = {
		name = name,
		type = unitType,
		x = x,
		y = y,
		alt = opts.alt,
		speed = opts.speed,
		heading = opts.heading or 0,
		skill = opts.skill or AI.Skill.EXCELLENT,
	}
	applyOpts(unit, opts)
	return unit
end

--- Build an aircraft unit definition.
-- @param name unit name
-- @param unitType DCS unit type string
-- @param x horizontal coordinate
-- @param y horizontal coordinate
-- @param opts optional overrides
-- @return unit definition table
function Template.aircraft(name, unitType, x, y, opts)
	opts = opts or {}
	local desc = Unit.getDescByName(unitType)
	if desc == nil then
		error("invalid aircraft type: " .. tostring(unitType))
	end
	local speed = opts.speed
	if speed == nil then
		if desc.Kab ~= nil then
			speed = AIRCRAFT_SPEED_AB
		else
			speed = AIRCRAFT_SPEED
		end
	end
	local unit = {
		name = name,
		type = unitType,
		x = x,
		y = y,
		alt = opts.alt or AIRCRAFT_ALT,
		speed = speed,
		heading = opts.heading or 0,
		skill = opts.skill or AI.Skill.EXCELLENT,
	}
	applyOpts(unit, opts)
	return unit
end

--- Build a helicopter unit definition.
-- @param name unit name
-- @param unitType DCS unit type string
-- @param x horizontal coordinate
-- @param y horizontal coordinate
-- @param opts optional overrides
-- @return unit definition table
function Template.helicopter(name, unitType, x, y, opts)
	opts = opts or {}
	local unit = {
		name = name,
		type = unitType,
		x = x,
		y = y,
		alt = opts.alt or HELO_ALT,
		speed = opts.speed or HELO_SPEED,
		heading = opts.heading or 0,
		skill = opts.skill or AI.Skill.EXCELLENT,
	}
	applyOpts(unit, opts)
	return unit
end

--- Build a ground unit definition.
-- @param name unit name
-- @param unitType DCS unit type string
-- @param x horizontal coordinate
-- @param y horizontal coordinate
-- @param opts optional overrides
-- @return unit definition table
function Template.ground(name, unitType, x, y, opts)
	opts = opts or {}
	local unit = {
		name = name,
		type = unitType,
		x = x,
		y = y,
		alt = opts.alt or 0,
		speed = opts.speed or 0,
		heading = opts.heading or 0,
		skill = opts.skill or AI.Skill.EXCELLENT,
	}
	applyOpts(unit, opts)
	return unit
end

--- Build a ship unit definition.
-- @param name unit name
-- @param unitType DCS unit type string
-- @param x horizontal coordinate
-- @param y horizontal coordinate
-- @param opts optional overrides
-- @return unit definition table
function Template.ship(name, unitType, x, y, opts)
	opts = opts or {}
	local unit = {
		name = name,
		type = unitType,
		x = x,
		y = y,
		alt = opts.alt or 0,
		speed = opts.speed or 10,
		heading = opts.heading or 0,
		skill = opts.skill or AI.Skill.EXCELLENT,
	}
	applyOpts(unit, opts)
	return unit
end

--- Curated payload alias table (limited, non-exhaustive).
Template.payloadAliases = {}

--- Register or override a payload alias.
-- @param name alias name
-- @param clsid CLSID string
function Template.registerPayloadAlias(name, clsid)
	if type(name) ~= "string" or type(clsid) ~= "string" then
		error("invalid payload alias")
	end
	Template.payloadAliases[name:lower()] = clsid
end

local function resolvePayloadAlias(clsidOrAlias)
	if type(clsidOrAlias) ~= "string" then
		return clsidOrAlias
	end
	local alias = Template.payloadAliases[clsidOrAlias:lower()]
	if alias ~= nil then
		return alias
	end
	return clsidOrAlias
end

--- Build a pylon entry.
-- @param clsidOrAlias CLSID or alias name
-- @param settings optional settings table
-- @return pylon entry table
function Template.pylon(clsidOrAlias, settings)
	if type(clsidOrAlias) ~= "string" then
		error("invalid CLSID or alias: " ..
			tostring(clsidOrAlias))
	end
	local entry = {
		CLSID = resolvePayloadAlias(clsidOrAlias),
	}
	if type(settings) == "table" then
		entry.settings = mytable.deepCopy(settings)
	end
	return entry
end

local payloadFields = {
	"ammo_type", "chaff", "flare", "fuel", "gun",
}

local payloadConsumed = {
	ammo_type = true,
	chaff = true,
	flare = true,
	fuel = true,
	gun = true,
	pylons = true,
}

local function normalizePylons(pylons, optsPylons)
	for k, v in pairs(optsPylons or {}) do
		local key = tonumber(k)
		if key == nil then
			key = k
		end
		if type(v) == "string" then
			local entry = {
				CLSID = resolvePayloadAlias(v),
			}
			if type(key) == "number" then
				entry.num = key
			end
			pylons[key] = entry
		elseif type(v) == "table" then
			if type(v.CLSID) ~= "string" then
				error("pylon entry missing CLSID")
			end
			local entry = mytable.deepCopy(v)
			entry.CLSID = resolvePayloadAlias(entry.CLSID)
			if entry.num == nil and type(key) == "number" then
				entry.num = key
			end
			pylons[key] = entry
		else
			error("invalid pylon entry")
		end
	end
end

--- Build a payload table.
-- @param opts payload options
-- @return payload table
function Template.payload(opts)
	opts = opts or {}
	local result = {}
	for _, field in ipairs(payloadFields) do
		if opts[field] ~= nil then
			result[field] = opts[field]
		end
	end
	for k, v in pairs(opts) do
		if not payloadConsumed[k] then
			result[k] = v
		end
	end
	if type(opts.pylons) == "table" then
		local pylons = {}
		normalizePylons(pylons, opts.pylons)
		result.pylons = pylons
	end
	return result
end

local function isAllowedTermType(allowed, termType)
	if allowed == nil then
		return true
	end
	if type(allowed) ~= "table" then
		return false
	end
	if allowed[termType] ~= nil then
		return true
	end
	for _, value in pairs(allowed) do
		if value == termType then
			return true
		end
	end
	return false
end

local function getParkingList(airbase, opts)
	opts = opts or {}
	local available = opts.available
	if available == nil then
		available = true
	end
	local spots = {}
	if type(airbase) == "table" and
	   type(airbase.getParking) == "function" then
		local result = airbase:getParking(available)
		if type(result) == "table" then
			spots = result
		end
	end
	local filtered = {}
	for _, spot in ipairs(spots) do
		if spot.TO_AC ~= false and
		   isAllowedTermType(opts.allowedTermTypes, spot.Term_Type)
		then
			table.insert(filtered, spot)
		end
	end
	return filtered
end

local function resolveParkingSpot(airbase, spot, opts)
	opts = opts or {}
	if type(spot) == "table" then
		return spot
	end
	local spots = getParkingList(airbase, opts)
	if type(spot) == "number" then
		return spots[spot]
	end
	return spots[1]
end

local function isValidParkingSpot(resolved)
	if type(resolved) ~= "table" then
		return false
	end
	if type(resolved.vTerminalPos) ~= "table" then
		return false
	end
	if resolved.vTerminalPos.x == nil or
	   resolved.vTerminalPos.y == nil or
	   resolved.vTerminalPos.z == nil then
		return false
	end
	return true
end

local function applyParkingSpot(unit, resolved, opts)
	opts = opts or {}
	unit.x = resolved.vTerminalPos.x
	unit.y = resolved.vTerminalPos.z
	unit.alt = resolved.vTerminalPos.y
	unit.parking = resolved.Term_Index
	if opts.heading ~= nil then
		unit.heading = opts.heading
	end
end

--- Edit a unit table for a parking spot.
-- Sets the unit x/y from the spot's terminal position, alt from the
-- spot elevation and parking from the spot's Term_Index (the engine
-- parking database id). parking_id is not set; the scripting engine
-- does not return it and DCS ignores it when parking is present.
-- @param unit unit definition table
-- @param airbase DCS Airbase object
-- @param spot AirbaseParking or index
-- @param opts optional overrides
-- @return the selected AirbaseParking (unit is edited in place)
function Template.parkUnit(unit, airbase, spot, opts)
	opts = opts or {}
	if type(unit) ~= "table" then
		error("unit must be a table")
	end
	local resolved = resolveParkingSpot(airbase, spot, opts)
	if not isValidParkingSpot(resolved) then
		error("no parking spot available")
	end
	applyParkingSpot(unit, resolved, opts)
	return resolved
end

--- Edit multiple unit tables for parking spots.
-- Spots are assigned in order from getParking(available) filtered by
-- allowedTermTypes and excluding spots with TO_AC == false.
-- @param units array of unit definition tables
-- @param airbase DCS Airbase object
-- @param opts optional overrides
-- @param allowedTermTypes optional Term_Type filter
-- @return array of selected AirbaseParking objects
function Template.parkUnits(units, airbase, opts, allowedTermTypes)
	opts = opts or {}
	if type(units) ~= "table" then
		error("units must be a table")
	end
	if allowedTermTypes ~= nil then
		opts = mytable.merge(mytable.shallowCopy(opts), {
			allowedTermTypes = allowedTermTypes,
		})
	end
	local spots = getParkingList(airbase, opts)
	local result = {}
	for i, unit in ipairs(units) do
		local spot = spots[i]
		if spot == nil then
			error("not enough parking spots")
		end
		table.insert(result,
			Template.parkUnit(unit, airbase, spot, opts))
	end
	return result
end

return Template
