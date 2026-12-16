-- SPDX-License-Identifier: LGPL-3.0

local M = {}

function M.run(T)
	local dcsext = _G.dcsext

	T:run("EventHandler: register and unregister", function()
		local obj = {}
		function obj.onEvent(_self, _event) end
		obj._logger = dcsext.env.Logger.getByName("DCSEXT_IT")
		dcsext.interfaces.EventHandler.__init(obj)
		obj:register()
		obj:unregister()
		T:check(true, "ok")
	end)

	T:schedule(0.5, function()
		local received = false
		local handler = {}
		function handler.onEvent(_self, event)
			if event and event.id == 999 then
				received = true
			end
		end
		handler._logger = dcsext.env.Logger.getByName("DCSEXT_IT")
		dcsext.interfaces.EventHandler.__init(handler)
		handler:register()
		dcsext.world.notify({ id = 999, time = 0 })
		T:after(1, "EventHandler: custom event delivered", function()
			handler:unregister()
			T:check(received, "event not received")
		end)
	end)
end

return M