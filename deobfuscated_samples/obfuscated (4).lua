local StringUtils = {}

function StringUtils.trim(str)
    return str:match("^%s*(.-)%s*$")
end

function StringUtils.split(str, sep)
    local result = {}
    for part in str:gmatch("[^" .. sep .. "]+") do
        result[#result + 1] = part
    end
    return result
end

function StringUtils.startsWith(str, prefix)
    return str:sub(1, #prefix) == prefix
end

function StringUtils.endsWith(str, suffix)
    return str:sub(-#suffix) == suffix
end

function StringUtils.padLeft(str, length, padChar)
    padChar = padChar or " "
    while #str < length do
        str = padChar .. str
    end
    return str
end

function StringUtils.padRight(str, length, padChar)
    padChar = padChar or " "
    while #str < length do
        str = str .. padChar
    end
    return str
end

function StringUtils.contains(str, substr)
    return str:find(substr, 1, true) ~= nil
end

function StringUtils.replace(str, pattern, replacement)
    return str:gsub(pattern, replacement)
end

function StringUtils.count(str, substr)
    local count = 0
    local searchPos = 1
    while true do
        local foundPos = str:find(substr, searchPos, true)
        if not foundPos then
            break
        end
        count = count + 1
        searchPos = foundPos + #substr
    end
    return count
end

return StringUtils
