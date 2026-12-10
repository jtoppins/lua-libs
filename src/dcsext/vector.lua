-- SPDX-License-Identifier: LGPL-3.0

--- Vector math library.

require("math")
local class = require("dcsext.class")

local function _dotproduct(U, V)
	return (U.x or 0) * (V.x or 0) +
		(U.y or 0) * (V.y or 0) +
		(U.z or 0) * (V.z or 0)
end

local unitvec

--- 2D Vector Math.
-- Metamethods support scalar addition, subtraction, multiplication,
-- and division. There is also support for strict equality and string
-- serialization.
local Vec2 = class("Vec2")

-- String representation of vector
function Vec2.__mt.__tostring(vec)
	return string.format("(%g, %g)", vec.x, vec.y)
end

-- Strict equality.
function Vec2.__mt.__eq(self, rhs)
	return (type(rhs) == "table") and (self.x == rhs.x) and
		(self.y == rhs.y)
end

-- Unitary minus
function Vec2.__mt.__unm(self)
	local r = Vec2()
	r.x = -self.x
	r.y = -self.y
	return r
end

-- Vector addition.
function Vec2.__mt.__add(self, rhs)
	assert(type(rhs) == "table" and rhs.x ~= nil and rhs.y ~= nil,
		"value error: illegal addition rhs not a 2D vector")
	local r = Vec2()
	r.x = self.x + rhs.x
	r.y = self.y + rhs.y
	return r
end

-- Vector subtraction.
function Vec2.__mt.__sub(self, rhs)
	assert(type(rhs) == "table" and rhs.x ~= nil and rhs.y ~= nil,
		"value error: illegal subtraction rhs not a 2D vector")
	local r = Vec2()
	r.x = self.x - rhs.x
	r.y = self.y - rhs.y
	return r
end

-- Scalar multiplication.
function Vec2.__mt.__mul(self, s)
	local r = Vec2()

	if type(self) == "number" and type(s) == "table" then
		r.x = self * s.x
		r.y = self * s.y
	elseif type(self) == "table" and type(s) == "number" then
		r.x = self.x * s
		r.y = self.y * s
	else
		return nil
	end

	return r
end

-- Scalar division
function Vec2.__mt.__div(self, rhs)
	assert(type(rhs) == "number",
		"value error: illegal division rhs not a number")
	local r = Vec2()
	r.x = self.x / rhs
	r.y = self.y / rhs
	return r
end

-- Cross product '^'
function Vec2.__mt.__pow(self, rhs)
	assert((type(rhs) == "table") and rhs.x ~= nil and rhs.y ~= nil,
		"value error: illegal cross-product rhs not a 2D vector")
	return self.x * rhs.y - self.y * rhs.x
end

--- Constructor. Create Vec2 object from `obj`. The constructor
-- never fails and if no coordinate elements are detected all values
-- will be zero.
-- @param obj can be a 2d or 3d object of DCS or Vector class origin
--     the constructor will select the correct fields to convert to
--     a normal 2d object based on some DCS particulars.
function Vec2:__init(obj)
	if obj == nil then
		self.x = 0
		self.y = 0
	else
		self.x = obj.x or 0
		if obj.z then
			self.y = obj.z
		else
			self.y = obj.y or 0
		end
	end
	self.new = nil
end

--- Constructor. Create Vec2 object from `x` and `y` coordinates.
-- The constructor never fails and if no coordinate elements are detected
-- all values will be zero.
-- @param x coordinate x (nil defaults to 0)
-- @param y coordinate y (nil defaults to 0)
function Vec2.new(x, y)
	local r = Vec2()
	r.x = x or 0
	r.y = y or 0
	return r
end

--- Reset the current Vec2 to the specified x & y values.
-- @param x new x coordinate (nil defaults to 0)
-- @param y new y coordinate (nil defaults to 0)
function Vec2:set(x, y)
	self.x = x or 0
	self.y = y or 0
end

--- Create a raw lua table with 'x' and 'y' keys. Used for passing to
-- DCS functions.
function Vec2:get()
	return { ["x"] = self.x, ["y"] = self.y }
end

--- Calculate the vector magnitude.
function Vec2:magnitude()
	return math.sqrt(self.x * self.x + self.y * self.y)
end

--- Alias to get the magnitude of the vector.
Vec2.length = Vec2.magnitude

--- Translate a Vec2.
-- @param dx offset along x (optional)
-- @param dy offset along y (optional)
function Vec2:translate(dx, dy)
	local r = Vec2()
	r.x = self.x + (dx or 0)
	r.y = self.y + (dy or 0)
	return r
end

--- Rotate the 2D vector. Using standard right-hand rule rotation,
-- counter-clockwise for positive values of theta.
-- @param theta rotation angle in radians (counter-clockwise positive)
function Vec2:rotate(theta)
	local sint = math.sin(theta)
	local cost = math.cos(theta)
	local r = Vec2()
	r.x = self.x * cost - self.y * sint
	r.y = self.x * sint + self.y * cost
	return r
end

--- 3D Vector Math
-- Metamethods support scalar addition, subtraction, multiplication,
-- and division. There is also support for strict equality and string
-- serialization.
local Vec3 = class("Vec3")

-- String representation of vector
function Vec3.__mt.__tostring(vec)
	return string.format("(%g, %g, %g)", vec.x, vec.y, vec.z)
end

-- Strict equality.
function Vec3.__mt.__eq(self, rhs)
	return (type(rhs) == "table") and (self.x == rhs.x) and
	       (self.y == rhs.y) and (self.z == rhs.z)
end

-- Unitary minus
function Vec3.__mt.__unm(self)
	local r = Vec3()
	r.x = -self.x
	r.y = -self.y
	r.z = -self.z
	return r
end

-- Vector addition.
function Vec3.__mt.__add(self, rhs)
	assert((type(rhs) == "table") and rhs.x ~= nil and
		rhs.y ~= nil and rhs.z ~= nil,
		"value error: illegal addition rhs not a 3D vector")
	local r = Vec3()
	r.x = self.x + rhs.x
	r.y = self.y + rhs.y
	r.z = self.z + rhs.z
	return r
end

-- Vector subtraction.
function Vec3.__mt.__sub(self, rhs)
	assert((type(rhs) == "table") and rhs.x ~= nil and
		rhs.y ~= nil and rhs.z ~= nil,
		"value error: illegal subtraction rhs not a 3D vector")
	local r = Vec3()
	r.x = self.x - rhs.x
	r.y = self.y - rhs.y
	r.z = self.z - rhs.z
	return r
end

-- Scalar multiplication.
function Vec3.__mt.__mul(self, s)
	local r = Vec3()

	if type(self) == "number" and type(s) == "table" then
		r.x = self * s.x
		r.y = self * s.y
		r.z = self * s.z
	elseif type(self) == "table" and type(s) == "number" then
		r.x = self.x * s
		r.y = self.y * s
		r.z = self.z * s
	else
		return nil
	end

	return r
end

-- Scalar division
function Vec3.__mt.__div(self, rhs)
	assert(type(rhs) == "number",
		"value error: illegal division rhs not a number")
	local r = Vec3()
	r.x = self.x / rhs
	r.y = self.y / rhs
	r.z = self.z / rhs
	return r
end

-- Cross product '^'
function Vec3.__mt.__pow(self, rhs)
	assert((type(rhs) == "table") and rhs.x ~= nil and
		rhs.y ~= nil and rhs.z ~= nil,
		"value error: illegal cross-product rhs not a 3D vector")
	local r = Vec3()
	r.x = self.y * rhs.z - self.z * rhs.y
	r.y = self.z * rhs.x - self.x * rhs.z
	r.z = self.x * rhs.y - self.y * rhs.x
	return r
end

--- Constructor. Create Vec3 object from `obj`. The constructor never
-- fails and if no coordinate elements are detected all values will be
-- zero.
-- @param obj can be a 2d or 3d object of DCS or Vector class origin
--     the constructor will select the correct fields to convert to
--     a normal 3d object based on some DCS particulars.
function Vec3:__init(obj)
	if obj == nil then
		self.x = 0
		self.y = 0
		self.z = 0
	else
		self.x = obj.x or 0

		if obj.z then
			self.y = obj.y or 0
			self.z = obj.z
		else
			self.y = obj.alt or 0
			self.z = obj.y or 0
		end
	end
	self.new = nil
end

--- Constructor. Create Vec3 object from `x`, `y`, and `z` values.
-- The constructor never fails and if no coordinate elements are detected
-- all values will be zero.
-- @param x coordinate x (nil defaults to 0)
-- @param y coordinate y (nil defaults to 0)
-- @param z coordinate z (nil defaults to 0)
function Vec3.new(x, y, z)
	local r = Vec3()
	r.x = x or 0
	r.y = y or 0
	r.z = z or 0
	return r
end

--- Reset the current Vec3 to the specified x, y, & z values.
-- @param x new x coordinate (nil defaults to 0)
-- @param y new y coordinate (nil defaults to 0)
-- @param z new z coordinate (nil defaults to 0)
function Vec3:set(x, y, z)
	self.x = x or 0
	self.y = y or 0
	self.z = z or 0
end

--- Create a raw lua table with 'x', 'y', and 'z' keys. Used for passing
-- to DCS functions.
function Vec3:get()
	return { ["x"] = self.x, ["y"] = self.y, ["z"] = self.z }
end

--- Calculate the vector magnitude.
function Vec3:magnitude()
	return math.sqrt(self.x * self.x + self.y * self.y +
		self.z * self.z)
end

--- Alias to get the magnitude of the vector.
Vec3.length = Vec3.magnitude

--- Translate a Vec3.
-- @param dx offset along x (optional)
-- @param dy offset along y (optional)
-- @param dz offset along z (optional)
function Vec3:translate(dx, dy, dz)
	local r = Vec3()
	r.x = self.x + (dx or 0)
	r.y = self.y + (dy or 0)
	r.z = self.z + (dz or 0)
	return r
end

--- Rotate Vec3 about the Z axis.
-- @param theta angle of rotation in radians (right-hand rule about Z axis)
function Vec3:rotZ(theta)
	local sint = math.sin(theta)
	local cost = math.cos(theta)
	local r = Vec3()
	r.x = self.x * cost - self.y * sint
	r.y = self.x * sint + self.y * cost
	r.z = self.z
	return r
end

--- Alias to rotZ so the same API exists for Vec2 & Vec3 classes.
Vec3.rotate = Vec3.rotZ

--- Rotate Vec3 about the X axis.
-- @param theta angle of rotation in radians (right-hand rule about X axis)
function Vec3:rotX(theta)
	local sint = math.sin(theta)
	local cost = math.cos(theta)
	local r = Vec3()
	r.x = self.x
	r.y = self.y * cost - self.z * sint
	r.z = self.y * sint + self.z * cost
	return r
end

--- Rotate Vec3 about the Y axis.
-- @param theta angle of rotation in radians (right-hand rule about Y axis)
function Vec3:rotY(theta)
	local sint = math.sin(theta)
	local cost = math.cos(theta)
	local r = Vec3()
	r.x = self.z * sint + self.x * cost
	r.y = self.y
	r.z = self.z * cost - self.x * sint
	return r
end

--- Rotate Vec3 about an arbitrary axis using Rodrigues' rotation
-- formula. Positive values of theta rotate according to the
-- right-hand rule about the axis.
-- @param axis non-zero axis of rotation, any table convertible by
--     the Vec3 constructor; the axis is normalized internally
-- @param theta angle of rotation in radians
-- @return the rotated vector
function Vec3:rotAxis(axis, theta)
	local a = axis
	if not (type(a) == "table" and a.isa and a:isa(Vec3)) then
		a = Vec3(axis)
	end
	local k = unitvec(a)
	local cosa = math.cos(theta)
	local sina = math.sin(theta)
	local versa = 1.0 - cosa
	local dotkv = _dotproduct(k, self) * versa
	local cx = k.y * self.z - k.z * self.y
	local cy = k.z * self.x - k.x * self.z
	local cz = k.x * self.y - k.y * self.x

	local v = {}
	v.x = self.x * cosa + cx * sina + k.x * dotkv
	v.y = self.y * cosa + cy * sina + k.y * dotkv
	v.z = self.z * cosa + cz * sina + k.z * dotkv
	return Vec3(v)
end

--- Calculate the unit vector of `vec`.
-- @param vec vector to calculate the unit vector of.
-- @return unit vector of vec
unitvec = function(vec)
	local l = vec:magnitude()

	if l == 0 then
		return nil
	end

	if vec.z ~= nil then
		return Vec3.new(vec.x / l, vec.y / l, vec.z / l)
	end
	return Vec2.new(vec.x / l, vec.y / l)
end

local _t = {}
_t.Vec2 = Vec2
_t.Vec3 = Vec3

--- Get the bearing or azimuth between two points.
-- @param vec1 vector/point the bearing is measured from
-- @param vec2 optional will be assumed to be zero,zero
-- @return bearing in radians
-- @within vector
function _t.bearing(vec1, vec2)
	vec1 = _t.Vec2(vec1)
	vec2 = _t.Vec2(vec2)

	return math.atan2(vec1.y - vec2.y, vec1.x - vec2.x)
end

--- Calculate the distance between `vec1` and `vec2`.
-- @param vec1 first vector.
-- @param vec2 second vector.
-- @return distance between vec1 and vec2
-- @within vector
function _t.distance(vec1, vec2)
	local dx = (vec2.x or 0) - (vec1.x or 0)
	local dy = (vec2.y or 0) - (vec1.y or 0)
	local dz = (vec2.z or 0) - (vec1.z or 0)
	return math.sqrt(dx * dx + dy * dy + dz * dz)
end

--- Calculate the unit vector of `vec`.
-- @param vec vector to calculate the unit vector of.
-- @return unit vector of vec or nil if the magnitude is zero
-- @within vector
_t.unitvec = unitvec

--- Dot product of vectors U and V. The vectors must be of the same
-- order.
-- @param U vector
-- @param V vector
-- @return scalar value
-- @within vector
function _t.dot(U, V)
	assert((U:isa(Vec2) and V:isa(Vec2)) or
		   (U:isa(Vec3) and V:isa(Vec3)),
		   "vectors are not of the same order")
	return _dotproduct(U, V)
end

--- Angle between 2D vectors A and B in radians
-- @param A first vector
-- @param B second vector
-- @return angle in radians
-- @within vector
function _t.angle(A, B)
	local dot = _t.dot(A, B)
	return math.acos(dot / (A:magnitude() * B:magnitude()))
end

--- Projection of A onto B.
-- @param A vector to project
-- @param B vector to project onto
-- @return the projected vector of A onto B
-- @within vector
function _t.projection(A, B)
	local dotAB = _t.dot(A, B)
	local dotBB = _t.dot(B, B)
	local scale = dotAB / dotBB

	if B.z ~= nil then
		return _t.Vec3.new(B.x * scale, B.y * scale,
			B.z * scale)
	end
	return _t.Vec2.new(B.x * scale, B.y * scale)
end

return _t
