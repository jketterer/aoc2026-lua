local utils = require("utils")

local fileInput = utils.read_file("input/day02.txt")

local waypoints = "roygbv"
local path = "r"

local function partOne(input)
    for i = 1, #input - 1 do
        local nextWaypoint = input:sub(i, i)
        local nextWaypointIndex = waypoints:find(nextWaypoint, 1, true)

        local startingWaypoint = path:sub(#path, #path)
        local startingWaypointIndex = waypoints:find(startingWaypoint, 1, true)

        local addedPath = ""
        if nextWaypointIndex <= startingWaypointIndex then
            local remainingWaypoints = waypoints:sub(startingWaypointIndex + 1, #waypoints)
            addedPath = remainingWaypoints .. waypoints:sub(1, nextWaypointIndex)
        else
            addedPath = waypoints:sub(startingWaypointIndex + 1, nextWaypointIndex)
        end

        path = path .. addedPath
    end

    return "Total distance: " .. #path - 1
end

local function partTwo(input)
    -- loop through program to get numOccurences for each waypoint
    local programCounts = {}
    for i = 1, #input - 1 do
        local nextWaypoint = input:sub(i, i)
        local numOccurences = programCounts[nextWaypoint]
        if (numOccurences == nil) then numOccurences = 0 end
        programCounts[nextWaypoint] = numOccurences + 1
    end

    -- always start with the first waypoint
    local totalDistance = 0
    local firstWaypoint = waypoints:sub(1, 1)
    local numOccurences = programCounts[firstWaypoint]
    if (numOccurences == nil) then numOccurences = 0 end
    totalDistance = totalDistance + (numOccurences * #waypoints)

    -- loop through the remaining endpoints
    local lastWaypoint = firstWaypoint
    for i = #waypoints, 2, -1 do
        local nextWaypoint = waypoints:sub(i, i)
        local numOccurences = programCounts[nextWaypoint]
        local nextWaypointIndex = waypoints:find(nextWaypoint, 1, true)
        local lastWaypointIndex = waypoints:find(lastWaypoint, 1, true)

        -- first change of waypoints only travels the distance between them
        local distance = nextWaypointIndex - lastWaypointIndex
        if (distance < 0) then distance = distance + #waypoints end

        -- skip here because lua has no continue keyword        
        if (numOccurences ~= nil) then
            -- multiply and add to total distance, replacing one with the initial jump
            totalDistance = totalDistance + distance + ((numOccurences - 1) * #waypoints)
            lastWaypoint = nextWaypoint
        end

    end

    return "Total distance: " .. totalDistance
end

print("Part One")
print(partOne(fileInput))

print("Part Two")
print(partTwo(fileInput))
