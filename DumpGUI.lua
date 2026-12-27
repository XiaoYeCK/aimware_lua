local weaponNames = {
    ["Shared"] = true,
    ["Zeus"] = true,
    ["Pistol"] = true,
    ["Heavy Pistol"] = true,
    ["Submachine Gun"] = true,
    ["Rifle"] = true,
    ["Shotgun"] = true,
    ["Scout"] = true,
    ["Auto Sniper"] = true,
    ["Sniper"] = true,
    ["Light Machine Gun"] = true
}

local function dumpGUI()
    local output = ""
    local writtenPaths = {}
    local pathParts = {}

    local function formatPath()
        local path = pathParts[1]
        for index = 2, #pathParts do
            local previous = pathParts[index - 1]
            local current = pathParts[index]
            local separator = (previous == "-" or current == "-" or previous == "#" or current == "#") and "/" or "//"
            path = path .. separator .. current
        end
        return path
    end

    local function traverse(obj)
        local name = obj:GetName()
        if name == nil or name == "" then
            name = "-"
        elseif weaponNames[name] then
            name = "#"
        end

        pathParts[#pathParts + 1] = name
        local path = formatPath()
        if name ~= "-" and not writtenPaths[path] then
            output = output .. "//" .. path .. "\n"
            writtenPaths[path] = true
        end

        for child in obj:Children() do
            traverse(child)
        end
        pathParts[#pathParts] = nil
    end

    local root = gui.Reference()
    for child in root:Children() do
        traverse(child)
    end

    return output
end

file.Write("Dump.txt", dumpGUI())