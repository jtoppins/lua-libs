-- SPDX-License-Identifier: LGPL-3.0

--- Integration tests for dcsext.env.Template.
-- Runs only on the Caucasus theatre; on any other map the module
-- reports a single SKIP and registers no tests. The tests anchor on
-- real Caucasus airbases (Batumi, Kobuleti, Kutaisi and
-- Senaki-Kolkhi) and cover ground/air/ship spawning, parking,
-- spawn types, unique names, and the cross-side name collision
-- matrix for every coalition.side value.
--
-- Parked aircraft are spawned uncontrolled so AI engine start and
-- taxiing cannot disturb parking assertions; the runway spawn test
-- briefly occupies its airbase and should run on an otherwise
-- empty mission. Spawned objects use the IT_tpl_ name prefix and
-- are destroyed as each test finishes; a deferred sweep removes
-- any leftovers.
--
-- Skip decisions are made while registering tests (never from
-- inside a run body, which would double-report) and parking
-- filters adapt to the Term_Types actually exposed by the map's
-- airbases; a 'parking data' line reports the observed histogram
-- and a 'spawn data' line reports which static and ship types
-- the map actually spawns plus the surface type at the ship
-- spawn point.

local M = {}

local Template = _G.dcsext.env.Template

local PREFIX = "IT_tpl_"
local ANCHORS = { "Batumi", "Kobuleti", "Kutaisi",
	"Senaki-Kolkhi" }
local SIDE_LIST = { coalition.side.RED, coalition.side.BLUE,
	coalition.side.NEUTRAL }
local GROUND_TYPE = "Soldier AK"
local AIRCRAFT_TYPE = "A-10C"
local HELO_TYPE = "UH-1H"
local SHIP_TYPES = { "LHA_Tarawa", "USS_Arleigh_Burke_IIa",
	"PERRY", "speedboat" }
local STATIC_TYPES = { "Fuel tank", "FARP Ammo Dump Coating",
	".Ammunition depot", "Shelter", "Warehouse", "Barracks 2" }

local anchors = {}
local sides = {}
local spawned = {}

-- Normalize an airbase/ship name for matching: lowercase and
-- without dashes or spaces.
local function normName(name)
	return (string.lower(tostring(name)):gsub("[%- ]", ""))
end

local function findAirbase(name)
	local target = normName(name)
	for _, ab in ipairs(world.getAirbases() or {}) do
		if normName(ab:getName()) == target then
			return ab
		end
	end
	return nil
end

local function isAlive(obj)
	return obj ~= nil and type(obj.isExist) == "function"
		and obj:isExist()
end

-- Remember a spawned object for the deferred cleanup sweep.
local function track(obj)
	if obj ~= nil and obj.getName ~= nil then
		spawned[#spawned + 1] = obj:getName()
	end
	return obj
end

local function destroyByName(name)
	local grp = Group.getByName(name)
	if grp ~= nil and grp:isExist() then
		pcall(grp.destroy, grp)
		return
	end
	local st = StaticObject.getByName(name)
	if st ~= nil and st:isExist() then
		pcall(st.destroy, st)
	end
end

-- Resolve an anchor airbase, failing loudly when the anchors test
-- did not find it.
local function anchor(name)
	assert(anchors[name] ~= nil,
		"anchor airbase missing: " .. name)
	return anchors[name]
end

-- Pick one country id per coalition.side from the flat country id
-- arrays in env.mission.coalitions.<red|blue|neutrals>.
local function resolveSides(mission)
	local cs = mission.coalitions
	if type(cs) ~= "table" then
		return
	end
	local sections = {
		[coalition.side.RED] = cs.red,
		[coalition.side.BLUE] = cs.blue,
		[coalition.side.NEUTRAL] = cs.neutrals,
	}
	for side, ids in pairs(sections) do
		if type(ids) == "table" then
			for _, id in pairs(ids) do
				if sides[side] == nil
					and type(id) == "number" then
					sides[side] = id
				end
			end
		end
	end
end

-- First side with no resolved country, or nil when all sides
-- resolve.
local function missingSide()
	for _, side in ipairs(SIDE_LIST) do
		if sides[side] == nil then
			return side
		end
	end
	return nil
end

local function sideToken(side)
	return dcsext.world.getCoalitionString(side)
end

local function spawnGroundGroup(side, name, x, y, count)
	local units = {}
	for i = 1, count do
		units[i] = Template.ground("u" .. i, GROUND_TYPE, x, y)
	end
	local t = Template.group(sides[side], {
		name = name, units = units })
	return t:spawn()
end

local function spawnNamed(side, name, unique, at)
	local t = Template.group(sides[side], {
		name = name,
		units = { Template.ground("u1", GROUND_TYPE, 0, 0) } },
		{ uniqueNames = unique })
	return t:spawn({ position = at })
end

-- Snapshot of an airbase's free parking spots taken before a
-- spawn; the spawned spot may drop out of getParking() afterwards.
local function airbaseSpots(airbase)
	local ok, spots = pcall(airbase.getParking, airbase, true)
	if ok and type(spots) == "table" then
		return spots
	end
	return {}
end

-- Find the snapshot spot a spawned unit occupies: the nearest
-- spot within 15 m (first-within-tolerance could match a
-- neighbouring spot of the wrong type).
local function matchSpot(spots, unit)
	local p = unit:getPoint()
	local best, bestDist
	for _, spot in ipairs(spots) do
		local vp = spot.vTerminalPos
		if vp ~= nil then
			local dx = vp.x - p.x
			local dz = vp.z - p.z
			local dist = dx * dx + dz * dz
			if dist < 15 * 15
				and (bestDist == nil or dist < bestDist) then
				best, bestDist = spot, dist
			end
		end
	end
	return best
end

-- Distinct Term_Types in a spot snapshot, sorted numerically.
local function spotTypeList(spots)
	local seen = {}
	local list = {}
	for _, spot in ipairs(spots) do
		local t = spot.Term_Type
		if t ~= nil and seen[t] == nil then
			seen[t] = true
			list[#list + 1] = t
		end
	end
	table.sort(list)
	return list
end

local function hasType(list, value)
	for _, t in ipairs(list) do
		if t == value then
			return true
		end
	end
	return false
end

-- Ramp types for spawn: observed types excluding runway (16)
-- when any other type exists, so ramp spawns do not sit on
-- runway terminals.
local function rampTypes(spots)
	local list = spotTypeList(spots)
	if hasType(list, 16) and #list > 1 then
		local filtered = {}
		for _, t in ipairs(list) do
			if t ~= 16 then
				filtered[#filtered + 1] = t
			end
		end
		return filtered
	end
	return list
end

-- One-line histogram of a spot snapshot for the diagnostic line.
local function spotSummary(spots)
	local counts = {}
	local types = {}
	for _, spot in ipairs(spots) do
		local t = tostring(spot.Term_Type)
		if counts[t] == nil then
			counts[t] = 0
			types[#types + 1] = t
		end
		counts[t] = counts[t] + 1
	end
	table.sort(types)
	local parts = {}
	for _, t in ipairs(types) do
		parts[#parts + 1] = t .. "x" .. counts[t]
	end
	local first = spots[1]
	local sample = ""
	if type(first) == "table" then
		sample = string.format(
			" sample[Term_Index=%s Term_Type=%s TO_AC=%s]",
			tostring(first.Term_Index),
			tostring(first.Term_Type),
			tostring(first.TO_AC))
	end
	return string.format("spots=%d types=%s%s", #spots,
		table.concat(parts, ","), sample)
end

-- Probe whether a static type actually spawns (getDescByName
-- does not imply spawnability). Probes are destroyed after the
-- check; returns the names that spawned.
local function probeStaticTypes(at)
	local ok = {}
	for i, name in ipairs(STATIC_TYPES) do
		local t = Template.static(sides[coalition.side.BLUE], {
			name = PREFIX .. "sprobe" .. i, type = name,
			x = at.x, y = at.y,
			heading = 0, rate = 100, canCargo = false })
		local obj = t:spawn()
		if obj ~= nil and obj.getName ~= nil then
			ok[#ok + 1] = name
			track(obj)
			pcall(obj.destroy, obj)
		end
	end
	return ok
end

-- Probe ship types at a water point; each probe is destroyed
-- after the check. Returns the names that spawned.
local function probeShipTypes(water)
	local ok = {}
	if water == nil then
		return ok
	end
	for i, name in ipairs(SHIP_TYPES) do
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "shipprobe" .. i,
			units = { Template.ship("hull" .. i, name,
				water.x, water.y, { speed = 0 }) } })
		local grp = t:spawn()
		if grp ~= nil and grp.getName ~= nil then
			ok[#ok + 1] = name
			track(grp)
			grp:destroy()
		end
	end
	return ok
end

-- Raw land.getSurfaceType at a point, or nil when unavailable.
local function surfaceType(x, y)
	local ok, st = pcall(land.getSurfaceType, { x = x, y = y })
	if ok then
		return st
	end
	return nil
end

-- Deep water 40 km west of Batumi (Black Sea); west is a minus
-- on the Z axis. Returns the point and the observed surface
-- type: diagnostics need the raw value even when not water.
local function waterPoint(airbase)
	local p = airbase:getPoint()
	local x, y = p.x, p.z - 40000
	local st = surfaceType(x, y)
	if st == land.SurfaceType.WATER then
		return { x = x, y = y }, st
	end
	return nil, st
end

-- Find a ship airbase registered under one of the given names.
local function findShipAirbase(names)
	local targets = {}
	for _, name in ipairs(names) do
		targets[normName(name)] = true
	end
	for _, ab in ipairs(world.getAirbases() or {}) do
		local ok, desc = pcall(ab.getDesc, ab)
		if ok and desc ~= nil
			and desc.category == Airbase.Category.SHIP
			and targets[normName(ab:getName())] then
			return ab
		end
	end
	return nil
end

-- Is a group with this name registered under the given
-- coalition side? getGroups may include dead groups (engine
-- bug), so match by name.
local function groupInCoalition(name, side)
	for _, grp in ipairs(coalition.getGroups(side) or {}) do
		if grp:getName() == name then
			return true
		end
	end
	return false
end

-- Destroy every test-spawned group on any side.
local function sweepGroups()
	for _, side in ipairs(SIDE_LIST) do
		for _, grp in ipairs(coalition.getGroups(side) or {}) do
			local name = grp:getName()
			if string.sub(name, 1, #PREFIX) == PREFIX then
				pcall(grp.destroy, grp)
			end
		end
	end
end

-- Skip detail for the ship test: distinguish "the map point is
-- not water" from "water is fine but no candidate spawned".
local function shipSkipDetail(waterInfo)
	if waterInfo == nil then
		return "anchors missing, probes skipped"
	end
	if waterInfo ~= land.SurfaceType.WATER then
		return "no deep water 40km west of Batumi"
			.. " (surfaceType=" .. tostring(waterInfo) .. ")"
	end
	return "no candidate spawned at WATER point; tried: "
		.. table.concat(SHIP_TYPES, ", ")
end

-- The deck test needs the ship spawned by the ship test; when
-- no ship type spawned, skip it at registration for the same
-- reason instead of failing on the missing ship airbase.
local function registerDeckTest(T, shipOk, waterInfo)
	if #shipOk == 0 then
		T:skip("template: carrier deck spawn",
			shipSkipDetail(waterInfo))
		return
	end
	T:after(5, "template: carrier deck spawn", function()
		local ab = findShipAirbase(
			{ PREFIX .. "ship", "hull" })
		T:check(ab ~= nil, "spawned ship is not an airbase")
		if ab == nil then
			return
		end
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "helo",
			units = { Template.helicopter("h", HELO_TYPE,
				0, 0) } })
		local grp = t:spawnAtAirbase(ab)
		track(grp)
		T:check(isAlive(grp), "helo spawn returned nil")
		local unit = grp:getUnit(1)
		T:check(unit:inAir() == false,
			"helo not on the deck")
		local hp = unit:getPoint()
		local sp = ab:getPoint()
		T:check(math.abs(hp.x - sp.x) < 100
			and math.abs(hp.z - sp.z) < 100,
			"helo not near the ship")
	end)
end

local function registerSpawnTests(T)
	T:run("template: caucasus anchors", function()
		for _, name in ipairs(ANCHORS) do
			local ab = findAirbase(name)
			if ab == nil then
				T:check(false, "anchor missing: " .. name)
			else
				anchors[name] = ab
				local ok, desc = pcall(ab.getDesc, ab)
				T:check(ok and desc ~= nil
					and desc.category
						== Airbase.Category.AIRDROME,
					name .. " is not an airdrome")
			end
		end
	end)

	-- Diagnostic: report the real parking data the parking tests
	-- adapt to. The anchors test above has just resolved Batumi.
	if anchors.Batumi ~= nil then
		T:pass("template: parking data",
			spotSummary(airbaseSpots(anchors.Batumi)))
	end

	T:run("template: ground group spawn", function()
		local p = anchor("Batumi"):getPoint()
		local grp = spawnGroundGroup(coalition.side.BLUE,
			PREFIX .. "gnd", p.x + 300, p.z + 300, 2)
		track(grp)
		T:check(isAlive(grp), "spawn returned nil")
		T:check(#grp:getUnits() == 2, "wrong unit count")
		T:check(grp:getUnit(1):getTypeName() == GROUND_TYPE,
			"wrong unit type")
		grp:destroy()
	end)

	T:run("template: transform", function()
		local p = anchor("Kobuleti"):getPoint()
		local units = {
			Template.ground("u1", GROUND_TYPE, 0, 0),
			Template.ground("u2", GROUND_TYPE, 20, 0),
		}
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "tr", units = units })
		local grp = t:spawn({ rotation = math.pi / 2,
			position = { x = p.x, y = p.z } })
		track(grp)
		T:check(isAlive(grp), "spawn returned nil")
		local u1 = grp:getUnit(1)
		local u2 = grp:getUnit(2)
		T:check(math.abs(u1:getPoint().x - p.x) < 1
			and math.abs(u1:getPoint().z - p.z) < 1,
			"u1 not at anchor")
		T:check(math.abs(u2:getPoint().x - p.x) < 1
			and math.abs(u2:getPoint().z - p.z - 20) < 1,
			"u2 not rotated to 20 north")
		grp:destroy()
	end)

	T:run("template: ramp cold spawn", function()
		local batumi = anchor("Batumi")
		local spots = airbaseSpots(batumi)
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "cold",
			units = { Template.aircraft("u", AIRCRAFT_TYPE,
				0, 0) } },
			{ spawnType = Template.SpawnType.RAMP_COLD,
				allowedTermTypes = rampTypes(spots) })
		t:uncontrolled(true)
		local grp = t:spawnAtAirbase(batumi)
		track(grp)
		T:check(isAlive(grp), "spawn returned nil")
		local unit = grp:getUnit(1)
		T:check(unit:inAir() == false, "aircraft not parked")
		local spot = matchSpot(spots, unit)
		T:check(spot ~= nil, "unit not on a parking spot")
		grp:destroy()
	end)

	T:run("template: spawn type hot", function()
		local batumi = anchor("Batumi")
		local spots = airbaseSpots(batumi)
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "hot",
			units = { Template.aircraft("u", AIRCRAFT_TYPE,
				0, 0) } },
			{ spawnType = Template.SpawnType.RAMP_HOT,
				allowedTermTypes = rampTypes(spots) })
		local grp = t:spawnAtAirbase(batumi)
		track(grp)
		T:check(isAlive(grp), "hot spawn failed")
		if isAlive(grp) then
			grp:destroy()
		end
	end)

	-- RUNWAY needs Term_Type 16 spots exposed by getParking();
	-- gate on the observed data rather than failing when the
	-- engine does not expose runway terminals.
	local runwaySpots
	if anchors.Batumi ~= nil then
		runwaySpots = spotTypeList(airbaseSpots(anchors.Batumi))
	end
	if runwaySpots ~= nil
		and not hasType(runwaySpots, 16) then
		T:skip("template: spawn type runway",
			"no runway (type 16) spots in getParking data")
	else
		T:run("template: spawn type runway", function()
			local batumi = anchor("Batumi")
			local t = Template.group(
				sides[coalition.side.BLUE], {
				name = PREFIX .. "runway",
				units = { Template.aircraft("u",
					AIRCRAFT_TYPE, 0, 0) } },
				{ spawnType = Template.SpawnType.RUNWAY })
			local grp = t:spawnAtAirbase(batumi)
			track(grp)
			T:check(isAlive(grp), "runway spawn failed")
			if isAlive(grp) then
				grp:destroy()
			end
		end)
	end

	T:run("template: allowedTermTypes", function()
		local batumi = anchor("Batumi")
		local spots = airbaseSpots(batumi)
		-- filter on a Term_Type the map actually exposes;
		-- prefer 40 (hardpad) when present, otherwise the
		-- first non-runway ramp type (never runway 16)
		local ramp = rampTypes(spots)
		local filter = 40
		if not hasType(ramp, 40) then
			filter = ramp[1]
		end
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "terms",
			units = { Template.aircraft("u", AIRCRAFT_TYPE,
				0, 0) } },
			{ spawnType = Template.SpawnType.RAMP_COLD,
				allowedTermTypes = { filter } })
		t:uncontrolled(true)
		local grp = t:spawnAtAirbase(batumi)
		track(grp)
		T:check(isAlive(grp), "spawn returned nil")
		local unit = grp:getUnit(1)
		local spot = matchSpot(spots, unit)
		T:check(spot ~= nil and spot.Term_Type == filter,
			"unit not on requested term type "
			.. tostring(filter))
		grp:destroy()
	end)

	T:run("template: parking shortage", function()
		local batumi = anchor("Batumi")
		local spots = airbaseSpots(batumi)
		local list = rampTypes(spots)

		-- reference: a single aircraft fits the observed spot
		-- supply; uncontrolled so it stays put
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "ref",
			units = { Template.aircraft("u", AIRCRAFT_TYPE,
				0, 0) } },
			{ spawnType = Template.SpawnType.RAMP_COLD,
				allowedTermTypes = list })
		t:uncontrolled(true)
		local grp = t:spawnAtAirbase(batumi)
		track(grp)
		T:check(isAlive(grp), "reference spawn failed")
		T:check(grp:getUnit(1):inAir() == false,
			"reference aircraft not parked")

		-- over-subscribed: more aircraft than the snapshot
		-- counted free before the reference took one
		local units = {}
		for i = 1, #spots + 5 do
			units[i] = Template.aircraft("u" .. i,
				AIRCRAFT_TYPE, 0, 0)
		end
		local big = Template.group(
			sides[coalition.side.BLUE], {
			name = PREFIX .. "short", units = units },
			{ spawnType = Template.SpawnType.RAMP_COLD,
				allowedTermTypes = list })
		local ok = pcall(big.spawnAtAirbase, big, batumi)
		T:check(not ok,
			"oversubscribed spawn did not error")
		T:check(Group.getByName(PREFIX .. "short") == nil,
			"shortage group was spawned anyway")
		grp:destroy()
	end)
end

local function registerCollisionTests(T)
	local missing = missingSide()

	for _, side in ipairs(SIDE_LIST) do
		local token = sideToken(side)
		if sides[side] == nil then
			T:skip("template: side token "
				.. tostring(token),
				"no country for this side in the mission")
		else
			T:run("template: side token "
				.. tostring(token), function()
				local p = anchor("Batumi"):getPoint()
				local grp = spawnNamed(side,
					PREFIX .. "side", true,
					{ x = p.x + 400, y = p.z + 400 })
				track(grp)
				T:check(isAlive(grp),
					"spawn returned nil")
				local name = grp:getName()
				local got = string.match(name,
					"^" .. PREFIX
					.. "[^_]+_([a-z]+)_%d+$")
				T:check(got == token,
					"side token mismatch: " .. name)
				T:check(
					groupInCoalition(name, side),
					"spawned on the wrong side")
				grp:destroy()
			end)
		end
	end

	T:run("template: name collision same side", function()
		local p = anchor("Batumi"):getPoint()
		local at = { x = p.x + 600, y = p.z + 600 }
		local g1 = spawnNamed(coalition.side.BLUE,
			PREFIX .. "ss", true, at)
		local g2 = spawnNamed(coalition.side.BLUE,
			PREFIX .. "ss", true, at)
		track(g1)
		track(g2)
		T:check(isAlive(g1) and isAlive(g2),
			"one of the same-side spawns is missing")
		T:check(g1:getName() ~= g2:getName(),
			"same-side unique names collide")
		local id1 = tonumber(
			string.match(g1:getName(), "_(%d+)$"))
		local id2 = tonumber(
			string.match(g2:getName(), "_(%d+)$"))
		T:check(id1 ~= nil and id2 ~= nil and id2 > id1,
			"unique counter did not increment")
		g1:destroy()
		g2:destroy()
	end)

	if missing ~= nil then
		T:skip("template: name collision across sides",
			"no country for side "
			.. tostring(sideToken(missing)))
	else
		T:run("template: name collision across sides",
			function()
				local p = anchor("Batumi"):getPoint()
				local at = { x = p.x + 500, y = p.z + 500 }
				local seen = {}
				local prev
				local grps = {}
				for _, side in ipairs(SIDE_LIST) do
					local grp = spawnNamed(side,
						PREFIX .. "cxl", true, at)
					track(grp)
					T:check(isAlive(grp),
						"spawn returned nil")
					local name = grp:getName()
					T:check(seen[name] == nil,
						"duplicate group name: "
						.. name)
					seen[name] = true
					local token, id = string.match(name,
						"^" .. PREFIX
						.. "[^_]+_([a-z]+)_(%d+)$")
					T:check(token == sideToken(side),
						"unexpected side token in "
						.. name)
					-- nextCounter is one global monotonic
					-- counter, so ids increase across sides
					local idn = tonumber(id)
					T:check(idn ~= nil
						and (prev == nil or idn > prev),
						"unique counter not monotonic"
						.. " across sides")
					prev = idn
					T:check(
						groupInCoalition(name, side),
						"spawned on the wrong side")
					grps[#grps + 1] = grp
				end
				for _, grp in ipairs(grps) do
					T:check(grp:isExist(),
						grp:getName()
						.. " did not stay alive")
				end
				for _, grp in ipairs(grps) do
					grp:destroy()
				end
			end)
	end

	if missing ~= nil then
		T:skip("template: unit name collision across sides",
			"no country for side "
			.. tostring(sideToken(missing)))
	else
		T:run("template: unit name collision across sides",
			function()
				local p = anchor("Batumi"):getPoint()
				local at = { x = p.x + 500, y = p.z + 500 }
				local seen = {}
				for _, side in ipairs(SIDE_LIST) do
					local grp = spawnNamed(side,
						PREFIX .. "un", true, at)
					track(grp)
					T:check(isAlive(grp),
						"spawn returned nil")
					local uname = grp:getUnit(1):getName()
					T:check(seen[uname] == nil,
						"duplicate unit name: "
						.. uname)
					seen[uname] = true
					local token = string.match(uname,
						"^" .. PREFIX
						.. "[^_]+_([a-z]+)_%d+:1$")
					T:check(token == sideToken(side),
						"unexpected side token in "
						.. uname)
					grp:destroy()
				end
			end)
	end

	T:run("template: duplicate explicit name", function()
		local p = anchor("Batumi"):getPoint()
		local at = { x = p.x + 700, y = p.z + 700 }
		local g1 = spawnNamed(coalition.side.BLUE,
			PREFIX .. "dup", false, at)
		local g2 = spawnNamed(coalition.side.BLUE,
			PREFIX .. "dup", false, at)
		track(g1)
		track(g2)
		local live = 0
		if isAlive(g1) then
			live = live + 1
		end
		if g2 ~= g1 and isAlive(g2) then
			live = live + 1
		end
		T:check(live <= 1,
			"two live groups share one explicit name")
	end)

	-- Probe the static and ship types the tests need: DCS
	-- rejects bad types silently, and getDescByName does not
	-- imply spawnability. Report what actually spawns, plus the
	-- surface type at the ship spawn point.
	local staticOk = {}
	local shipOk = {}
	local waterInfo
	local anchorBatumi = anchors.Batumi
	if anchorBatumi == nil then
		T:pass("template: spawn data",
			"anchors missing, probes skipped")
	else
		local at = anchorBatumi:getPoint()
		staticOk = probeStaticTypes(
			{ x = at.x + 900, y = at.z + 900 })
		local water, wtype = waterPoint(anchorBatumi)
		shipOk = probeShipTypes(water)
		waterInfo = wtype
		local s = "none"
		if #staticOk > 0 then
			s = table.concat(staticOk, ",")
		end
		local h = "none"
		if #shipOk > 0 then
			h = table.concat(shipOk, ",")
		end
		T:pass("template: spawn data",
			"statics ok=" .. s .. "; ships ok=" .. h
			.. "; water type=" .. tostring(waterInfo))
	end

	if #staticOk == 0 then
		T:skip("template: static group",
			"no static type spawned; tried: "
			.. table.concat(STATIC_TYPES, ", "))
	else
		local stype = staticOk[1]
		T:run("template: static group", function()
			local p = anchor("Batumi"):getPoint()
			local t = Template.staticGroup(
				sides[coalition.side.BLUE], {
				{ name = PREFIX .. "st1", type = stype,
					x = 0, y = 0,
					heading = 0, rate = 100,
					canCargo = false },
				{ name = PREFIX .. "st2", type = stype,
					x = 10, y = 0,
					heading = 0, rate = 100,
					canCargo = false },
			})
			local res = t:spawn({ position = { x = p.x + 800,
				y = p.z + 800 } })
			for _, obj in ipairs(res or {}) do
				track(obj)
			end
			T:check(res ~= nil and #res == 2,
				"not all statics spawned")
			local s1 =
				StaticObject.getByName(PREFIX .. "st1")
			local s2 =
				StaticObject.getByName(PREFIX .. "st2")
			T:check(isAlive(s1) and isAlive(s2),
				"static objects missing")
			T:check(
				math.abs(s1:getPoint().x - (p.x + 800)) < 1
				and math.abs(s1:getPoint().z - (p.z + 800)) < 1,
				"st1 transform wrong")
			-- statics keep their relative offset from the
			-- group origin (first static at 0,0, rotation 0)
			T:check(
				math.abs(s2:getPoint().x - (p.x + 810)) < 1
				and math.abs(s2:getPoint().z - (p.z + 800)) < 1,
				"st2 offset wrong")
			for _, obj in ipairs({ s1, s2 }) do
				if obj ~= nil then
					pcall(obj.destroy, obj)
				end
			end
		end)
	end

	T:run("template: outfits", function()
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "out",
			units = {
				Template.aircraft("a", AIRCRAFT_TYPE,
					0, 0),
				Template.ground("g", GROUND_TYPE, 0, 0),
			} })
		local attrs = t:getAttributes()
		T:check(attrs["Air"] == true,
			"Air attribute missing")
		local counts = t:getUnitCounts()
		T:check(counts[AIRCRAFT_TYPE] == 1
			and counts[GROUND_TYPE] == 1,
			"unit counts wrong")
	end)

	T:run("template: payload", function()
		local batumi = anchor("Batumi")
		local spots = airbaseSpots(batumi)
		local pl = Template.payload({ fuel = 2000 })
		local t = Template.group(sides[coalition.side.BLUE], {
			name = PREFIX .. "pay",
			units = { Template.aircraft("u", AIRCRAFT_TYPE,
				0, 0, { payload = pl }) } },
			{ spawnType = Template.SpawnType.RAMP_COLD,
				allowedTermTypes = rampTypes(spots) })
		t:uncontrolled(true)
		local grp = t:spawnAtAirbase(batumi)
		track(grp)
		T:check(isAlive(grp), "spawn returned nil")
		local unit = grp:getUnit(1)
		T:check(matchSpot(spots, unit) ~= nil,
			"unit not on a parking spot")
		local fuel = unit:getFuel()
		T:check(fuel ~= nil and fuel < 0.99,
			"payload fuel not applied: "
			.. tostring(fuel))
		grp:destroy()
	end)

	if #shipOk == 0 then
		T:skip("template: ship spawn",
			shipSkipDetail(waterInfo))
	else
		local shipname = shipOk[1]
		T:run("template: ship spawn", function()
			local water = waterPoint(anchor("Batumi"))
			T:check(water ~= nil,
				"no deep water 40km west of Batumi")
			if water == nil then
				return
			end
			local t = Template.group(
				sides[coalition.side.BLUE], {
				name = PREFIX .. "ship",
				units = { Template.ship("hull", shipname,
					water.x, water.y,
					{ speed = 0 }) } })
			local grp = t:spawn()
			track(grp)
			T:check(isAlive(grp),
				"ship spawn returned nil")
		end)
	end

	registerDeckTest(T, shipOk, waterInfo)
end

function M.run(T)
	local theatre = env and env.mission and env.mission.theatre
	if theatre == nil
		or string.upper(theatre) ~= "CAUCASUS" then
		T:skip("template: caucasus theatre",
			"skipping template tests - wrong theatre ("
			.. tostring(theatre) .. ")")
		return
	end

	resolveSides(env.mission)
	registerSpawnTests(T)
	registerCollisionTests(T)

	T:after(30, "template: cleanup sweep", function()
		sweepGroups()
		for _, name in ipairs(spawned) do
			destroyByName(name)
		end
	end)
end

return M
