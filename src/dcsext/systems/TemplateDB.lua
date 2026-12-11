-- SPDX-License-Identifier: LGPL-3.0

--- TemplateDB - central store for Template instances.
-- @classmod dcsext.systems.TemplateDB

local class = require("dcsext.class")
local singleton = require("dcsext.singleton")

local TemplateDB = class("TemplateDB")

--- Constructor.
function TemplateDB:__init()
	self.templates = {}
	self._logger = dcsext.env.Logger.getByName("TemplateDB")
end

--- Add a template under `name`.
-- @param name template name
-- @param template Template instance
-- @return the stored template or nil on invalid input
function TemplateDB:add(name, template)
	if type(name) ~= "string" or type(template) ~= "table" then
		self._logger:error("invalid add(%s, %s)",
			tostring(name), tostring(template))
		return nil
	end
	self.templates[name] = template
	return template
end

--- Remove a template by name.
-- @param name template name
function TemplateDB:remove(name)
	self.templates[name] = nil
end

--- Get a template by name.
-- Returns the live stored template; mutations affect all callers.
-- @param name template name
-- @return Template or nil
function TemplateDB:get(name)
	return self.templates[name]
end

--- Test whether a template exists.
-- @param name template name
-- @return boolean
function TemplateDB:has(name)
	return self.templates[name] ~= nil
end

--- Return the stored template names.
-- @return array of names
function TemplateDB:names()
	local names = {}
	for name in pairs(self.templates) do
		table.insert(names, name)
	end
	table.sort(names)
	return names
end

--- Return the number of stored templates.
-- @return number
function TemplateDB:count()
	local n = 0
	for _ in pairs(self.templates) do
		n = n + 1
	end
	return n
end

--- Remove all stored templates.
function TemplateDB:clear()
	self.templates = {}
end

--- Construct the template name for a mission group.
-- @param sortie mission sortie string (or any identifier)
-- @param groupName mission group name
-- @return template name in `<sortie>_<groupName>` form
function TemplateDB:templateName(sortie, groupName)
	return sortie .. "_" .. groupName
end

--- Read a mission file and store all of its unit groups as templates.
-- Template names are `<sortie>_<groupName>`. Returns nil in
-- sanitized environments where mission files cannot be read.
-- @param fileName mission file path
-- @return Mission instance or nil
function TemplateDB:readMission(fileName)
	local ok, mission, err = pcall(
		dcsext.env.Mission.loadfile, fileName)
	if not ok or mission == nil then
		if not ok then
			err = mission
		end
		self._logger:error(
			"failed to load mission %s: %s",
			tostring(fileName), tostring(err))
		return nil
	end

	local sortie = mission.sortie or fileName
	for name, grptbl in pairs(mission:getGroups()) do
		local tpl = dcsext.env.Template.fromMissionGroup(grptbl)
		local tplName = self:templateName(sortie, name)
		if self:has(tplName) then
			self._logger:error(
				"duplicate template(%s) " ..
				"replacing existing", tplName)
		end
		self:add(tplName, tpl)
	end

	return mission
end

singleton(TemplateDB)

return TemplateDB
