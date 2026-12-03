#!/usr/bin/env lua

local paper = 0
local ribbon = 0

for line in io.lines("./input.txt") do
	local l, w, h = line:match("(%d+)x(%d+)x(%d+)")
	local dimensions = { tonumber(l), tonumber(w), tonumber(h) }

	if l and w and h then
		local box_1, box_2, box_3 = (2 * l * w), (2 * w * h), (2 * h * l)
		if box_1 <= box_2 and box_1 <= box_3 then
			paper = paper + (box_1 / 2)
		elseif box_2 <= box_1 and box_2 <= box_3 then
			paper = paper + (box_2 / 2)
		elseif box_3 <= box_1 and box_3 <= box_2 then
			paper = paper + (box_3 / 2)
		end

		local box = box_1 + box_2 + box_3

		paper = paper + box
		table.sort(dimensions)
		ribbon = ribbon + (dimensions[1] + dimensions[1] + dimensions[2] + dimensions[2]) + (l * w * h)
	end
end

print("Solution to puzzle 1: " .. tostring(paper))
print("Solution to puzzle 2: " .. tostring(ribbon))
