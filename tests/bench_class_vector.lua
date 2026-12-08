-- SPDX-License-Identifier: LGPL-3.0

--- Benchmark harness for dcsext.class construction and dcsext.vector math.
--- Run via `make bench` (busted --run=bench). Reports min/avg/max over
--- multiple passes. Assertions are validity-only.

require("dcsext")

local class  = require("dcsext.class")
local vector = dcsext.vector
local Vec2   = vector.Vec2
local Vec3   = vector.Vec3

local PASSES = 20
local N      = 50000

--- Accumulate min/avg/max (in seconds) over a list of per-pass timings.
local function run_passes(label, fn)
	local best, worst, total = math.huge, 0, 0
	for _ = 1, PASSES do
		local t0 = os.clock()
		fn()
		local dt = os.clock() - t0
		if dt < best then best = dt end
		if dt > worst then worst = dt end
		total = total + dt
	end
	local avg = total / PASSES
	print(string.format(
		"[bench] %-34s  min %8.3f ms  avg %8.3f ms  max %8.3f ms",
		label, best * 1000, avg * 1000, worst * 1000))
	return best, avg, worst
end

--- A representative class used for construction benchmarks.
local BenchClass = class("BenchClass")
function BenchClass:__init(a, b, c)
	self.a = a or 0
	self.b = b or 0
	self.c = c or 0
end
function BenchClass:sum()
	return self.a + self.b + self.c
end
function BenchClass:scale(k)
	self.a = self.a * k
	self.b = self.b * k
	self.c = self.c * k
end

describe("dcsext class construction bench", function()
	test("construct instances with __init", function()
		local last
		run_passes("class new (w/ __init)", function()
			for i = 1, N do
				last = BenchClass(i, i + 1, i + 2)
			end
		end)
		assert.is_not_nil(last)
		assert.is_equal(N + (N + 1) + (N + 2), last:sum())
	end)

	test("construct empty class instances", function()
		local Empty = class("EmptyBench")
		local last
		run_passes("class new (empty)", function()
			for _ = 1, N do
				last = Empty()
			end
		end)
		assert.is_not_nil(last)
	end)
end)

describe("dcsext vector math bench", function()
	test("Vec3 construction", function()
		local last
		run_passes("Vec3.new", function()
			for i = 1, N do
				last = Vec3.new(i, i + 1, i + 2)
			end
		end)
		assert.is_not_nil(last)
		assert.is_equal(N + 2, last.z)
	end)

	test("Vec3 addition", function()
		local a = Vec3.new(1, 2, 3)
		local b = Vec3.new(4, 5, 6)
		local last
		run_passes("Vec3 add", function()
			for _ = 1, N do
				last = a + b
			end
		end)
		assert.is_not_nil(last)
	end)

	test("Vec3 magnitude", function()
		local v = Vec3.new(3, 4, 12)
		local acc = 0
		run_passes("Vec3 magnitude", function()
			for _ = 1, N do
				acc = acc + v:magnitude()
			end
		end)
		assert.is_true(acc > 0)
	end)

	test("Vec3 rotAxis #full", function()
		local v = Vec3.new(1, 0, 0)
		local axis = Vec3.new(1, 1, 0)
		local theta = math.rad(45)
		local last
		run_passes("Vec3 rotAxis", function()
			for _ = 1, N / 5 do
				last = v:rotAxis(axis, theta)
			end
		end)
		assert.is_not_nil(last)
	end)

	test("Vec2 construction", function()
		local last
		run_passes("Vec2.new", function()
			for i = 1, N do
				last = Vec2.new(i, i + 1)
			end
		end)
		assert.is_not_nil(last)
	end)

	test("vector.dot", function()
		local a = Vec3.new(1, 2, 3)
		local b = Vec3.new(4, 5, 6)
		local acc = 0
		run_passes("vector.dot (Vec3)", function()
			for _ = 1, N do
				acc = acc + dcsext.vector.dot(a, b)
			end
		end)
		assert.is_true(acc > 0)
	end)

	test("copy construction Vec2(v) #full", function()
		local v = Vec2.new(1, 2)
		local last
		run_passes("Vec2(v) copy", function()
			for _ = 1, N do
				last = Vec2(v)
			end
		end)
		assert.is_not_nil(last)
		assert.is_equal(1, last.x)
	end)
end)