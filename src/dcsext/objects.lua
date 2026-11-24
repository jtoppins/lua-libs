-- SPDX-License-Identifier: LGPL-3.0

--- objects - wrappers around DCS game world objects.
-- Namespace aggregating the object submodules:
--
-- * `Weapon` - representation of a DCS Weapon object with impact
--   prediction helpers
-- * `AmmoCount` - totals a unit's weapons into AG/AA/GUN categories

local pkgname = "dcsext.objects"
local _t = {}

--- Representation of a DCS Weapon object with impact prediction
-- helpers.
-- @see dcsext.objects.Weapon
_t.Weapon = require(pkgname..".Weapon")

--- Totals a unit's weapons into AG, AA and GUN categories.
-- @see dcsext.objects.AmmoCount
_t.AmmoCount = require(pkgname..".AmmoCount")

return _t
