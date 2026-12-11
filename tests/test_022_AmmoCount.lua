#!/usr/bin/lua

require('busted.runner')()
require("dcsext")

local AmmoCount = dcsext.objects.AmmoCount

-- Canned Unit:getAmmo() payloads using the weapon description shape
-- DCS provides (api/dcs-world-api.lua stubs the weapon enumerators).
local function wpn(category, missileCategory)
	local desc = { category = category }
	if missileCategory then
		desc.missileCategory = missileCategory
	end
	return { desc = desc, count = 1 }
end

local function unit(payload)
	return {
		getAmmo = function() return payload end,
		isExist = function() return true end,
		getLife = function() return 1 end,
	}
end

local function deadUnit(payload)
	return {
		getAmmo = function() return payload end,
		isExist = function() return false end,
		getLife = function() return 0 end,
	}
end

-- Stub DCS Group: `units` is returned by getUnits(), `alive` is
-- reported by isExist(), mirroring dcsext.world.group.isAlive.
local function group(units, alive)
	return {
		isExist = function() return alive end,
		getUnits = function() return units end,
	}
end

local SHELL   = Weapon.Category.SHELL
local MISSILE = Weapon.Category.MISSILE
local ROCKET  = Weapon.Category.ROCKET
local BOMB    = Weapon.Category.BOMB
local TORPEDO = Weapon.Category.TORPEDO
local AAM     = Weapon.MissileCategory.AAM
local SAM     = Weapon.MissileCategory.SAM
local ANTI_SHIP = Weapon.MissileCategory.ANTI_SHIP
local CRUISE  = Weapon.MissileCategory.CRUISE

describe("objects.AmmoCount", function()
	test("categorizes a single-unit payload", function()
		local ammo = AmmoCount()
		assert.is_true(ammo:add(unit({
			wpn(SHELL),            -- gun rounds
			wpn(MISSILE, AAM),     -- air-to-air
			wpn(MISSILE, SAM),     -- surface-to-air
			wpn(BOMB),             -- bomb -> AG
			wpn(ROCKET),           -- rocket -> AG
			wpn(MISSILE, ANTI_SHIP),
			wpn(TORPEDO),
			wpn(MISSILE, CRUISE),
		})))

		assert.is.equal(1, ammo.totals.GUN.count)
		assert.is.equal(2, ammo.totals.AA.count)
		assert.is.equal(5, ammo.totals.AG.count)
	end)

	test("sums across all units passed in", function()
		local ammo = AmmoCount()
		ammo:add(unit({ wpn(SHELL) }))
		ammo:add(unit({ wpn(BOMB), wpn(BOMB) }))
		ammo:add(unit({ wpn(MISSILE, AAM) }))

		assert.is.equal(1, ammo.totals.GUN.count)
		assert.is.equal(1, ammo.totals.AA.count)
		assert.is.equal(2, ammo.totals.AG.count)
	end)

	test("ignores multi-count entries only if zero", function()
		local ammo = AmmoCount()
		ammo:add(unit({
			{ desc = { category = BOMB }, count = 4 },
			{ desc = { category = SHELL }, count = 38 },
		}))

		assert.is.equal(38, ammo.totals.GUN.count)
		assert.is.equal(4,  ammo.totals.AG.count)
	end)

	test("nil unit has no ammo", function()
		local ammo = AmmoCount()
		assert.is_true(ammo:add(nil))

		assert.is.equal(0, ammo.totals.AG.count)
	end)

	test("nil payload is a no-op", function()
		local ammo = AmmoCount()
		assert.is_false(ammo:add(unit(nil)))

		assert.is.equal(0, ammo.totals.AG.count)
	end)

	test("unit without a getAmmo method has no ammo", function()
		local ammo = AmmoCount()
		assert.is_true(ammo:add({}))

		assert.is.equal(0, ammo.totals.GUN.count)
		assert.is.equal(0, ammo.totals.AA.count)
		assert.is.equal(0, ammo.totals.AG.count)
	end)

	test("empty payload is known, totals stay zero", function()
		local ammo = AmmoCount()
		assert.is_true(ammo:add(unit({})))

		assert.is.equal(0, ammo.totals.GUN.count)
	end)

	test("dead unit has no ammo", function()
		local ammo = AmmoCount()
		assert.is_true(ammo:add(deadUnit({ wpn(SHELL) })))

		assert.is.equal(0, ammo.totals.GUN.count)
		assert.is_true(ammo.known)
	end)

	test("unknown ammo latches known until reset", function()
		local ammo = AmmoCount()
		ammo:add(unit({ wpn(SHELL) }))
		assert.is_true(ammo.known)

		ammo:add(unit(nil))
		assert.is_false(ammo.known)

		ammo:add(unit({ wpn(BOMB) }))
		assert.is_false(ammo.known)

		ammo:reset()
		assert.is_true(ammo.known)
		assert.is.equal(0, ammo.totals.GUN.count)
		assert.is.equal(0, ammo.totals.AA.count)
		assert.is.equal(0, ammo.totals.AG.count)
	end)

	test("addGroup accepts a unit array and returns nothing", function()
		local ammo = AmmoCount()
		assert.is_nil(ammo:addGroup({
			unit({ wpn(SHELL) }),
			unit({ wpn(BOMB) }),
		}))

		assert.is.equal(1, ammo.totals.GUN.count)
		assert.is.equal(1, ammo.totals.AG.count)
		assert.is_true(ammo.known)
	end)

	test("addGroup accepts a live group reference", function()
		local ammo = AmmoCount()
		ammo:addGroup(group({
			unit({ wpn(SHELL) }),
			unit({ wpn(MISSILE, AAM) }),
		}, true))

		assert.is.equal(1, ammo.totals.GUN.count)
		assert.is.equal(1, ammo.totals.AA.count)
		assert.is_true(ammo.known)
	end)

	test("addGroup skips a destroyed group", function()
		local ammo = AmmoCount()
		ammo:addGroup(group(nil, false))

		assert.is.equal(0, ammo.totals.GUN.count)
		assert.is.equal(0, ammo.totals.AA.count)
		assert.is.equal(0, ammo.totals.AG.count)
		assert.is_true(ammo.known)
	end)

	test("addGroup nil is a no-op", function()
		local ammo = AmmoCount()
		ammo:addGroup(nil)

		assert.is.equal(0, ammo.totals.AG.count)
		assert.is_true(ammo.known)
	end)

	test("entries without a category default to AG", function()
		local ammo = AmmoCount()
		ammo:add(unit({ { desc = {}, count = 1 } }))

		assert.is.equal(1, ammo.totals.AG.count)
		assert.is.equal(0, ammo.totals.AA.count)
		assert.is.equal(0, ammo.totals.GUN.count)
	end)

	test("instances keep independent totals", function()
		local ammo1 = AmmoCount()
		local ammo2 = AmmoCount()
		ammo1:add(unit({ wpn(SHELL) }))

		assert.is.equal(1, ammo1.totals.GUN.count)
		assert.is.equal(0, ammo2.totals.GUN.count)
	end)
end)
