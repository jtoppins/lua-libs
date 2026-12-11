-- SPDX-License-Identifier: LGPL-3.0

--- AmmoCount. Provide a common way of totaling a unit/group's
-- weapons they have available.
--
-- A container object that totals a unit's weapons into an easy
-- categorization of three general categories:
--
-- * `totals.GUN.count` - all projectile (shell) ammo.
-- * `totals.AA.count` - all anti-air weapons (air-to-air or
--   surface-to-air missiles).
-- * `totals.AG.count` - all anti-ground weapons (everything else,
--   including bombs, rockets and anti-ship weapons).
--
-- The category keys are also exposed as `AmmoCount.GUN`, `AA` and
-- `AG` constants for use by callers.
--
-- Counts accumulate across every unit passed to `add()`, so pass all
-- units of a group (or all tracked groups) to obtain a group total.
-- `addGroup()` accepts a DCS Group reference or a plain array of
-- units and handles the per-unit calls for you.
--
-- A unit that does not exist, is dead, or has no `getAmmo` method is
-- treated as carrying no ammo. The `known` field stays `true` until
-- any unit's ammo state is genuinely unreportable (`getAmmo`
-- returned `nil`), at which point the totals are incomplete;
-- `reset()` clears the totals and re-arms `known`.
-- @classmod dcsext.objects.AmmoCount

local class = require("dcsext.class")
local dcsWorld = require("dcsext.world")

-- The category keys used to index the `totals` table.
local AA   = "AA"
local AG   = "AG"
local GUN  = "GUN"

local isAAMissile = {
	[Weapon.MissileCategory.AAM] = true,
	[Weapon.MissileCategory.SAM] = true,
}

-- Categorize a weapon into one of the GUN, AA or AG categories. If
-- specific classification cannot be found we classify it as a ground
-- weapon.
local function categorize(weapon)
	if weapon.desc.category == Weapon.Category.SHELL then
		return GUN
	elseif weapon.desc.category == Weapon.Category.MISSILE and
			isAAMissile[weapon.desc.missileCategory] then
		return AA
	end
	return AG
end

local AmmoCount = class("AmmoCount")

--- Constructor.
--
-- Delegates to `reset()` so every instance starts with zero totals
-- and a re-armed `known` latch.
function AmmoCount:__init()
	self:reset()
end

--- Add all weapons of a given unit to the totals.
--
-- The unit's `Unit:getAmmo()` payload is summed entry by entry;
-- calling this repeatedly sums across all units passed in.
--
-- Returns `true` when the unit's ammo state is known: the unit is
-- nil, dead, or has no `getAmmo` method, all treated as carrying no
-- ammo; or `getAmmo` returned a table (an empty table means no ammo
-- left). Returns `false` when an alive unit's `getAmmo` returned
-- `nil`; the totals are left untouched and `known` latches `false`.
-- @param unit dcs unit reference.
-- @treturn bool true when the ammo state was known.
function AmmoCount:add(unit)
	if unit == nil or type(unit.getAmmo) ~= "function" then
		-- No unit, or no ammo API, means no ammo to count.
		return true
	end
	if not dcsWorld.unit.isAlive(unit) then
		-- A dead unit carries no ammo.
		return true
	end

	local payload = unit:getAmmo()
	if payload == nil then
		self.known = false
		return false
	end

	for _, wpn in ipairs(payload) do
		local category = categorize(wpn)
		self.totals[category].count =
			self.totals[category].count + wpn.count
	end

	return true
end

--- Add a group's weapons to the totals.
--
-- `arg` is either a DCS Group reference (detected by a callable
-- `getUnits` method) or a plain array of unit references. A group
-- that is not alive carries no ammo and is skipped without touching
-- the totals; dead units inside an alive group are skipped by
-- `add()`. A non-table `arg` is a no-op.
-- @param arg a dcs group reference or array of unit references;
-- nil is a no-op.
function AmmoCount:addGroup(arg)
	if type(arg) ~= "table" then
		return
	end

	local units
	if type(arg.getUnits) == "function" then
		if not dcsWorld.group.isAlive(arg) then
			return
		end
		units = arg:getUnits()
	else
		units = arg
	end

	if type(units) ~= "table" then
		return
	end

	for i = 1, #units do
		self:add(units[i])
	end
end

--- Clear totals and re-arm the known-state latch.
--
-- Returns the container to its freshly constructed state: every
-- category count is zeroed and `known` returns to `true`.
function AmmoCount:reset()
	self.totals = {
		[AA]  = { count = 0 },
		[AG]  = { count = 0 },
		[GUN] = { count = 0 },
	}
	self.known = true
end

--- Category constant for anti-air weapons (air-to-air or
-- surface-to-air missiles).
AmmoCount.AA = AA

--- Category constant for anti-ground weapons (everything else).
AmmoCount.AG = AG

--- Category constant for projectile (shell) ammo.
AmmoCount.GUN = GUN

return AmmoCount
