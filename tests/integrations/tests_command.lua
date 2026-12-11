-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T.run("Command: constructor and tostring", function()
		local cmd = dcsext.interfaces.Command(1, "foo",
			function() return nil end)
		T.check(tostring(cmd) == "Command.foo",
			"bad tostring")
	end)

	T.run("Command: properties", function()
		local cmd = dcsext.interfaces.Command(1, "props",
			function() return nil end)
		cmd.delay = 2
		cmd.requeueOnError = true
		T.check(cmd.delay == 2, "delay not set")
		T.check(cmd.requeueOnError == true,
			"requeue not set")
	end)

	T.schedule(0.5, function()
		local flag = false
		local cmd = dcsext.interfaces.Command(1, "exec",
			function()
				flag = true
				return nil
			end)
		cmd:register()
		T.after(2, "Command: scheduled execution", function()
			cmd:unregister()
			T.check(flag, "command did not execute")
		end)
	end)

	T.schedule(0.5, function()
		local flag = false
		local cmd = dcsext.interfaces.Command(10, "unreg",
			function()
				flag = true
				return nil
			end)
		cmd:register()
		cmd:unregister()
		T.after(1, "Command: unregister", function()
			T.check(not flag,
				"ran after unregister")
		end)
	end)
end

return M