local utils = {}

function utils.read_file(path)
    local file = io.open(path, "rb")
    if not file then return nil end

    local content = file:read("*all")
    file:close()
    return content
end

function utils.print_table(tableToPrint)
    print(table.concat(tableToPrint, ", "))
end

return utils
