-- SPDX-License-Identifier: LGPL-3.0
require 'busted.runner'()
require("dcsext")

local Template = dcsext.env.Template

local function stubDesc()
	stub(Unit, "getDescByName").invokes(function(typeName)
		if typeName == "A-10C" then
			return { category = Unit.Category.AIRPLANE }
		end
		if typeName == "F-16C" then
			return { category = Unit.Category.AIRPLANE, Kab = 1 }
		end
		if typeName == "UH-1H" then
			return { category = Unit.Category.HELICOPTER }
		end
		if typeName == "M1A2" then
			return { category = Unit.Category.GROUND_UNIT }
		end
		if typeName == "CVN-73" then
			return { category = Unit.Category.SHIP }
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
		local t = Template.static(1, { name = "Dump", _type = "Ammo dump",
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
			name = "Dump", _type = "Ammo dump", x = 1, y = 2,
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