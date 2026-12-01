local utils = {}

function utils.read_file(path)
    local file = io.open(path, "rb")
    if not file then return nil end

    local content = file:read("*all")
    file:close()
    return content
end

return utils
