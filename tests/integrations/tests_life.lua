-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T.run("world.unit.getLifeNormalized(nil)", function()
		T.check(
			dcsext.world.unit.getLifeNormalized(nil) == 0,
			"expected 0")
	end)

	T.run("world.unit.isAlive(nil)", function()
		T.check(dcsext.world.unit.isAlive(nil) == false,
			"expected false")
	end)
end

return M