local rows = {}
local rowIndex = 0
for line in io.lines("input/day03.txt") do
    rowIndex = rowIndex + 1
    rows[rowIndex] = line
end

local function isTree(row, colIndex)
    if row == nil then return false end
    return row:sub(colIndex, colIndex) == "#"
end

local function partOne()
    local numSquares = 0
    local lastRowIndex = #rows
    for i = 1, #rows - 1 do -- no need to check the last row
        local treePositions = {}
        local row = rows[i]
        for j = 1, #row do
            local current = row:sub(j, j)
            if current == "#" then
                table.insert(treePositions, j)
            end
        end

        if #treePositions > 1 then
            for j = 1, #treePositions do
                for k = j + 1, #treePositions do
                    local firstCornerIndex = treePositions[j]
                    local secondCornerIndex = treePositions[k]
                    local distance = secondCornerIndex - firstCornerIndex
                    if distance + i <= lastRowIndex then
                        local hasThirdCorner = false
                        local hasFourthCorner = false
                        local rowToCheck = rows[distance + i]

                        if isTree(rowToCheck, firstCornerIndex) then
                            hasThirdCorner = true
                        end

                        if isTree(rowToCheck, secondCornerIndex) then
                            hasFourthCorner = true
                        end

                        if hasThirdCorner and hasFourthCorner then
                            numSquares = numSquares + 1
                        end
                    end
                end
            end
        end
    end

    return numSquares
end

local function partTwo()
    local treePositions = {}
    for rowIndex = 1, #rows do
        local row = rows[rowIndex]
        for colIndex = 1, #row do
            if isTree(row, colIndex) then
                local treeCoords = {}
                treeCoords.row = rowIndex
                treeCoords.col = colIndex
                table.insert(treePositions, treeCoords)
            end
        end
    end

    local numSquares = 0
    for i, tree in ipairs(treePositions) do
        for j = i + 1, #treePositions do
            local nextTree = treePositions[j]
            local verticalDistance = nextTree.row - tree.row
            local horizontalDistance = tree.col - nextTree.col

            local thirdCorner = {}
            thirdCorner.row = tree.row + horizontalDistance
            thirdCorner.col = tree.col + verticalDistance

            local fourthCorner = {}
            fourthCorner.row = nextTree.row + horizontalDistance
            fourthCorner.col = nextTree.col + verticalDistance

            if isTree(rows[thirdCorner.row], thirdCorner.col) and isTree(rows[fourthCorner.row], fourthCorner.col) then
                numSquares = numSquares + 1
            end
        end
    end

    return numSquares / 2
end

print("Part one:")
print("Total squares: " .. partOne())

print("Part two:")
print("Total squares: " .. partTwo())
