local utils = require("utils")

local input = utils.read_file("input/day01_input.txt")

local keys = {}
local counts = {}
for str in string.gmatch(input, "([^" .. "\n" .. "]+)") do
    if (counts[str] == nil) then
        table.insert(keys, str)
    end
    local curr = counts[str]
    if (curr == nil) then curr = 0 end
    counts[str] = curr + 1
end

table.sort(keys, function(a, b)
    return counts[a] > counts[b]
end)
print("Most common:")
print(keys[1] * keys[2] * keys[3])

local last = #keys
print("Least common:")
print(keys[last] * keys[last - 1] * keys[last - 2])
