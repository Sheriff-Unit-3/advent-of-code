#!/usr/bin/env lua

local input = dofile("./input.lua")

local cur_level = 0
local basement_entrance = 0

local function parse_input()
	for i = 1, #input do
		local char = input:sub(i, i)
		if char == "(" then
			cur_level = cur_level + 1
		elseif char == ")" then
			cur_level = cur_level - 1

			if cur_level == -1 and basement_entrance == 0 then
				basement_entrance = i
			end
		end
	end
end

parse_input()

print("Answer to puzzle 1: " .. tostring(cur_level))
print("Answer to puzzle 2: " .. tostring(basement_entrance))
