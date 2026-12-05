local lut = {
	r = 1,
	o = 2,
	y = 3,
	g = 4,
	b = 5,
	v = 6
}

local input_file = io.open("day_2.input", "r")
local input_program = input_file:read("*a")
input_file:close()

function calculate_distance(program)
	local distance = 0
	-- robot always starts at a red waypoint
	local position = lut.r
	for c in program:gmatch(".") do
		local next_position = lut[c]
		if next_position > position then
			distance = distance + (next_position - position)
		else
			distance = distance + (next_position - position) + 6
		end
		position = next_position
	end

	return distance
end

io.write("[Day 1 Part 1] Total distance traveled: ")
io.write(calculate_distance(input_program))
io.write("\n")

-- part deux

-- need to rearrange the program with the existing letters to maximize distance
-- traveled; because we start on a red waypoint, the order of precedence will
-- always be exactly the same: "rvbgyo"

local totals = {
	r = 0,
	o = 0,
	y = 0,
	g = 0,
	b = 0,
	v = 0
}

local precedence_lut = {
	"r",
	"v",
	"b",
	"g",
	"y",
	"o"
}

for c in input_program:gmatch(".") do
	totals[c] = totals[c] + 1
end

local arranged_program = ""

for k, v in pairs(precedence_lut) do
	for i = 1, totals[v] do
		arranged_program = arranged_program .. v
	end
end

io.write("[Day 1 Part 2] Total distance traveled: ")
io.write(calculate_distance(arranged_program))
io.write("\n")