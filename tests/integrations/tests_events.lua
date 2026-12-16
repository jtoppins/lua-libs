-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext
	local EventHandler = dcsext.interfaces.EventHandler

	-- Named so __init's getByName("DCSEXT_IT") returns the harness's
	-- own multiton logger; handler errors land in DCSEXT-IT.log.
	local TestHandler = dcsext.class("DCSEXT_IT", EventHandler)
	function TestHandler:__init()
		EventHandler.__init(self)
	end

	T:run("EventHandler: register and unregister", function()
		local obj = TestHandler()
		obj:register()
		obj:unregister()
		T:check(true, "ok")
	end)

	T:schedule(0.5, function()
		local received = false
		local handler = TestHandler()
		handler:_overridehandlers({
			[999] = function() received = true end,
		})
		handler:register()
		dcsext.world.notify({ id = 999, time = 0 })
		T:after(1, "EventHandler: custom event delivered", function()
			handler:unregister()
			T:check(received, "event not received")
		end)
	end)
end

return M
