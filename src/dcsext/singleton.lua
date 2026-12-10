-- SPDX-License-Identifier: LGPL-3.0

--- Singleton - per-class single-instance mixin.
-- Wraps a class so its constructor only ever builds one instance:
-- the first construction memoizes the instance into a registry
-- table (`dcsext.singleton._singletons` by default) keyed by the
-- class's \_\_clsname, every later construction returns that memoized
-- instance and ignores its arguments. The mixin is applied per
-- class after the class definition, so a subclass is unaffected
-- unless opted in separately. Calling the module itself is a
-- shortcut for make_singleton.

local _t = {}

-- memo table exposed as dcsext.singleton._singletons; an
-- implementation detail, consumers must use the accessor functions
-- instead of touching the table directly
local registry = {}

--- Wrap a class's \_\_call to memoize its first instance.
-- The registry entry is written exactly once and a later
-- construction never overwrites it. Arguments passed on a memo
-- hit are ignored, this is the singleton contract. When cls has no
-- metatable it is returned unchanged, such a class is not
-- singleton capable.
-- @param cls class table created by dcsext.class, apply the mixin
--   after the class definition
-- @param tbl optional memo table, defaults to the singleton
--   registry
-- @return the class, so the call can be chained
function _t.make_singleton(cls, tbl)
	local mt = getmetatable(cls)

	if mt == nil then
		return cls
	end

	tbl = tbl or registry
	local origcall = mt.__call
	local function singleton(c, ...)
		local instance = tbl[c.__clsname]

		if instance == nil then
			instance = origcall(c, ...)
			tbl[c.__clsname] = instance
		end
		return instance
	end
	mt.__call = singleton
	setmetatable(cls, mt)
	return cls
end

--- Resolve a class's memoized singleton instance.
-- @param name the \_\_clsname the class was registered under
-- @return the memoized instance, nil when the class has no
--   registered instance (the tracker may not be constructed yet,
--   this is not an error)
function _t.getSingleton(name)
	return registry[name]
end

--- Clear a class's memoized singleton instance.
-- Test-only contract: clearing allows a fresh construction. The
-- old instance stays allocated but is unreachable via the
-- registry, the invariant is at most one live registered instance
-- per class name, not at most one allocated.
-- @param name the \_\_clsname the class was registered under
function _t.resetSingleton(name)
	registry[name] = nil
end

-- give the module the make_singleton shorthand, i.e.
-- `require("dcsext.singleton")(cls, tbl)`
_t._singletons = registry
setmetatable(_t, {
	__call = function(_, cls, tbl)
		return _t.make_singleton(cls, tbl)
	end,
})

return _t
