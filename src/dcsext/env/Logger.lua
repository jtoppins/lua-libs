-- SPDX-License-Identifier: LGPL-3.0

--- Logger. A simple leveled logger that writes to the DCS mission
-- environment log functions. Loggers are created by name and shared
-- through `getByName`. Construction memoizes by name (name-keyed
-- multiton): the first construction wins and later calls with the
-- same name return that instance, ignoring their arguments.
-- @classmod dcsext.env.Logger

local class = require("dcsext.class")
local check = require("dcsext.check")
local dcsextmath = require("dcsext.math")

if _G.log == nil or type(_G.log.write) ~= "function" then
	error("log table not found (_G.log.write)")
end

local _loggers = {}
local _settings = {
	["logfile"] = "dcs",
	["level"]   = log.ALERT + log.ERROR + log.WARNING + log.INFO,
	["logger"]  = {},
	["debug"]   = false,
}

local Logger = class("Logger")

-- Name-keyed multiton: every construction memoizes into _loggers by
-- name so all construction paths share a single instance per name.
local _mt = getmetatable(Logger)
local _origcall = _mt.__call
_mt.__call = function(cls, name, ...)
	local l = _loggers[name]
	if l == nil then
		l = _origcall(cls, name, ...)
		_loggers[name] = l
	end
	return l
end

--- Logger logging levels.
-- Aliases of the DCS `log.*` severity constants. Passing one of
-- these (or the equivalent bare `log.*` value) to `setLevel`,
-- `setDefaultLogLevel`, or a value in `setAllLogLevels` is treated
-- as a severity threshold: the level and everything more severe is
-- enabled. To output only a specific level, compose a mask from
-- the `log.*` constants directly.
Logger.level = {
	["error"] = log.ERROR,
	["warn"]  = log.WARNING,
	["info"]  = log.INFO,
	["debug"] = log.DEBUG,
}

--- Single-bit severities expand to a threshold mask; composed
-- masks are passed through unchanged.
local _thresholds = {
	[log.ERROR]   = log.ERROR,
	[log.WARNING] = log.ERROR + log.WARNING,
	[log.INFO]    = log.ERROR + log.WARNING + log.INFO,
	[log.DEBUG]   = log.ERROR + log.WARNING + log.INFO + log.DEBUG,
}

local function _toMask(lvl)
	return _thresholds[lvl] or lvl
end

--- Get the logger associated with name.
-- Creates the logger on first use so callers sharing a name share a
-- single instance.
-- @param name facility name
-- @return the Logger instance for name
function Logger.getByName(name)
	return Logger(name)
end

--- Set the default logging mask that new loggers use unless a
-- mask is specified in the logger table.
-- @param mask log level mask or a severity from Logger.level,
--   expanded to a threshold mask when a single severity is given
function Logger.setDefaultLogLevel(mask)
	_settings.level = _toMask(mask)
end

--- Set specifically named loggers to have a specified default log
-- level. This might be useful when you have a known set of named
-- loggers and some need to log at debug vs. error.
-- @param lvltbl a table where each key is the name of a logger
--      and the value is a log level mask or a severity from
--      Logger.level.
function Logger.setAllLogLevels(lvltbl)
	lvltbl = check.table(lvltbl)
	_settings.logger = lvltbl
end

--- Set the default log file name. As defined in log.set_output the filename
-- is the basename of the file excluding the suffix (.log). Only affects
-- loggers created after this call; existing loggers keep their current file.
-- @param filename string of the log file to be written in
--    <DCS>/Logs/<filename>.log
function Logger.setLogFile(filename)
	filename = check.string(filename)
	_settings.logfile = filename
end

--- Enable or disable debug level as the default for new loggers.
-- Existing loggers keep their current level.
-- @param debug value converted with dcsext.math.toBoolean
function Logger.setDebug(debug)
	_settings.debug = dcsextmath.toBoolean(debug)
end

--- Constructor.
-- @param name facility name
-- @param level log level mask or a severity from Logger.level,
--   expanded to a threshold mask when a single severity is given
-- @param logfile log file name other than 'dcs.log'
function Logger:__init(name, level, logfile)
	self.name    = check.string(name)
	self.logfile = logfile or _settings.logfile

	if level == nil and _settings.debug == true then
		level = Logger.level.debug
	end
	self.loglevel = _toMask(level or _settings.level)

	if _settings.logger ~= nil and _settings.logger[name] ~= nil then
		self.loglevel = _toMask(_settings.logger[name])
	end
	self:setOutput(log.FULL)

	self.level               = nil
	self.setDebug            = nil
	self.getByName           = nil
	self.setDefaultLogLevel  = nil
	self.setAllLogLevels     = nil
	self.setLogFile          = nil
end

--- Sets the logging level.
-- @param lvl log level mask or a severity from Logger.level,
--   expanded to a threshold mask when a single severity is given
function Logger:setLevel(lvl)
	check.number(lvl)
	self.loglevel = _toMask(lvl)
	self:setOutput(log.FULL)
end

--- Sets the output mode.
-- @param mode output mode flags
function Logger:setOutput(mode)
	log.set_output(self.logfile, self.name, self.loglevel, mode)
end

--- Log a message.
-- @param level log the message at the specified level
-- @param fmtstr format string same as string.format
-- @param ... values to format
function Logger:log(level, fmtstr, ...)
	log.write(self.name, level, string.format(fmtstr, ...))
end

--- Log an error message.
-- @param fmtstr format string same as string.format
-- @param ... values to format
function Logger:error(fmtstr, ...)
	self:log(log.ERROR, fmtstr, ...)
end

--- Log a warning message.
-- @param fmtstr format string same as string.format
-- @param ... values to format
function Logger:warn(fmtstr, ...)
	self:log(log.WARNING, fmtstr, ...)
end

--- Log an info message.
-- @param fmtstr format string same as string.format
-- @param ... values to format
function Logger:info(fmtstr, ...)
	self:log(log.INFO, fmtstr, ...)
end

--- Log a debug message.
-- @param fmtstr format string same as string.format
-- @param ... values to format
function Logger:debug(fmtstr, ...)
	self:log(log.DEBUG, fmtstr, ...)
end

return Logger
