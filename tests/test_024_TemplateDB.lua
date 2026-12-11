-- SPDX-License-Identifier: LGPL-3.0
require 'busted.runner'()
require("dcsext")

local TemplateDB = dcsext.systems.TemplateDB

local function stubDesc()
	stub(Unit, "getDescByName").invokes(function(typeName)
		if typeName == "A-10C" then
			return { category = Unit.Category.AIRPLANE }
		end
		return nil
	end)
end

describe("TemplateDB", function()
	before_each(function()
		dcsext.singleton.resetSingleton("TemplateDB")
		stubDesc()
	end)

	test("singleton", function()
		local a = TemplateDB()
		local b = TemplateDB()
		assert.is.equal(a, b)
	end)

	test("store methods", function()
		local db = TemplateDB()
		local tpl = dcsext.env.Template.group(1, {
			name = "G",
			units = { { name = "u", type = "A-10C", x = 0, y = 0 } },
		})
		db:add("t1", tpl)
		assert.is_true(db:has("t1"))
		assert.is.equal(tpl, db:get("t1"))
		assert.is.equal(1, db:count())
		assert.is.same({ "t1" }, db:names())
		db:remove("t1")
		assert.is_false(db:has("t1"))
		assert.is.equal(0, db:count())
	end)

	test("clear", function()
		local db = TemplateDB()
		db:add("a", dcsext.env.Template.group(1, {
			name = "G",
			units = { { name = "u", type = "A-10C", x = 0, y = 0 } },
		}))
		db:clear()
		assert.is.equal(0, db:count())
	end)

	test("readMission does not error when mission files cannot be read", function()
		local db = TemplateDB()
		local result = db:readMission("mission.miz")
		assert.is_nil(result)
	end)

	test("add validates input", function()
		local db = TemplateDB()
		local bad1 = db:add(nil, nil)
		assert.is_nil(bad1)
		local bad2 = db:add("t1", "not-a-template")
		assert.is_nil(bad2)
		local good = db:add("t1", { name = "x" })
		assert.is.table(good)
		assert.is.equal(good, db:get("t1"))
	end)

	test("templateName format", function()
		local db = TemplateDB()
		assert.is.equal("SORTIE_Grp",
			db:templateName("SORTIE", "Grp"))
	end)

	test("readMission duplicates use the stored name", function()
		local db = TemplateDB()
		local logged = {}
		db._logger = {
			error = function(_, fmt, ...)
				table.insert(logged, string.format(fmt, ...))
			end,
		}
		local group = {
			countryid = 1,
			category = Unit.Category.AIRPLANE,
			data = { name = "Grp",
				units = { { name = "u", type = "A-10C",
					x = 0, y = 0 } } },
		}
		local mission = {
			sortie = "SORTIE",
			getGroups = function(_self)
				return { Grp = group }
			end,
		}
		stub(dcsext.env.Mission, "loadfile").returns(mission)
		db:readMission("mission.miz")
		assert.is.equal(1, db:count())
		assert.is.equal("SORTIE_Grp", db:names()[1])
		assert.is.equal(0, #logged)
		local first = db:get("SORTIE_Grp")
		db:readMission("mission.miz")
		assert.is.equal(1, db:count())
		assert.is_not.equal(first, db:get("SORTIE_Grp"))
		assert.is.equal(1, #logged)
		assert.is_not_nil(string.match(logged[1], "SORTIE_Grp"))
	end)
end)
