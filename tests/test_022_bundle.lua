-- SPDX-License-Identifier: LGPL-3.0

require 'busted.runner'()

local bundle_file = "../dcsext-mission.lua"
local export_pattern =
	"([%w_]+)%s*=%s*require%(pkgname%.%.[\"']([^\"']+)[\"']%)"
local removed_globals = {
	"dcsext", "require", "package", "os", "io", "lfs", "terrain",
}
local missing_globals = {
	"require", "package", "os", "io", "lfs", "terrain",
}

local function new_sandbox()
	local sandbox = {}

	for key, value in pairs(_G) do
		sandbox[key] = value
	end
	for _, name in ipairs(removed_globals) do
		sandbox[name] = nil
	end
	sandbox._G = sandbox

	return sandbox
end

local function load_chunk(sandbox)
	local chunk = assert(loadfile(bundle_file))
	setfenv(chunk, sandbox)

	local ok, result = pcall(chunk)
	assert.is_true(ok, tostring(result))
	assert.is_table(result)
	assert.is_equal(result, sandbox.dcsext)

	return sandbox, result
end

local function load_bundle(modules)
	local sandbox = new_sandbox()

	for name, value in pairs(modules or {}) do
		sandbox[name] = value
	end
	return load_chunk(sandbox)
end

local function exported_keys()
	local file = assert(io.open("../src/dcsext.lua.in", "r"))
	local template = file:read("*a")
	file:close()

	local keys = {}
	for key in template:gmatch(export_pattern) do
		keys[#keys+1] = key
	end
	assert.is_true(#keys > 0)
	return keys
end

describe("single-file mission bundle", function()
	local sandbox, bundle

	before_each(function()
		sandbox, bundle = load_bundle()
	end)

	test("loads without sanitized stdlib globals", function()
		for _, name in ipairs(missing_globals) do
			assert.is_nil(sandbox[name], name)
		end
	end)

	test("exports every symbol from the loader template", function()
		for _, key in ipairs(exported_keys()) do
			assert.is_not_nil(bundle[key], key)
		end
		assert.is_nil(bundle.env.terrain)
	end)

	test("runs bundled library code", function()
		local src = { a = { b = 1, }, }
		local copy = bundle.table.deepCopy(src)

		assert.is_same(src, copy)
		assert.is_true(copy.a ~= src.a)

		local vec = bundle.vector.Vec3.new(1, 2, 3)
		assert.is_equal(3, vec.z)

		local cls = bundle.class("MissionBundleTest")
		assert.is_table(cls())
		assert.is_function(bundle.ai.tasks.attackGroup)
	end)

	test("reports removed stdlib use descriptively", function()
		assert.has_error(function()
			bundle.env.date()
		end, "dcsext: os.date is unavailable in the mission environment")

		assert.has_error(function()
			bundle.io.extract("x")
		end,
		"dcsext: minizip.open is unavailable in the mission environment")

		assert.has_error(function()
			bundle.debug.dumpTable("x", {})
		end,
		"dcsext: lfs.writedir is unavailable in the mission environment")
	end)

	test("uses ambient stdlib modules when available", function()
		local calls = {
			date = 0,
			open = 0,
			path = nil,
			time = 0,
			writedir = 0,
		}
		local handle = {
			write = function() end,
			close = function() end,
		}
		local fake_os = {
			clock = function() return 0 end,
			date = function()
				calls.date = calls.date + 1
				return "ambient-date"
			end,
			time = function()
				calls.time = calls.time + 1
				return 0
			end,
		}
		local fake_io = {
			open = function(path)
				calls.open = calls.open + 1
				calls.path = path
				return handle
			end,
		}
		local fake_lfs = {
			attributes = function() end,
			writedir = function()
				calls.writedir = calls.writedir + 1
				return "/saved"
			end,
		}

		local ambient_sandbox, ambient = load_bundle({
			os = fake_os,
			io = fake_io,
			lfs = fake_lfs,
		})

		assert.is_equal(fake_os, ambient_sandbox.os)
		assert.is_equal("ambient-date", ambient.env.date("%Y"))

		local mission = { mission = { date = {}, start_time = 0, }, }
		assert.is_equal(0, ambient.env.getStartTime(mission))

		ambient.debug.dumpTable("x", { a = 1 })

		assert.is_equal(1, calls.date)
		assert.is_equal(1, calls.time)
		assert.is_equal(1, calls.writedir)
		assert.is_equal(1, calls.open)
		assert.is_match("/saved", calls.path)
		assert.is_match("Logs/x$", calls.path)
	end)

	test("skips duplicate loading", function()
		local chunk = assert(loadfile(bundle_file))
		setfenv(chunk, sandbox)

		local ok, result = pcall(chunk)
		assert.is_true(ok, tostring(result))
		assert.is_table(result)
		assert.is_equal(sandbox.dcsext, result)
	end)
end)
