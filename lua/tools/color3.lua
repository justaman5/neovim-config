local M = {}

----------------------------------// CREATION \\------------------------------

-- args must be in a range from 0 to 1
M.create = function(red, green, blue)
	return {
		r = red * 255,
		g = green * 255,
		b = blue * 255,
	}
end

M.from_rgb = function(red, green, blue)
	return {
		r = red,
		g = green,
		b = blue,
	}
end

M.from_hsv = function(hue, saturation, value)
	hue = hue / 360
	saturation = saturation / 100
	value = value / 100

	local r, g, b
	local i = math.floor(hue * 6)
	local f = hue * 6 - 1
	local p = value * (1 - saturation)
	local q = value * (1 - f * saturation)
	local t = value * (1 - (1 - f) * saturation)

	local t2 = i % 6

	-- no switch statement :(
	if t2 == 0 then
		r, g, b = value, t, p
	elseif t == 1 then
		r, g, b = q, value, p
	elseif t == 2 then
		r, g, b = p, value, t
	elseif t == 3 then
		r, g, b = p, q, value
	elseif t == 4 then
		r, g, b = t, p, value
	elseif t == 5 then
		r, g, b = value, p, q
	end

	return {
		r = math.floor(r * 255 + 0.5),
		g = math.floor(g * 255 + 0.5),
		b = math.floor(b * 255 + 0.5)
	}
end

M.from_hex = function(hex_str)
	hex_str = string.gsub(hex_str, '#', '') -- remove the # from the start

   -- extract pairs of characters and convert from base 16 to integer
   local r = tonumber(string.sub(hex_str, 1, 2), 16)
   local g = tonumber(string.sub(hex_str, 3, 4), 16)
   local b = tonumber(string.sub(hex_str, 5, 6), 16)

   return r, g, b
end



--------------------------------// TRANSFORM \\-------------------------------


M.blend = function(base, goal, alpha)
	return {
		r = base.r * (1 - alpha) + goal.r * alpha,
		g = base.g * (1 - alpha) + goal.g * alpha,
		b = base.b * (1 - alpha) + goal.b * alpha,
	}
end

M.to_hsv = function(color)
	local r, g, b = color.r / 255, color.g / 255, color.b / 255
	local cmax, cmin = math.max(r, g, b), math.min(r, g, b)

	local delta = cmax - cmin
	local h, s, v = 0, 0, cmax

	if cmax == 0 then
		s = 0
	else
		s = delta / cmax
	end

	if delta == 0 then
		h = 0
	elseif cmax == r then
      h = 60 * (((g - b) / delta) % 6)
	elseif cmax == g then
      h = 60 * ((b - r) / delta + 2)
   else
      h = 60 * ((r - g) / delta + 4)
	end

	return h, s, v
end

M.to_hex = function(color)
	return string.format("#%02X%02X%02X", color.r, color.g, color.b)
end

return M
