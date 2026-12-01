#!/usr/bin/env lua

print("Welcome to Advent of Code's day 1 puzzle 1's solution!")
print("Sit back and let the code figure it out!")

local input = dofile("./input.lua")

local id_table = {}

local function parse_input()
	assert(input, "[ERROR] loading input.lua failed")
	for _, id in ipairs(input) do
		local id_string = tostring(id)
		if id_table[id_string] then
			id_table[id_string] = id_table[id_string] + 1
		else
			id_table[id_string] = 1
		end
	end
	print("Parsing input complete!")
end

local function parse_table_top()
	local top_1, top_2, top_3 = { id = 0, num = 0 }, { id = 0, num = 0 }, { id = 0, num = 0 }
	for id, num in pairs(id_table) do
		id = tonumber(id)
		if num > top_1.num then
			top_3 = top_2
			top_2 = top_1
			top_1 = { id = id, num = num }
		elseif num > top_2.num then
			top_3 = top_2
			top_2 = { id = id, num = num }
		elseif num > top_3.num then
			top_3 = { id = id, num = num }
		end
	end
	return top_1.id, top_2.id, top_3.id
end

local function parse_table_bottom()
	local tom_1, tom_2, tom_3 = { id = 0, num = 999 }, { id = 0, num = 999 }, { id = 0, num = 999 }
	for id, num in pairs(id_table) do
		id = tonumber(id)
		if num < tom_1.num then
			tom_3 = tom_2
			tom_2 = tom_1
			tom_1 = { id = id, num = num }
		elseif num < tom_2.num then
			tom_3 = tom_2
			tom_2 = { id = id, num = num }
		elseif num < tom_3.num then
			tom_3 = { id = id, num = num }
		end
	end
	return tom_1.id, tom_2.id, tom_3.id
end

local function multiply_3(num_1, num_2, num_3)
	return num_1 * num_2 * num_3
end

parse_input()
print("Answer to puzzle 1: " .. tostring(multiply_3(parse_table_top())))
print("Answer to puzzle 2: " .. tostring(multiply_3(parse_table_bottom())))
