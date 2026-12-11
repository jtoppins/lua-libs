-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T.run("WeaponImpactTracker: construct and register", function()
		local tracker = dcsext.systems.WeaponImpactTracker(
			1, world.event.S_EVENT_SHOT, 30)
		tracker:register(1)
		T.check(tracker.id ~= nil
			and tracker.id ~= -1,
			"not scheduled")
		tracker:unregister()
	end)
end

return M