-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T.run("UI: Mark draw and remove", function()
		local obj = dcsext.ui.Mark({ x = 0, y = 0 })
		obj:draw()
		T.check(obj:isDrawn() == true, "not drawn")
		obj:remove()
		T.check(obj:isDrawn() == false, "not removed")
	end)
end

return M