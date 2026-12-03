#!/usr/bin/env lua

local input = dofile("./input.lua")

local function reorder_input()
	local chars = {
		r = "",
		o = "",
		y = "",
		g = "",
		b = "",
		v = "",
	}
	for i = 1, #input do
		local char = input:sub(i, i)
		chars[char] = chars[char] .. char
	end
	input = chars.r .. chars.v .. chars.b .. chars.g .. chars.y .. chars.o
end

local function parse_input()
	local distance = 0
	local waypoints = "oygbvroygbvroygbvr"
	for i = 1, #input do
		local char = input:sub(i, i)
		for i2 = 1, #waypoints do
			local waypoint = waypoints:sub(i2, i2)
			if char == waypoint then
				if i2 > 6 then
					i2 = i2 - 6
				end
				waypoints = waypoints:sub(i2 + 1) .. waypoints:sub(1, i2)
				prev_distance = distance
				distance = distance + i2
				break
			end
		end
	end
	return distance
end

print("Answer to puzzle 1 is: " .. tostring(parse_input()))
reorder_input()
print("Answer to puzzle 2 is: " .. tostring(parse_input()))
