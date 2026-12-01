#!/usr/bin/lua

require 'busted.runner'()
require("dcsext")

describe("validate dcsext.world", function()
	test("coalition", function()
		assert.is.equal(dcsext.world.getCoalitionEnemy(1), 2)
		assert.is.equal(dcsext.world.getCoalitionString(1), "red")
		assert.is_true(dcsext.world.isEnemy(coalition.side.RED,
						   coalition.side.BLUE))
		assert.is_false(dcsext.world.isEnemy(coalition.side.RED,
						    coalition.side.NEUTRAL))
	end)

	test("markID", function()
		local markid = dcsext.world.getNextMarkID()
		assert.is.equal(dcsext.world.getCurrentMarkID(), markid)
	end)

	test("", function()
		local position = {
			p = {x = 0, y = 0, z = 0},
			x = {x = 0, y = 0.34, z = 1},
			y = {x = 1, y = 1, z = 1},
			z = {x = 1, y = 1, z = 1},
		}

		assert.is.near(dcsext.world.unit.getHeading(position),
				1.571, 0.001)
		assert.is.near(dcsext.world.unit.getPitch(position),
				0.347, 0.001)
	end)

	test("getMach", function()
		-- At sea level (ps == P0) the Mach number equals cas / a0.
		assert.is.near(dcsext.world.unit.getMach(100, 101325),
				100 / 340.2778, 0.000001)
		assert.is.near(dcsext.world.unit.getMach(250, 101325),
				250 / 340.2778, 0.000001)
		-- Lower static pressure (higher altitude) yields a higher
		-- Mach number for the same calibrated airspeed.
		assert.is_true(dcsext.world.unit.getMach(250, 70000) >
			       dcsext.world.unit.getMach(250, 101325))
	end)

	test("unit isAlive", function()
		local function unit(exist, life)
			return {
				isExist = function() return exist end,
				getLife = function() return life end,
			}
		end

		assert.is_false(dcsext.world.unit.isAlive(nil))
		assert.is_false(dcsext.world.unit.isAlive(unit(false, 1)))
		assert.is_false(dcsext.world.unit.isAlive(unit(true, 0)))
		assert.is_false(dcsext.world.unit.isAlive(unit(true, 0.9)))
		assert.is_true(dcsext.world.unit.isAlive(unit(true, 1)))
		assert.is_true(dcsext.world.unit.isAlive(unit(true, 5)))
	end)

	test("group isAlive", function()
		local function unit(exist, life)
			return {
				isExist = function() return exist end,
				getLife = function() return life end,
			}
		end

		local function group(exist, units)
			return {
				isExist = function() return exist end,
				getUnits = function() return units end,
			}
		end

		local alive = unit(true, 1)
		local dead = unit(true, 0)

		assert.is_false(dcsext.world.group.isAlive(nil))
		assert.is_false(dcsext.world.group.isAlive(
				group(false, {alive})))
		assert.is_false(dcsext.world.group.isAlive(
				group(true, {})))
		assert.is_false(dcsext.world.group.isAlive(
				group(true, {dead, dead})))
		assert.is_true(dcsext.world.group.isAlive(
				group(true, {dead, alive})))
		assert.is_true(dcsext.world.group.isAlive(
				group(true, {alive})))
	end)
end)
