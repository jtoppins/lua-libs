-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T.run("world.spawn: ground group", function()
		local tpl = {
			countryid = coalition.side.BLUE,
			category = Unit.Category.GROUND_UNIT,
			data = {
				name = "dcsext_it_group",
				units = {
					{
						name = "dcsext_it_unit",
						type = "Soldier AK",
						x = 0,
						y = 0,
						heading = 0,
						skill = "Average",
					},
				},
				x = 0,
				y = 0,
				start_time = 0,
			},
		}
		local grp = dcsext.world.spawn(tpl)
		if type(grp) == "function" then
			grp = grp()
		end
		T.check(grp ~= nil, "spawn returned nil")
		T.check(type(grp.isExist) == "function"
			and grp:isExist() == true,
			"group not alive")
		if grp.destroy then
			grp:destroy()
		end
	end)
end

return M