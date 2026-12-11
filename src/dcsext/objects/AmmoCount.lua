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
-- Counts accumulate across every unit passed to `add()`, so pass all
-- units of a group (or all tracked groups) to obtain a group total.
-- @classmod dcsext.objects.AmmoCount

local class = require("dcsext.class")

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
function AmmoCount:__init()
	self.totals = {
		[AA]  = { count = 0 },
		[AG]  = { count = 0 },
		[GUN] = { count = 0 },
	}
end

--- Add all weapons of a given unit to the totals.
--
-- The unit's `Unit:getAmmo()` payload is summed entry by entry;
-- calling this repeatedly sums across all units passed in.
--
-- Returns `true` when the unit's ammo state is known (`getAmmo`
-- returned a table; an empty table means no ammo left) and `false`
-- when it is unknown (`getAmmo` returned `nil`, or the unit has no
-- `getAmmo` method). On `false` the totals are left untouched.
-- @param unit dcs unit reference.
-- @treturn bool true when the ammo state was known.
function AmmoCount:add(unit)
	if unit == nil or type(unit.getAmmo) ~= "function" then
		return false
	end

	local payload = unit:getAmmo()
	if payload == nil then
		return false
	end

	for _, wpn in ipairs(payload) do
		local category = categorize(wpn)
		self.totals[category].count =
			self.totals[category].count + wpn.count
	end

	return true
end

--- Category constant for anti-air weapons (air-to-air or
-- surface-to-air missiles).
AmmoCount.AA = AA

--- Category constant for anti-ground weapons (everything else).
AmmoCount.AG = AG

--- Category constant for projectile (shell) ammo.
AmmoCount.GUN = GUN

return AmmoCount
