#!/usr/bin/lua
require 'busted.runner'()
require("dcsext")

local singleton = dcsext.singleton
local class = dcsext.class

describe("singleton mixin", function()
	before_each(function()
		singleton.resetSingleton("TrackerA")
		singleton.resetSingleton("TrackerB")
	end)

	test("memo hit returns the same instance", function()
		local TrackerA = class("TrackerA")
		TrackerA.__init = function() end
		singleton.make_singleton(TrackerA)

		local one = TrackerA()
		local two = TrackerA()
		assert.is_true(rawequal(one, two))
		assert.is_true(rawequal(one, singleton.getSingleton("TrackerA")))
	end)

	test("re-construction args are ignored on memo hit", function()
		local TrackerA = class("TrackerA")
		TrackerA.__init = function(self, rate) self.rate = rate end
		singleton.make_singleton(TrackerA)

		local first = TrackerA(2)
		local second = TrackerA(5)
		assert.is_true(rawequal(first, second))
		assert.equal(2, second.rate)
	end)

	test("per-class isolation: separate entries per class", function()
		local TrackerA = class("TrackerA")
		TrackerA.__init = function() end
		local TrackerB = class("TrackerB")
		TrackerB.__init = function() end
		singleton.make_singleton(TrackerA)
		singleton.make_singleton(TrackerB)

		local a = TrackerA()
		local b = TrackerB()
		assert.is_false(rawequal(a, b))
		assert.is_true(rawequal(a, singleton.getSingleton("TrackerA")))
		assert.is_true(rawequal(b, singleton.getSingleton("TrackerB")))
	end)

	test("a subclass of an opted-in class is unaffected", function()
		local TrackerA = class("TrackerA")
		TrackerA.__init = function(self, rate) self.rate = rate end
		singleton.make_singleton(TrackerA)

		local SubTracker = class("SubTracker", TrackerA)
		local one = SubTracker(7)
		local two = SubTracker(8)
		assert.is_false(rawequal(one, two))
		assert.equal(7, one.rate)
		assert.equal(8, two.rate)
		assert.is_nil(singleton.getSingleton("SubTracker"))
	end)

	test("resetSingleton allows a fresh construction", function()
		local TrackerA = class("TrackerA")
		TrackerA.__init = function(self, rate) self.rate = rate end
		singleton.make_singleton(TrackerA)

		local old = TrackerA(2)
		singleton.resetSingleton("TrackerA")
		assert.is_nil(singleton.getSingleton("TrackerA"))
		local fresh = TrackerA(3)
		assert.is_false(rawequal(old, fresh))
		assert.equal(3, fresh.rate)
	end)

	test("nil-metatable input bails unchanged", function()
		local plain = {}
		local result = singleton.make_singleton(plain)
		assert.is_true(rawequal(plain, result))
		assert.is_nil(getmetatable(plain))
	end)

	test("custom memo table is honored", function()
		local memo = {}
		local Custom = class("CustomMemo")
		Custom.__init = function() end
		singleton.make_singleton(Custom, memo)

		local one = Custom()
		local two = Custom()
		assert.is_true(rawequal(one, two))
		assert.is_true(rawequal(one, memo["CustomMemo"]))
		assert.is_nil(singleton.getSingleton("CustomMemo"))
	end)

	test("getSingleton returns nil when absent", function()
		assert.is_nil(singleton.getSingleton("NeverConstructed"))
	end)

	test("module call applies the mixin", function()
		local ViaCall = class("ViaCall")
		ViaCall.__init = function() end
		local cls = singleton(ViaCall)

		assert.is_true(rawequal(cls, ViaCall))
		local one = ViaCall()
		local two = ViaCall()
		assert.is_true(rawequal(one, two))
		assert.is_true(rawequal(one, singleton.getSingleton("ViaCall")))
	end)

	test("registry lives at dcsext.singleton._singletons", function()
		local TrackerA = class("TrackerA")
		TrackerA.__init = function() end
		singleton.make_singleton(TrackerA)

		assert.is_nil(dcsext._singletons)
		local one = TrackerA()
		assert.is_true(rawequal(one, singleton._singletons["TrackerA"]))
		assert.is_true(rawequal(one, dcsext.singleton._singletons["TrackerA"]))
	end)
end)
