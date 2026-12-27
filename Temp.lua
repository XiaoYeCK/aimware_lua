Space = " "
Enter = "\n"
Tab = "\t"

WeaponList = {
    "Shared",
    "Zeus",
    "Pistol",
    "Heavy Pistol",
    "Submachine Gun",
    "Rifle",
    "Shotgun",
    "Scout",
    "Auto Sniper",
    "Sniper",
    "Light Machine Gun"
}

local WeaponNameSet = {}
for _, name in ipairs(WeaponList) do
    WeaponNameSet[name] = true
end

function DumpGUI()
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
        local unnamed = name == nil or name == ""
        if unnamed then
            name = "-"
        elseif WeaponNameSet[name] then
            name = "#"
        end

        pathParts[#pathParts + 1] = name
        local path = formatPath()
        if not writtenPaths[path] then
            output = output .. path .. "\n"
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

file.Write("Dump.txt", DumpGUI())

function NewPrint(...)
    gui.SetValue("misc.log.console", true)
    print(..., Enter)
end

function FR(...)
    local names = {...}
    if #names == 0 then
        return
    end

    local function matches(obj, name)
        local currentName = obj:GetName()
        if name == "*" then
            return true
        elseif name == "#" then
            return WeaponNameSet[currentName] == true
        elseif name == "-" then
            return currentName == nil or currentName == ""
        end
        return currentName == name
    end

    local function matchAt(obj, index)
        if names[index] == "*" then
            if index == #names then
                for child in obj:Children() do
                    return child
                end
            end
            for child in obj:Children() do
                local match = matchAt(child, index + 1)
                if match then
                    return match
                end
                match = matchAt(child, index)
                if match then
                    return match
                end
            end
            return
        end

        if not matches(obj, names[index]) then
            return
        end
        if index == #names then
            return obj
        end

        for child in obj:Children() do
            local match = matchAt(child, index + 1)
            if match then
                return match
            end
        end
    end

    local function findFirst(parent)
        for child in parent:Children() do
            local match = matchAt(child, 1)
            if match then
                return match
            end
            match = findFirst(child)
            if match then
                return match
            end
        end
    end

    return findFirst(gui.Reference())
end

function SN(RF,Name)
    RF:SetName(Name)
end

function SO(RF, ...)
    RF:SetOptions(...)
end

function SD(RF,Description)
    RF:SetDescription(Description)
end

    TransData = [=[
Configurations||参数
Configurations//Local||本地
Configurations//Local/-/Create||创建
Legitbot||自瞄
Legitbot/*/Aiming||常规
Legitbot/*/Aiming/Enabled||总开关
Legitbot/*/Aiming/Aim Key||热键
Legitbot/*/Aiming/Always On||常开
Legitbot/*/Aiming/#/Smoothing||平滑
Legitbot/*/Aiming/#/Smoothing/*/Curve||曲线
Legitbot/*/Aiming/#/Smoothing Method||平滑方法||选择平滑工作的模式||动态||静态
Legitbot/*/Aiming/#/Humanize||人性化
Legitbot/*/Target||瞄准
Legitbot/*/Target/#/Fov||范围
Legitbot/*/Target/#/Fov/*/Minimum Fov||最小范围
Legitbot/*/Target/#/First Shot Delay||首发延迟
Legitbot/*/Target/#/Target Switch Delay||目标切换延迟
Legitbot/*/Target/#/Non-Sticky Target||超范围中断自瞄
Legitbot/*/Accuracy||准确性
Legitbot/*/Accuracy/#/Recoil Control||压枪||||禁用||自瞄时||开火时
Legitbot/*/Accuracy/#/Horizontal Recoil||水平压枪
Legitbot/*/Accuracy/#/Vertical Recoil||垂直压枪
Legitbot/*/Accuracy/#/Auto Stop||自动急停
Legitbot/*/Hitbox||部位
Legitbot/*/Hitbox/#/Minimum Damage||最低伤害
Legitbot/*/Hitbox/#/Nearest To Crosshair||准星距离优先
Legitbot/*/Hitbox/#/Hitbox Advance Multiplier||部位切换速度
Legitbot/*/Hitbox/#/Visibility||可见性
Legitbot/*/Hitbox/#/Visibility/Auto Wall||穿墙
Legitbot/*/Hitbox/#/Visibility/Through Smoke||穿烟
Legitbot/*/Hitbox/#/Reaction Time||反应时间
Legitbot/*/Extra||增强
Legitbot/*/Extra/#/Backtrack||回溯
Legitbot/*/Extra/Auto Pistol Interval||手枪连发间隔
Triggerbot||扳机
Triggerbot/*/Main||常规
Triggerbot/*/Main/Enabled||总开关
Triggerbot/*/Main/Trigger Key||热键
Triggerbot/*/Main/Auto Fire||自动开火
Triggerbot/*/Main/Knife Triggerbot||自动刀
]=]

    local weaponNames = {}
    for _, name in ipairs(WeaponList) do
        weaponNames[name] = true
    end

    local function splitPath(path)
        local parts = {}
        for part in string.gmatch(path .. "/", "(.-)/") do
            if part ~= "" then
                parts[#parts + 1] = part
            end
        end
        return parts
    end

    local function splitFields(line)
        local fields = {}
        for field in string.gmatch(line .. "||", "(.-)||") do
            fields[#fields + 1] = field
        end
        return fields
    end

    local function matchesName(obj, part)
        local name = obj:GetName()
        if part == "*" then
            return true
        elseif part == "#" then
            return weaponNames[name] == true
        elseif part == "-" then
            return name == nil or name == ""
        end
        return name == part
    end

    local function collectChildren(obj)
        local children = {}
        for child in obj:Children() do
            children[#children + 1] = child
        end
        return children
    end

    local function findPathMatches(path)
        local parts = splitPath(path)
        local found = {}

        local function matchFrom(obj, partIndex)
            if parts[partIndex] == "*" then
                if partIndex == #parts then
                    for _, child in ipairs(collectChildren(obj)) do
                        found[#found + 1] = child
                        matchFrom(child, partIndex)
                    end
                    return
                end
                for _, child in ipairs(collectChildren(obj)) do
                    matchFrom(child, partIndex + 1)
                    matchFrom(child, partIndex)
                end
                return
            end

            if not matchesName(obj, parts[partIndex]) then
                return
            end
            if partIndex == #parts then
                found[#found + 1] = obj
                return
            end
            for _, child in ipairs(collectChildren(obj)) do
                matchFrom(child, partIndex + 1)
            end
        end

        local function findFirst(obj)
            for _, child in ipairs(collectChildren(obj)) do
                matchFrom(child, 1)
                findFirst(child)
            end
        end

        findFirst(gui.Reference())
        return found
    end

    local entries = {}
    for line in string.gmatch(TransData, "[^\r\n]+") do
        local fields = splitFields(line)
        if #fields >= 2 then
            entries[#entries + 1] = {
                path = fields[1],
                name = fields[2],
                description = fields[3],
                options = fields[4] and {unpack(fields, 4)} or nil
            }
        end
    end

    for _, entry in ipairs(entries) do
        entry.matches = findPathMatches(entry.path)
        if #entry.matches == 0 then
            NewPrint("汉化路径未匹配: ", entry.path)
        end
    end

    for _, entry in ipairs(entries) do
        for _, control in ipairs(entry.matches) do
            control:SetName(entry.name)
            if entry.description and entry.description ~= "" then
                control:SetDescription(entry.description)
            end
            if entry.options then
                control:SetOptions(unpack(entry.options))
            end
        end
    end


NewPrint("Loaded")
