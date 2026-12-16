-- SPDX-License-Identifier: LGPL-3.0

--- Auto-loads and runs all DCS integration test modules.

local dcsext = _G.dcsext
if dcsext == nil or dcsext.debug == nil
	or dcsext.debug.ITHarness == nil then
	error("dcsext not loaded before integrations.runner", 2)
end
local T = dcsext.debug.ITHarness()

local modules = {
	require("integrations.tests_command"),
	require("integrations.tests_events"),
	require("integrations.tests_rpc"),
	require("integrations.tests_timer"),
	require("integrations.tests_life"),
	require("integrations.tests_ui"),
	require("integrations.tests_spawn"),
	require("integrations.tests_template"),
	require("integrations.tests_weapon"),
	require("integrations.tests_bundle"),
}

local function run_all()
	for _, mod in ipairs(modules) do
		if type(mod.run) == "function" then
			local ok, err = pcall(mod.run, T)
			if not ok then
				T:fail("runner", err)
			end
		end
	end
	T:finish(10)
end

T:schedule(5, run_all)
