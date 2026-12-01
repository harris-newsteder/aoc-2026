local tallies = {}

for line in io.lines("day_1.input") do
	local n = tonumber(line)
	if tallies[n] == nil then
		tallies[n] = 0
	end
	tallies[n] = tallies[n] + 1
end

local keys = {}

for k in pairs(tallies) do
	table.insert(keys, k)
end

-- sort descending

table.sort(keys, function (a, b)
	return tallies[a] > tallies[b]
end)

io.write("[Day 1 Part 1] Product of the three most common IDs: ")
io.write(keys[1] * keys[2] * keys[3])
io.write("\n")

-- sort ascending

table.sort(keys, function (a, b)
	return tallies[a] < tallies[b]
end)

io.write("[Day 1 Part 2] Product of the three least common IDs: ")
io.write(keys[1] * keys[2] * keys[3])
io.write("\n")