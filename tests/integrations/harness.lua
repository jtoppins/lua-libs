-- SPDX-License-Identifier: LGPL-3.0

--- Shared harness for DCS in-game integration tests.
-- Results are logged through dcsext.env.Logger to a dedicated log
-- file (DCSEXT-IT.log) so they can be read without grepping dcs.log.

local T = {}
local passed, failed = 0, 0

if _G.dcsext == nil or _G.dcsext.env == nil or
   _G.dcsext.env.Logger == nil then
	error("dcsext not loaded before integrations.harness", 2)
end

local Logger = _G.dcsext.env.Logger
local logger = Logger("DCEXT_IT", nil, "DCSEXT-IT")

local function emit(status, name, detail)
	local msg = string.format("DCEXT_IT_RESULT: %s %s", status, name)
	if detail ~= nil then
		msg = msg .. " - " .. tostring(detail)
	end
	logger:info("%s", msg)
end

function T.pass(name, detail)
	passed = passed + 1
	emit("PASS", name, detail)
end

function T.fail(name, detail)
	failed = failed + 1
	emit("FAIL", name, detail)
end

function T.run(name, fn)
	local ok, err = pcall(fn)
	if ok then
		T.pass(name)
	else
		T.fail(name, err)
	end
end

function T.check(cond, msg)
	if not cond then
		error(msg or "assertion failed", 2)
	end
end

function T.schedule(delay, fn)
	timer.scheduleFunction(function(time)
		local ok, err = pcall(fn, time)
		if not ok then
			logger:error("%s", tostring(err))
		end
		return nil
	end, nil, timer.getTime() + (delay or 0))
end

--- Schedule an async test step; the callback's assertions are
-- reported as PASS or FAIL under the given test name so async
-- results appear in the DCSEXT-IT log and are counted in the
-- summary.
function T.after(delay, name, fn)
	T.schedule(delay, function(time)
		local ok, err = pcall(fn, time)
		if ok then
			T.pass(name)
		else
			T.fail(name, err)
		end
	end)
end

function T.finish(delay)
	T.schedule(delay or 10, function()
		logger:info("%s", string.format(
			"DCEXT_IT_SUMMARY: passed=%d failed=%d total=%d",
			passed, failed, passed + failed))
	end)
end

return T