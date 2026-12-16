-- SPDX-License-Identifier: LGPL-3.0

--- ITHarness. In-game integration test harness for DCS mission
-- integration tests. Results are logged through
-- dcsext.env.Logger to a dedicated log file (DCSEXT-IT.log) so
-- they can be read without grepping dcs.log.
--
-- The harness emits a fixed cross-project marker contract: every
-- check logs the per-check line
-- `<PREFIX>_RESULT: PASS|FAIL|SKIP <name>` with an optional
-- ` - <detail>` suffix, and the final summary logs the line
-- `<PREFIX>_SUMMARY: passed=N failed=N skipped=N total=M`, where
-- `total` is `passed + failed + skipped`, and `<PREFIX>` is the
-- marker string passed to the constructor.
-- @classmod dcsext.debug.ITHarness

local class = require("dcsext.class")
local check = require("dcsext.check")
local Logger = require("dcsext.env.Logger")

-- Log one per-check result line for marker.
local function emit_result(logger, marker, status, name, detail)
	local msg = string.format("%s_RESULT: %s %s", marker,
		status, name)
	if detail ~= nil then
		msg = msg .. " - " .. tostring(detail)
	end
	logger:info("%s", msg)
end

-- Log the final summary line for marker.
local function emit_summary(logger, marker, passed, failed, skipped)
	logger:info("%s", string.format(
		"%s_SUMMARY: passed=%d failed=%d skipped=%d total=%d",
		marker, passed, failed, skipped,
		passed + failed + skipped))
end

local ITHarness = class("ITHarness")

--- Constructor. All arguments are optional and fall back to the
-- defaults that preserve the original integration test harness
-- behavior.
-- @param name logger facility name, defaults to "DCSEXT_IT"
-- @param logfile log file name other than 'dcs.log', DCS appends
--   the .log suffix, defaults to "DCSEXT-IT"
-- @param marker marker prefix for result lines, defaults to
--   "DCSEXT_IT"
function ITHarness:__init(name, logfile, marker)
	self._name = check.string(name or "DCSEXT_IT")
	self._logfile = check.string(logfile or "DCSEXT-IT")
	self._marker = check.string(marker or "DCSEXT_IT")
	self._logger = Logger(self._name, nil, self._logfile)
	self._passed = 0
	self._failed = 0
	self._skipped = 0
end

--- Report a passing check and count it in the summary.
-- @param name check name
-- @param detail optional detail appended to the result line as
--   " - detail"
function ITHarness:pass(name, detail)
	self._passed = self._passed + 1
	emit_result(self._logger, self._marker, "PASS", name, detail)
end

--- Report a failing check and count it in the summary.
-- @param name check name
-- @param detail optional detail appended to the result line as
--   " - detail"
function ITHarness:fail(name, detail)
	self._failed = self._failed + 1
	emit_result(self._logger, self._marker, "FAIL", name, detail)
end

--- Report a skipped check. Skipped checks are neither pass nor
-- fail; they are counted in the summary as `skipped` and
-- included in `total`. Report skips directly while registering
-- tests, never from inside a `run` body: `run` reports a pass
-- after the body returns, which would double-report the check.
-- @param name check name
-- @param detail optional detail appended to the result line as
--   " - detail"
function ITHarness:skip(name, detail)
	self._skipped = self._skipped + 1
	emit_result(self._logger, self._marker, "SKIP", name, detail)
end

--- Run fn once and report the outcome as a pass or a fail.
-- @param name check name
-- @param fn test function called with pcall; its error message
--   becomes the fail detail
function ITHarness:run(name, fn)
	local ok, err = pcall(fn)
	if ok then
		self:pass(name)
	else
		self:fail(name, err)
	end
end

--- Assert cond, raising msg when cond is falsy.
-- @param cond condition under test
-- @param msg error message raised when cond is falsy, defaults
--   to "assertion failed"
function ITHarness:check(cond, msg)
	if not cond then
		error(msg or "assertion failed", 2)
	end
end

--- Schedule fn to run once after delay seconds of DCS game time.
-- The callback receives the scheduled time. Errors raised by fn
-- are logged at error level but are not counted and emit no
-- result marker.
-- @param delay seconds to wait before running fn, defaults to 0
-- @param fn function called with pcall at the scheduled time
function ITHarness:schedule(delay, fn)
	timer.scheduleFunction(function(time)
		local ok, err = pcall(fn, time)
		if not ok then
			self._logger:error("%s", tostring(err))
		end
		return nil
	end, nil, timer.getTime() + (delay or 0))
end

--- Schedule an async test step; the callback's assertions are
-- reported as PASS or FAIL under the given test name so async
-- results appear in the log and are counted in the summary.
-- @param delay seconds to wait before running fn, defaults to 0
-- @param name check name reported for fn
-- @param fn test function called with pcall at the scheduled
--   time; its error message becomes the fail detail
function ITHarness:after(delay, name, fn)
	self:schedule(delay, function(time)
		local ok, err = pcall(fn, time)
		if ok then
			self:pass(name)
		else
			self:fail(name, err)
		end
	end)
end

--- Schedule the final summary line after a grace delay. The
-- summary reports passed, failed and skipped counts; `total` is
-- the sum of all three.
-- @param delay seconds to wait before logging the summary,
--   defaults to 10
function ITHarness:finish(delay)
	self:schedule(delay or 10, function()
		emit_summary(self._logger, self._marker,
			self._passed, self._failed, self._skipped)
	end)
end

return ITHarness
