-- SPDX-License-Identifier: LGPL-3.0
require 'busted.runner'()
require("dcsext")

local Template = dcsext.env.Template

local function stubDesc()
	stub(Unit, "getDescByName").invokes(function(typeName)
		if typeName == "A-10C" then
			return { category = Unit.Category.AIRPLANE,
				attributes = { Air = 1, Planes = 1 } }
		end
		if typeName == "F-16C" then
			return { category = Unit.Category.AIRPLANE, Kab = 1,
				attributes = { Air = 1, Refueling = 1 } }
		end
		if typeName == "UH-1H" then
			return { category = Unit.Category.HELICOPTER,
				attributes = { Air = 1, Helicopters = 1 } }
		end
		if typeName == "M1A2" then
			return { category = Unit.Category.GROUND_UNIT,
				attributes = { ["Ground vehicles"] = 1,
					Tanks = 1 } }
		end
		if typeName == "CVN-73" then
			return { category = Unit.Category.SHIP }
		end
		if typeName == "Ammo dump" then
			return { attributes = { Structures = 1 } }
		end
		return nil
	end)
end

local function stubCoalition()
	stub(coalition, "getCountryCoalition").invokes(function(countryid)
		if countryid == 1 then
			return coalition.side.RED
		end
		if countryid == 2 then
			return coalition.side.BLUE
		end
		return nil
	end)
end

describe("Template construction", function()
	before_each(function()
		stubDesc()
	end)

	test("positional", function()
		local t = Template(1, Unit.Category.GROUND_UNIT, { name = "G" })
		assert.is.equal(1, t.countryid)
		assert.is.equal(Unit.Category.GROUND_UNIT, t.category)
		assert.is.equal("G", t.data.name)
	end)

	test("table form", function()
		local t = Template({ countryid = 2, category = Unit.Category.SHIP,
			data = { name = "S" }, uniqueNames = true })
		assert.is.equal(2, t.countryid)
		assert.is_true(t.uniqueNames)
	end)

	test("group factory infers category", function()
		local t = Template.group(1, {
			name = "Flight",
			units = {
				{ name = "u1", type = "F-16C", x = 0, y = 0 },
			},
		})
		assert.is.equal(Unit.Category.AIRPLANE, t.category)
	end)

	test("static factory", function()
		local t = Template.static(1, { name = "Dump", type = "Ammo dump",
			x = 1, y = 2 })
		assert.is.equal(Unit.Category.STRUCTURE, t.category)
	end)
end)

describe("helpers", function()
	before_each(function()
		stubDesc()
	end)

	test("aircraft defaults and afterburning", function()
		local u1 = Template.aircraft("u1", "A-10C", 0, 0)
		local u2 = Template.aircraft("u2", "F-16C", 0, 0)
		assert.is.equal(AI.Skill.EXCELLENT, u1.skill)
		assert.is.equal(3048, u1.alt)
		assert.is.near(250 * 1852 / 3600, u1.speed, 1e-9)
		assert.is.near(350 * 1852 / 3600, u2.speed, 1e-9)
	end)

	test("helicopter defaults", function()
		local u = Template.helicopter("h1", "UH-1H", 0, 0)
		assert.is.equal(304.8, u.alt)
		assert.is.near(80 * 1852 / 3600, u.speed, 1e-9)
	end)

	test("ground defaults", function()
		local u = Template.ground("g1", "M1A2", 0, 0)
		assert.is.equal(AI.Skill.EXCELLENT, u.skill)
		assert.is.equal(0, u.alt)
		assert.is.equal(0, u.speed)
	end)

	test("ship defaults", function()
		local u = Template.ship("s1", "CVN-73", 0, 0)
		assert.is.equal(AI.Skill.EXCELLENT, u.skill)
		assert.is.equal(0, u.alt)
		assert.is.equal(10, u.speed)
	end)

	test("invalid type errors", function()
		assert.has_error(function()
			Template.aircraft("x", "NOPE", 0, 0)
		end)
	end)

	test("custom fields merge", function()
		local u = Template.aircraft("u", "A-10C", 0, 0, {
			extra = { uncontrolled = true, psi = 0.25 },
			callsign = "A",
		})
		assert.is_true(u.uncontrolled)
		assert.is.equal(0.25, u.psi)
		assert.is.equal("A", u.callsign)
	end)
end)

describe("spawn", function()
	local captured

	before_each(function()
		stubDesc()
		stubCoalition()
		captured = nil
		stub(coalition, "addGroup").invokes(function(coa, cat, data)
			captured = { coa = coa, cat = cat, data = data }
			return "GROUP"
		end)
		stub(coalition, "addStaticObject").invokes(function(country, data)
			captured = { country = country, data = data }
			return "STATIC"
		end)
	end)

	test("group spawn clones data", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u1", type = "A-10C", x = 1, y = 2,
				alt = 100, heading = 0.5 } },
		})
		local obj = t:spawn()
		assert.is.equal("GROUP", obj)
		assert.is.equal(1, captured.coa)
		assert.is.equal("G", captured.data.name)
		captured.data.name = "CHANGED"
		captured.data.units[1].x = 999
		assert.is.equal("G", t.data.name)
		assert.is.equal(1, t.data.units[1].x)
	end)

	test("transform about first unit", function()
		local t = Template.group(1, {
			name = "G",
			units = {
				{ name = "u1", type = "A-10C", x = 10, y = 20 },
				{ name = "u2", type = "A-10C", x = 20, y = 20 },
			},
		})
		t:spawn({ rotation = math.pi / 2,
			position = { x = 100, y = 200 } })
		assert.is.equal(100, captured.data.units[1].x)
		assert.is.equal(200, captured.data.units[1].y)
		assert.is.equal(100, captured.data.units[2].x)
		assert.is.equal(210, captured.data.units[2].y)
	end)

	test("heading sets each unit", function()
		local t = Template.group(1, {
			name = "G",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0,
					heading = 0.1 },
				{ name = "u2", type = "A-10C", x = 0, y = 0,
					heading = 0.2 },
			},
		})
		t:spawn({ heading = 1.23 })
		assert.is.equal(1.23, captured.data.units[1].heading)
		assert.is.equal(1.23, captured.data.units[2].heading)
	end)

	test("rotation wraps heading past 2pi", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u1", type = "A-10C", x = 0, y = 0,
				heading = 6.0 } },
		})
		t:spawn({ rotation = 1.0 })
		assert.is.near(6.0 + 1.0 - 2 * math.pi,
			captured.data.units[1].heading, 1e-9)
	end)

	test("position missing y keeps origin", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u1", type = "A-10C", x = 10, y = 20 } },
		})
		t:spawn({ position = { x = 100 } })
		assert.is.equal(100, captured.data.units[1].x)
		assert.is.equal(20, captured.data.units[1].y)
	end)

	test("alt override", function()
		local t = Template.group(1, {
			name = "G",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0,
					alt = 100 },
			},
		})
		t:spawn({ alt = 5000 })
		assert.is.equal(5000, captured.data.units[1].alt)
		assert.is.equal(100, t.data.units[1].alt)
	end)

	test("static spawn", function()
		local t = Template.static(1, {
			name = "Dump", type = "Ammo dump", x = 1, y = 2,
			heading = 0.5 })
		local obj = t:spawn({ position = { x = 10, y = 20 },
			heading = 1.0 })
		assert.is.equal("STATIC", obj)
		assert.is.equal(10, captured.data.x)
		assert.is.equal(20, captured.data.y)
		assert.is.equal(1.0, captured.data.heading)
	end)

	test("unique names format", function()
		local t = Template.group(1, {
			name = "Flight",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
				{ name = "u2", type = "A-10C", x = 0, y = 0 },
			},
		}, { uniqueNames = true })
		t:spawn()
		assert.is.equal("Flight_red_1", captured.data.name)
		assert.is.equal("Flight_red_1:1", captured.data.units[1].name)
		assert.is.equal("Flight_red_1:2", captured.data.units[2].name)
		t:spawn()
		assert.is.equal("Flight_red_2", captured.data.name)
	end)

	test("unique names fallback side token", function()
		local t = Template.group(99, {
			name = "G",
			units = { { name = "u", type = "A-10C", x = 0, y = 0 } },
		}, { uniqueNames = true })
		t:spawn()
		assert.is_not_nil(string.match(captured.data.name,
			"^G_99_%d+$"))
	end)

	test("route attachment", function()
		local route = dcsext.ai.Route(true, {})
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u", type = "A-10C", x = 0, y = 0 } },
		})
		t:setRoute(route)
		t:spawn()
		assert.is.table(captured.data.route)
		assert.is.table(captured.data.route.points)
	end)

	test("uncontrolled aircraft only", function()
		local t = Template.group(1, {
			name = "G",
			units = {
				{ name = "a", type = "A-10C", x = 0, y = 0 },
				{ name = "g", type = "M1A2", x = 0, y = 0 },
			},
		})
		t:uncontrolled(true)
		t:spawn()
		assert.is_true(captured.data.uncontrolled)
	end)

	test("custom fields preserved", function()
		local t = Template.group(1, {
			name = "G", uncontrolled = true,
			units = { { name = "u", type = "A-10C", x = 0, y = 0,
				uncontrolled = true } },
		})
		t:spawn()
		assert.is_true(captured.data.uncontrolled)
		assert.is_true(captured.data.units[1].uncontrolled)
	end)

	test("clone carries state", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u", type = "A-10C", x = 0, y = 0 } },
		}, { uniqueNames = true })
		t:uncontrolled(true)
		local r = dcsext.ai.Route(true, {})
		t:setRoute(r)
		local c = t:clone()
		assert.is_true(c.uniqueNames)
		assert.is_not.equal(t.route, c.route)
		assert.is.equal(#t.route.waypoints, #c.route.waypoints)
		assert.is_true(c._uncontrolled)
	end)
end)

describe("static group", function()
	local captured
	before_each(function()
		stubCoalition()
		captured = {}
		stub(coalition, "addStaticObject").invokes(function(country, data)
			table.insert(captured, { country = country, data = data })
			return "STATIC"
		end)
	end)

	test("spawns all statics", function()
		local t = Template.staticGroup(1, {
			{ name = "A", type = "Ammo dump", x = 1, y = 2 },
			{ name = "B", type = "Ammo dump", x = 3, y = 4 },
		})
		local res = t:spawn()
		assert.is.equal(2, #captured)
		assert.is.equal(2, #res)
		assert.is.equal("A", captured[1].data.name)
		assert.is.equal("B", captured[2].data.name)
	end)

	test("transform applies to all", function()
		local t = Template.staticGroup(1, {
			{ name = "A", type = "Ammo dump", x = 0, y = 0 },
			{ name = "B", type = "Ammo dump", x = 10, y = 0 },
		})
		t:spawn({ rotation = math.pi / 2,
			position = { x = 100, y = 200 } })
		assert.is.equal(100, captured[1].data.x)
		assert.is.equal(200, captured[1].data.y)
		assert.is.equal(100, captured[2].data.x)
		assert.is.equal(210, captured[2].data.y)
	end)

	test("unique names distinct", function()
		local t = Template.staticGroup(1, {
			{ name = "A", type = "Ammo dump", x = 0, y = 0 },
			{ name = "B", type = "Ammo dump", x = 0, y = 0 },
		}, { uniqueNames = true })
		t:spawn()
		assert.is_not_nil(string.match(captured[1].data.name,
			"^A_red_%d+:%d+$"))
		assert.is_not_nil(string.match(captured[2].data.name,
			"^B_red_%d+:%d+$"))
	end)

	test("unique names distinct for same base name", function()
		local t = Template.staticGroup(1, {
			{ name = "A", type = "Ammo dump", x = 0, y = 0 },
			{ name = "A", type = "Ammo dump", x = 10, y = 0 },
		}, { uniqueNames = true })
		t:spawn()
		local n1 = captured[1].data.name
		local n2 = captured[2].data.name
		assert.is_not_nil(string.match(n1, "^A_red_%d+:%d+$"))
		assert.is_not_nil(string.match(n2, "^A_red_%d+:%d+$"))
		assert.is_not.equal(n1, n2)
	end)

	test("explicit statics argument wins over opts.statics", function()
		local defs = {
			{ name = "A", type = "Ammo dump", x = 0, y = 0 },
		}
		local other = {
			{ name = "B", type = "Ammo dump", x = 0, y = 0 },
		}
		local t = Template.staticGroup(1, defs, { statics = other })
		t:spawn()
		assert.is.equal(1, #captured)
		assert.is.equal("A", captured[1].data.name)
	end)

	test("clone is independent", function()
		local t = Template.staticGroup(1, {
			{ name = "A", type = "Ammo dump", x = 0, y = 0 },
		})
		local c = t:clone()
		c.statics[1].name = "CHANGED"
		assert.is.equal("A", t.statics[1].name)
	end)
end)

describe("template outfits", function()
	before_each(function()
		stubDesc()
	end)

	test("union across a mixed-type group", function()
		local t = Template.group(1, {
			name = "G",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
				{ name = "u2", type = "UH-1H", x = 0, y = 0 },
				{ name = "u3", type = "F-16C", x = 0, y = 0 },
			},
		})
		local attrs = t:getAttributes()
		assert.is_true(attrs["Air"])
		assert.is_true(attrs["Planes"])
		assert.is_true(attrs["Helicopters"])
		assert.is_true(attrs["Refueling"])
		assert.is_nil(attrs["Tanks"])
	end)

	test("attribute values normalized to true", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u1", type = "A-10C", x = 0, y = 0 } },
		})
		assert.is_true(t:getAttributes()["Planes"])
	end)

	test("desc without attributes contributes nothing", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u1", type = "CVN-73", x = 0, y = 0 } },
		})
		assert.is_same({}, t:getAttributes())
		assert.is_same({ ["CVN-73"] = 1 }, t:getUnitCounts())
	end)

	test("unknown-desc units counted but not merged", function()
		local t = Template(1, Unit.Category.GROUND_UNIT, {
			name = "G",
			units = {
				{ name = "u1", type = "M1A2", x = 0, y = 0 },
				{ name = "u2", type = "NOPE", x = 0, y = 0 },
			},
		})
		assert.is_same({ M1A2 = 1, NOPE = 1 }, t:getUnitCounts())
		assert.is_true(t:getAttributes()["Tanks"])
	end)

	test("single static template is counted", function()
		local t = Template.static(1, { name = "D",
			type = "Ammo dump", x = 0, y = 0 })
		assert.is_same({ ["Ammo dump"] = 1 }, t:getUnitCounts())
		assert.is_true(t:getAttributes()["Structures"])
	end)

	test("static group consolidation and counting", function()
		local t = Template.staticGroup(1, {
			{ name = "A", type = "Ammo dump", x = 0, y = 0 },
			{ name = "B", type = "Ammo dump", x = 1, y = 0 },
			{ name = "C", type = "Watch tower", x = 2, y = 0 },
		})
		assert.is_true(t:getAttributes()["Structures"])
		assert.is_same({ ["Ammo dump"] = 2,
			["Watch tower"] = 1 }, t:getUnitCounts())
	end)

	test("data units and statics walk together", function()
		local t = Template(1, Unit.Category.GROUND_UNIT, {
			name = "G",
			units = { { name = "u1", type = "M1A2", x = 0, y = 0 } },
		}, { statics = {
			{ name = "A", type = "Ammo dump", x = 1, y = 0 },
		} })
		assert.is_same({ M1A2 = 1, ["Ammo dump"] = 1 },
			t:getUnitCounts())
		local attrs = t:getAttributes()
		assert.is_true(attrs["Tanks"])
		assert.is_true(attrs["Structures"])
	end)

	test("entries without a type string are skipped", function()
		local t = Template(1, Unit.Category.GROUND_UNIT, {
			name = "G",
			units = {
				{ name = "u1", x = 0, y = 0 },
				"junk",
				{ name = "u2", type = "M1A2", x = 0, y = 0 },
			},
		})
		assert.is_same({ M1A2 = 1 }, t:getUnitCounts())
	end)

	test("counts sum to unit count", function()
		local t = Template.group(1, {
			name = "G",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
				{ name = "u2", type = "A-10C", x = 0, y = 0 },
				{ name = "u3", type = "M1A2", x = 0, y = 0 },
				{ name = "u4", type = "NOPE", x = 0, y = 0 },
			},
		})
		local counts = t:getUnitCounts()
		local total = 0
		for _, n in pairs(counts) do
			total = total + n
		end
		assert.is.equal(4, total)
	end)

	test("empty template yields empty tables", function()
		local t = Template(1, Unit.Category.GROUND_UNIT)
		assert.is_same({}, t:getAttributes())
		assert.is_same({}, t:getUnitCounts())
		local s = Template.staticGroup(1, {})
		assert.is_same({}, s:getAttributes())
		assert.is_same({}, s:getUnitCounts())
	end)

	test("summaries are snapshots of construction", function()
		local t = Template.group(1, {
			name = "G",
			units = {
				{ name = "u1", type = "M1A2", x = 0, y = 0 },
				{ name = "u2", type = "M1A2", x = 0, y = 0 },
			},
		})
		local c = t:clone()
		t:addUnit({ name = "u3", type = "F-16C", x = 0, y = 0 })
		t.data.units[1].type = "F-16C"
		c.data.units[2].type = "UH-1H"
		assert.is_same({ M1A2 = 2 }, t:getUnitCounts())
		assert.is_same({ M1A2 = 2 }, c:getUnitCounts())
		assert.is_nil(t:getAttributes()["Refueling"])
		assert.is_nil(c:getAttributes()["Helicopters"])
	end)

	test("getter copies cannot corrupt the summaries", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u1", type = "M1A2", x = 0, y = 0 } },
		})
		local attrs = t:getAttributes()
		attrs["Tanks"] = false
		attrs["NEW"] = true
		local counts = t:getUnitCounts()
		counts["M1A2"] = 99
		assert.is_true(t:getAttributes()["Tanks"])
		assert.is_nil(t:getAttributes()["NEW"])
		assert.is.equal(1, t:getUnitCounts()["M1A2"])
	end)

	test("clone recomputes summaries independently", function()
		local t = Template.group(1, {
			name = "G",
			units = { { name = "u1", type = "A-10C", x = 0, y = 0 } },
		})
		local c = t:clone()
		assert.is_true(t:getAttributes()["Planes"])
		assert.is_true(c:getAttributes()["Planes"])
		assert.is_not.equal(t:getAttributes(), c:getAttributes())
		assert.is_not.equal(t:getUnitCounts(), c:getUnitCounts())
	end)
end)

describe("payload helpers", function()
	before_each(function()
		stubDesc()
	end)

	test("pylon and payload normalization", function()
		Template.registerPayloadAlias("AIM-9X", "{AIM-9X}")
		local p = Template.pylon("AIM-9X", { foo = 1 })
		assert.is.equal("{AIM-9X}", p.CLSID)
		assert.is.equal(1, p.settings.foo)

		local payload = Template.payload({
			fuel = 1000,
			gun = 50,
			pylons = {
				[2] = "{Mk82}",
				[3] = Template.pylon("{GBU-12}"),
			},
		})
		assert.is.equal(1000, payload.fuel)
		assert.is.equal(50, payload.gun)
		assert.is.equal(2, payload.pylons[2].num)
		assert.is.equal("{Mk82}", payload.pylons[2].CLSID)
		assert.is.equal(3, payload.pylons[3].num)
		assert.is.equal("{GBU-12}", payload.pylons[3].CLSID)
	end)

	test("pylon unknown string is CLSID", function()
		local p = Template.pylon("{UNKNOWN}")
		assert.is.equal("{UNKNOWN}", p.CLSID)
	end)

	test("invalid pylon errors", function()
		assert.has_error(function()
			Template.payload({ pylons = { [1] = 123 } })
		end)
		assert.has_error(function()
			Template.payload({ pylons = { [1] = { foo = 1 } } })
		end)
	end)

	test("aircraft embeds payload", function()
		local pl = Template.payload({ fuel = 10 })
		local u = Template.aircraft("u", "A-10C", 0, 0, { payload = pl })
		assert.is.equal(10, u.payload.fuel)
	end)
end)

describe("parking", function()
	local function makeAirbase(spots)
		return {
			getParking = function(available)
				local result = {}
				for _, spot in ipairs(spots) do
					if available == nil or available == true or
					   not spot.taken then
						table.insert(result, spot)
					end
				end
				return result
			end,
		}
	end

	test("parkUnit edits fields", function()
		local spot = {
			Term_Index = 246,
			Term_Type = 72,
			Term_Index_0 = -1,
			Term_Details = { id = "A05" },
			vTerminalPos = { x = 10, y = 20, z = 30 },
		}
		local airbase = makeAirbase({ spot })
		local unit = { name = "Viper", heading = 1.5, alt = 5 }
		local selected = Template.parkUnit(unit, airbase, spot)
		assert.is.equal(spot, selected)
		assert.is.equal(10, unit.x)
		assert.is.equal(30, unit.y)
		assert.is.equal(20, unit.alt)
		assert.is.equal(246, unit.parking)
		assert.is_nil(unit.parking_id)
		assert.is.equal(1.5, unit.heading)
	end)

	test("parkUnit selects first available", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 40,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local spot2 = {
			Term_Index = 2, Term_Type = 72,
			Term_Details = {},
			vTerminalPos = { x = 4, y = 5, z = 6 },
		}
		local airbase = makeAirbase({ spot1, spot2 })
		local unit = { name = "Helo" }
		Template.parkUnit(unit, airbase, nil, {
			allowedTermTypes = { 72 },
		})
		assert.is.equal(4, unit.x)
		assert.is.equal(6, unit.y)
		assert.is.equal(2, unit.parking)
	end)

	test("parkUnits errors on shortage", function()
		local airbase = makeAirbase({})
		local units = { { name = "u1" }, { name = "u2" } }
		assert.has_error(function()
			Template.parkUnits(units, airbase)
		end)
	end)

	test("parkUnits assigns in order", function()
		local spots = {
			{ Term_Index = 10, Term_Type = 72,
				Term_Details = {},
				vTerminalPos = { x = 1, y = 2, z = 3 } },
			{ Term_Index = 11, Term_Type = 72,
				Term_Details = {},
				vTerminalPos = { x = 4, y = 5, z = 6 } },
		}
		local airbase = makeAirbase(spots)
		local units = { { name = "u1" }, { name = "u2" } }
		Template.parkUnits(units, airbase)
		assert.is.equal(10, units[1].parking)
		assert.is.equal(11, units[2].parking)
	end)

	test("parkUnit heading override", function()
		local spot = {
			Term_Index = 1, Term_Type = 72,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local airbase = makeAirbase({ spot })
		local unit = { name = "u", heading = 0.5 }
		Template.parkUnit(unit, airbase, spot, { heading = 1.25 })
		assert.is.equal(1.25, unit.heading)
	end)

	test("allowedTermTypes as set", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 40,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local spot2 = {
			Term_Index = 2, Term_Type = 72,
			Term_Details = {},
			vTerminalPos = { x = 4, y = 5, z = 6 },
		}
		local airbase = makeAirbase({ spot1, spot2 })
		local unit = { name = "u" }
		Template.parkUnit(unit, airbase, nil, {
			allowedTermTypes = { [72] = true },
		})
		assert.is.equal(2, unit.parking)
	end)

	test("TO_AC false spots still used", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 72, TO_AC = false,
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local spot2 = {
			Term_Index = 2, Term_Type = 72,
			vTerminalPos = { x = 4, y = 5, z = 6 },
		}
		local airbase = makeAirbase({ spot1, spot2 })
		local unit = { name = "u" }
		Template.parkUnit(unit, airbase, nil, {
			allowedTermTypes = { 72 },
		})
		-- TO_AC only marks take-off capability; real map data
		-- has it false on usable parking spots
		assert.is.equal(1, unit.parking)
	end)

	test("no parking spots errors", function()
		local airbase = makeAirbase({})
		local unit = { name = "u" }
		assert.has_error(function()
			Template.parkUnit(unit, airbase, nil)
		end)
	end)
end)

describe("spawnAtAirbase", function()
	local captured
	before_each(function()
		stubDesc()
		stubCoalition()
		captured = nil
		stub(coalition, "addGroup").invokes(function(coa, cat, data)
			captured = { coa = coa, cat = cat, data = data }
			return "GROUP"
		end)
	end)

	local function makeAirbase(spots, id)
		return {
			getParking = function(_available)
				return spots
			end,
			getPoint = function()
				return { x = 0, y = 0, z = 0 }
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return id or 4
			end,
		}
	end

	test("uses instance filter", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 40,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local spot2 = {
			Term_Index = 2, Term_Type = 72,
			Term_Details = {},
			vTerminalPos = { x = 4, y = 5, z = 6 },
		}
		local airbase = {
			getParking = function(_available)
				return { spot1, spot2 }
			end,
			getPoint = function()
				return { x = 0, y = 0, z = 0 }
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return 4
			end,
		}
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { allowedTermTypes = { 72 } })
		t:spawnAtAirbase(airbase)
		assert.is.equal(4, captured.data.units[1].x)
		assert.is.equal(6, captured.data.units[1].y)
		assert.is.equal(2, captured.data.units[1].parking)
	end)

	test("set and get allowedTermTypes", function()
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		})
		t:setAllowedTermTypes({ 72, 104 })
		assert.is.same({ 72, 104 }, t:getAllowedTermTypes())
		t:setAllowedTermTypes(nil)
		assert.is_nil(t:getAllowedTermTypes())
	end)

	test("clone carries allowedTermTypes", function()
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { allowedTermTypes = { 72 } })
		local c = t:clone()
		assert.is.same({ 72 }, c:getAllowedTermTypes())
	end)

	test("spawnType hot creates route", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 72,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local airbase = {
			getPoint = function()
				return dcsext.vector.Vec3.new(0, 0, 0)
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return 4
			end,
			getParking = function(_available)
				return { spot1 }
			end,
		}
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { spawnType = Template.SpawnType.RAMP_HOT })
		t:spawnAtAirbase(airbase)
		assert.is.table(captured.data.route)
		assert.is.equal("TakeOffParkingHot",
			captured.data.route.points[1].type)
		assert.is.equal(4,
			captured.data.route.points[1].airdromeId)
	end)

	test("spawnType ground cold creates route", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 40,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local airbase = {
			getPoint = function()
				return dcsext.vector.Vec3.new(0, 0, 0)
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return 4
			end,
			getParking = function(_available)
				return { spot1 }
			end,
		}
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { spawnType = Template.SpawnType.GROUND_COLD })
		t:spawnAtAirbase(airbase)
		assert.is.equal("TakeOffGround",
			captured.data.route.points[1].type)
	end)

	test("empty attached route gets takeoff waypoint", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 72,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local airbase = {
			getPoint = function()
				return dcsext.vector.Vec3.new(0, 0, 0)
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return 4
			end,
			getParking = function(_available)
				return { spot1 }
			end,
		}
		local route = dcsext.ai.Route(true, {})
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { spawnType = Template.SpawnType.RAMP_HOT })
		t:setRoute(route)
		t:spawnAtAirbase(airbase)
		assert.is.table(captured.data.route)
		assert.is.equal(1, #captured.data.route.points)
		assert.is.equal("From Parking Area Hot",
			captured.data.route.points[1].action)
		assert.is.equal(0, #route.waypoints)
	end)

	test("explicit opts override instance filter", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 40,
			Term_Details = {},
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local spot2 = {
			Term_Index = 2, Term_Type = 72,
			Term_Details = {},
			vTerminalPos = { x = 4, y = 5, z = 6 },
		}
		local airbase = {
			getParking = function(_available)
				return { spot1, spot2 }
			end,
			getPoint = function()
				return { x = 0, y = 0, z = 0 }
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return 4
			end,
		}
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { allowedTermTypes = { 72 } })
		t:spawnAtAirbase(airbase, { allowedTermTypes = { 40 } })
		assert.is.equal(1, captured.data.units[1].x)
		assert.is.equal(3, captured.data.units[1].y)
		assert.is.equal(1, captured.data.units[1].parking)
	end)

	test("parked aircraft alt equals terminal elevation", function()
		local spot = {
			Term_Index = 1, Term_Type = 72,
			vTerminalPos = { x = 4, y = 5, z = 6 },
		}
		local airbase = {
			getParking = function(_available)
				return { spot }
			end,
			getPoint = function()
				return { x = 0, y = 0, z = 0 }
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return 4
			end,
		}
		local t = Template.group(1, {
			name = "F",
			units = { Template.aircraft("u", "A-10C", 0, 0) },
		})
		t:spawnAtAirbase(airbase)
		assert.is.equal(5, captured.data.units[1].alt)
		assert.is.equal(1, captured.data.units[1].parking)
	end)

	test("default takeoff waypoint lands on first spot", function()
		local spot1 = {
			Term_Index = 1, Term_Type = 72,
			vTerminalPos = { x = 4, y = 5, z = 6 },
		}
		local spot2 = {
			Term_Index = 2, Term_Type = 72,
			vTerminalPos = { x = 7, y = 8, z = 9 },
		}
		local airbase = {
			getParking = function(_available)
				return { spot1, spot2 }
			end,
			getDesc = function()
				return { category = Airbase.Category.AIRDROME }
			end,
			getID = function()
				return 4
			end,
			getPoint = function()
				return { x = 0, y = 0, z = 0 }
			end,
		}
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { spawnType = Template.SpawnType.RAMP_COLD })
		t:spawnAtAirbase(airbase)
		local wp = captured.data.route.points[1]
		assert.is.equal(4, wp.x)
		assert.is.equal(6, wp.y)
		assert.is.equal(4, wp.airdromeId)
		assert.is.equal("From Parking Area", wp.action)
	end)

	test("carrier spawn auto-assigns deck spot", function()
		local airbase = {
			getDesc = function()
				return { category = Airbase.Category.SHIP }
			end,
			getPoint = function()
				return { x = 100, y = 1, z = 200 }
			end,
			getID = function()
				return 7
			end,
			getParking = function(_available)
				error("getParking must not be called for ships")
			end,
		}
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0,
					alt = 3048 },
			},
		})
		t:spawnAtAirbase(airbase)
		local unit = captured.data.units[1]
		assert.is.equal(100, unit.x)
		assert.is.equal(200, unit.y)
		assert.is_nil(unit.parking)
		assert.is_nil(unit.alt)
		local wp = captured.data.route.points[1]
		assert.is.equal(7, wp.linkUnit)
		assert.is.equal(7, wp.helipadId)
		assert.is_nil(wp.airdromeId)
		assert.is.equal("From Parking Area", wp.action)
	end)

	test("shared route fixed per spawn without mutation", function()
		local spot = {
			Term_Index = 1, Term_Type = 72,
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local wpt = dcsext.ai.Waypoint({ x = 10, y = 20 },
			dcsext.ai.Waypoint.wpType.TURNING_POINT)
		local route = dcsext.ai.Route(true, { wpt })
		local function makeTpl()
			local t = Template.group(1, {
				name = "F",
				units = {
					{ name = "u1", type = "A-10C",
						x = 0, y = 0 },
				},
			}, { spawnType = Template.SpawnType.RAMP_COLD })
			t:setRoute(route)
			return t
		end

		makeTpl():spawnAtAirbase(makeAirbase({ spot }, 4))
		local wp1 = captured.data.route.points[1]
		assert.is.equal(4, wp1.airdromeId)
		assert.is.equal("From Parking Area", wp1.action)
		assert.is.equal(10, captured.data.route.points[2].x)

		makeTpl():spawnAtAirbase(makeAirbase({ spot }, 5))
		local wp2 = captured.data.route.points[1]
		assert.is.equal(5, wp2.airdromeId)
		assert.is.equal("From Parking Area", wp2.action)

		-- the shared route itself is never modified
		assert.is.equal(1, #route.waypoints)
		assert.is.equal(dcsext.ai.Waypoint.wpType.TURNING_POINT,
			route.waypoints[1].type)
		assert.is_nil(route.waypoints[1].airdromeId)
	end)

	test("attached takeoff waypoint gets missing link key", function()
		local spot = {
			Term_Index = 1, Term_Type = 72,
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local wpt = dcsext.ai.Waypoint({ x = 0, y = 0 },
			dcsext.ai.Waypoint.wpType.TAKEOFF_PARKING)
		local route = dcsext.ai.Route(true, { wpt })
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { spawnType = Template.SpawnType.RAMP_COLD })
		t:setRoute(route)
		t:spawnAtAirbase(makeAirbase({ spot }, 4))
		local wp = captured.data.route.points[1]
		assert.is.equal(1, #captured.data.route.points)
		assert.is.equal(4, wp.airdromeId)
		-- the caller's waypoint is untouched
		assert.is_nil(wpt.airdromeId)
	end)

	test("complete takeoff waypoint untouched", function()
		local spot = {
			Term_Index = 1, Term_Type = 72,
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local airbase = makeAirbase({ spot }, 4)
		local wpt = dcsext.ai.Waypoint.createLandingTakeoff(
			airbase, dcsext.ai.Waypoint.wpType.TAKEOFF_PARKING, 0)
		wpt:setPoint({ x = 99, y = 99 },
			dcsext.ai.Waypoint.wpType.TAKEOFF_PARKING)
		local route = dcsext.ai.Route(true, { wpt })
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		}, { spawnType = Template.SpawnType.RAMP_COLD })
		t:setRoute(route)
		t:spawnAtAirbase(airbase)
		local wp = captured.data.route.points[1]
		assert.is.equal(1, #captured.data.route.points)
		assert.is.equal(4, wp.airdromeId)
		assert.is.equal(99, wp.x)
		assert.is.equal(4, wpt.airdromeId)
	end)

	test("no spawnType builds default route", function()
		local spot = {
			Term_Index = 1, Term_Type = 72,
			vTerminalPos = { x = 1, y = 2, z = 3 },
		}
		local t = Template.group(1, {
			name = "F",
			units = {
				{ name = "u1", type = "A-10C", x = 0, y = 0 },
			},
		})
		t:spawnAtAirbase(makeAirbase({ spot }, 4))
		local wp = captured.data.route.points[1]
		assert.is.equal(dcsext.ai.Waypoint.wpType.TAKEOFF_PARKING,
			wp.type)
		assert.is.equal("From Parking Area", wp.action)
		assert.is.equal(4, wp.airdromeId)
	end)
end)
