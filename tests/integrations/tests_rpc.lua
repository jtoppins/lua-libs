-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T.run("doRPC: number", function()
		local val = dcsext.env.doRPC("mission",
			"return 42", "number")
		T.check(val == 42,
			"expected 42 got " .. tostring(val))
	end)

	T.run("doRPC: boolean", function()
		local val = dcsext.env.doRPC("mission",
			"return true", "boolean")
		T.check(val == true, "expected true")
	end)

	T.run("doRPC: string", function()
		local val = dcsext.env.doRPC("mission",
			"return 'hi'", "string")
		T.check(val == "hi", "expected hi")
	end)
end

return M