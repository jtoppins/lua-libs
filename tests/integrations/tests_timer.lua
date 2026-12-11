-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T.run("Timer: constructor", function()
		local timerObj = dcsext.Timer(1, nil)
		T.check(timerObj ~= nil, "nil timer")
	end)

	T.schedule(0.5, function()
		local t = dcsext.Timer(1, timer.getAbsTime)
		t:start()
		T.after(1.5, "Timer: expires with real time", function()
			t:update()
			T.check(t:expired(),
				"timer did not expire")
		end)
	end)
end

return M