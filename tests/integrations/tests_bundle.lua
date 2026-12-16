-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T:run("bundle: dcsext global exists", function()
		T:check(type(dcsext) == "table",
			"dcsext not a table")
	end)

	T:run("bundle: exports present", function()
		local keys = { "table", "vector", "class", "ai",
			"world", "env", "interfaces" }
		for _, key in ipairs(keys) do
			T:check(type(dcsext[key]) == "table"
				or type(dcsext[key]) == "function",
				"missing " .. key)
		end
	end)

	-- nil in the standalone bundle, a loaded module via the source hook
	T:run("bundle: terrain omitted or loaded", function()
		local terrain = dcsext.env.terrain
		T:check(terrain == nil or type(terrain) == "table",
			"terrain neither nil nor table")
	end)

	T:run("bundle: basic calls work", function()
		local src = { a = { b = 1 } }
		local copy = dcsext.table.deepCopy(src)
		T:check(copy.a ~= src.a
			and copy.a.b == 1,
			"deepCopy failed")
		local vec = dcsext.vector.Vec3.new(1, 2, 3)
		T:check(vec.z == 3, "Vec3 failed")
	end)

	T:run("bundle: sanitized globals absent", function()
		T:check(_G.require == nil, "require present")
		T:check(_G.package == nil, "package present")
		T:check(_G.os == nil, "os present")
		T:check(_G.io == nil, "io present")
		T:check(_G.lfs == nil, "lfs present")
	end)
end

return M