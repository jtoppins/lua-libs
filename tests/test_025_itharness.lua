-- SPDX-License-Identifier: LGPL-3.0

require 'busted.runner'()

local ITHarness = require("dcsext.debug.ITHarness")

-- Capture log.write calls into a fresh per-test table.
local function stub_log()
	local writes = {}
	stub(log, "write", function(name, level, msg)
		writes[#writes + 1] = { name = name, level = level, msg = msg }
	end)
	return writes
end

-- Capture scheduled callbacks on a deterministic clock (t=100).
local function stub_timer()
	local scheduled = {}
	stub(timer, "getTime", function() return 100 end)
	stub(timer, "scheduleFunction", function(fn, _, at)
		scheduled[#scheduled + 1] = { fn = fn, at = at }
		return #scheduled
	end)
	return scheduled
end

describe("ITHarness", function()
	test("default identity emits DCSEXT_IT_RESULT markers", function()
		local writes = stub_log()
		local T = ITHarness()

		T:pass("x")
		T:fail("y", "oops")

		assert.is_equal(2, #writes)
		assert.is_equal("DCSEXT_IT", writes[1].name)
		assert.is_equal(log.INFO, writes[1].level)
		assert.is_equal("DCSEXT_IT_RESULT: PASS x", writes[1].msg)
		assert.is_equal("DCSEXT_IT", writes[2].name)
		assert.is_equal(log.INFO, writes[2].level)
		assert.is_equal("DCSEXT_IT_RESULT: FAIL y - oops",
			writes[2].msg)
	end)

	test("custom prefix emits DCT_IT markers", function()
		local writes = stub_log()
		local scheduled = stub_timer()
		local T = ITHarness("DCT_IT", "DCT-IT", "DCT_IT")

		T:pass("a")
		T:fail("b", "bad")
		T:finish()
		scheduled[1].fn(100)

		assert.is_equal(3, #writes)
		assert.is_equal("DCT_IT", writes[1].name)
		assert.is_equal("DCT_IT_RESULT: PASS a", writes[1].msg)
		assert.is_equal("DCT_IT_RESULT: FAIL b - bad", writes[2].msg)
		assert.is_equal(log.INFO, writes[3].level)
		assert.is_equal("DCT_IT_SUMMARY: passed=1 failed=1 skipped=0 total=2",
			writes[3].msg)
	end)

	test("finish summarizes run results with default delay", function()
		local writes = stub_log()
		local scheduled = stub_timer()
		local T = ITHarness()

		T:run("ok", function() end)
		T:run("bad", function() error("boom", 0) end)
		T:finish()

		assert.is_equal(110, scheduled[1].at)
		scheduled[1].fn(100)

		assert.is_equal(3, #writes)
		assert.is_equal("DCSEXT_IT_SUMMARY: passed=1 failed=1 skipped=0 total=2",
			writes[3].msg)
	end)

	test("finish honors an explicit delay", function()
		local writes = stub_log()
		local scheduled = stub_timer()
		local T = ITHarness()

		T:finish(3)

		assert.is_equal(103, scheduled[1].at)
		scheduled[1].fn(100)

		assert.is_equal("DCSEXT_IT_SUMMARY: passed=0 failed=0 skipped=0 total=0",
			writes[1].msg)
	end)

	test("run reports pass and fail markers", function()
		local writes = stub_log()
		local T = ITHarness()

		T:run("ok", function() end)
		T:run("bad", function() error("boom", 0) end)

		assert.is_equal(2, #writes)
		assert.is_equal("DCSEXT_IT_RESULT: PASS ok", writes[1].msg)
		assert.is_equal("DCSEXT_IT_RESULT: FAIL bad - boom",
			writes[2].msg)
	end)

	test("skip emits SKIP marker and counts in summary", function()
		local writes = stub_log()
		local scheduled = stub_timer()
		local T = ITHarness()

		T:skip("env", "wrong theatre")
		T:pass("ok")
		T:fail("bad", "oops")
		T:finish()
		scheduled[1].fn(100)

		assert.is_equal(4, #writes)
		assert.is_equal("DCSEXT_IT_RESULT: SKIP env - wrong theatre",
			writes[1].msg)
		assert.is_equal("DCSEXT_IT_SUMMARY: passed=1 failed=1 skipped=1 total=3",
			writes[4].msg)
	end)

	test("skip without detail omits suffix", function()
		local writes = stub_log()
		local T = ITHarness()

		T:skip("env")

		assert.is_equal(1, #writes)
		assert.is_equal("DCSEXT_IT_RESULT: SKIP env", writes[1].msg)
	end)

	test("check raises supplied or default message", function()
		local T = ITHarness()

		T:check(true)
		assert.has_error(function()
			T:check(false, "nope")
		end, "nope")
		assert.has_error(function()
			T:check(false)
		end, "assertion failed")
	end)

	test("schedule logs errors without result markers", function()
		local writes = stub_log()
		local scheduled = stub_timer()
		local T = ITHarness()

		T:schedule(1, function() error("boom", 0) end)
		scheduled[1].fn(100)

		assert.is_equal(1, #writes)
		assert.is_equal(log.ERROR, writes[1].level)
		assert.is_equal("boom", writes[1].msg)

		T:finish()
		scheduled[2].fn(100)

		assert.is_equal(2, #writes)
		for _, w in ipairs(writes) do
			assert.is_nil(string.find(w.msg, "_RESULT", 1, true))
		end
		assert.is_equal("DCSEXT_IT_SUMMARY: passed=0 failed=0 skipped=0 total=0",
			writes[2].msg)
	end)

	test("after counts scheduled pass and fail", function()
		local writes = stub_log()
		local scheduled = stub_timer()
		local T = ITHarness()

		T:after(1, "step-ok", function() end)
		T:after(1, "step-bad", function() error("boom", 0) end)

		scheduled[1].fn(100)
		scheduled[2].fn(100)

		assert.is_equal("DCSEXT_IT_RESULT: PASS step-ok", writes[1].msg)
		assert.is_equal("DCSEXT_IT_RESULT: FAIL step-bad - boom",
			writes[2].msg)

		T:finish()
		scheduled[3].fn(100)

		assert.is_equal("DCSEXT_IT_SUMMARY: passed=1 failed=1 skipped=0 total=2",
			writes[3].msg)
	end)

	test("instances keep independent counters", function()
		local writes = stub_log()
		local scheduled = stub_timer()
		local a = ITHarness()
		local b = ITHarness(nil, nil, "DCT_IT")

		a:pass("only-a")
		a:finish()
		b:finish()

		scheduled[1].fn(100)
		scheduled[2].fn(100)

		assert.is_equal(3, #writes)
		assert.is_equal("DCSEXT_IT_RESULT: PASS only-a", writes[1].msg)
		assert.is_equal("DCSEXT_IT_SUMMARY: passed=1 failed=0 skipped=0 total=1",
			writes[2].msg)
		assert.is_equal("DCT_IT_SUMMARY: passed=0 failed=0 skipped=0 total=0",
			writes[3].msg)
	end)

	test("constructor rejects non-string arguments", function()
		assert.has_error(function()
			ITHarness(42)
		end, "value error: must be of type string")
		assert.has_error(function()
			ITHarness("name", 42)
		end, "value error: must be of type string")
		assert.has_error(function()
			ITHarness("name", "log", 42)
		end, "value error: must be of type string")
	end)
end)
