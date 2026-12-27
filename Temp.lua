Space = " "
Enter = "\n"
Tab = "\t"

WeaponList = {
    ["Shared"] = "共享",
    ["Zeus"] = "电击枪",
    ["Pistol"] = "手枪",
    ["Heavy Pistol"] = "左轮与沙鹰",
    ["Submachine Gun"] = "冲锋枪",
    ["Rifle"] = "步枪",
    ["Shotgun"] = "霰弹枪",
    ["Scout"] = "鸟狙",
    ["Auto Sniper"] = "连狙",
    ["Sniper"] = "大狙",
    ["Light Machine Gun"] = "机枪"
}

local WeaponNameSet = {}
for name in pairs(WeaponList) do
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
        if name == nil or name == "" then
            name = "-"
        elseif WeaponNameSet[name] then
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

file.Write("Dump.txt", DumpGUI())

function NewPrint(...)
    gui.SetValue("misc.log.console", true)
    print(..., Enter)
end

TransData = [=[

    //Configurations||参数
    //Configurations//Local||本地
    //Configurations//Local/-/Create||创建

    //Legitbot||自瞄
    //Legitbot//Weapon||武器
    //Legitbot/-/-/#
    //Legitbot/-/-/Aiming||常规
    //Legitbot/-/-/Aiming/Enabled||总开关
    //Legitbot/-/-/Aiming/Aim Key||热键
    //Legitbot/-/-/Aiming/Always On||常开
    //Legitbot/-/-/Aiming/#
    //Legitbot/-/-/Aiming/#/Smoothing||平滑
    //Legitbot/-/-/Aiming/#/Smoothing/*/Curve||曲线
    //Legitbot/-/-/Aiming/#/Smoothing Method||平滑方法||选择平滑工作的模式||动态||静态
    //Legitbot/-/-/Aiming/#/Humanize||人性化
    //Legitbot/-/-/Target||瞄准
    //Legitbot/-/-/Target/#
    //Legitbot/-/-/Target/#/Fov||范围
    //Legitbot/-/-/Target/#/Fov/*/Minimum Fov||最小范围
    //Legitbot/-/-/Target/#/First Shot Delay||首发延迟
    //Legitbot/-/-/Target/#/Target Switch Delay||目标切换延迟
    //Legitbot/-/-/Target/#/Non-Sticky Target||超范围中断自瞄
    //Legitbot/-/-/Accuracy||准确性
    //Legitbot/-/-/Accuracy/#
    //Legitbot/-/-/Accuracy/#/Recoil Control||压枪||||禁用||自瞄时||开火时
    //Legitbot/-/-/Accuracy/#/Horizontal Recoil||水平压枪
    //Legitbot/-/-/Accuracy/#/Vertical Recoil||垂直压枪
    //Legitbot/-/-/Accuracy/#/Auto Stop||自动急停
    //Legitbot/-/-/Hitbox||部位
    //Legitbot/-/-/Hitbox/#
    //Legitbot/-/-/Hitbox/#/Minimum Damage||最低伤害
    //Legitbot/-/-/Hitbox/#/Nearest To Crosshair||准星距离优先
    //Legitbot/-/-/Hitbox/#/Hitbox Advance Multiplier||部位切换速度
    //Legitbot/-/-/Hitbox/#/Visibility||可见性
    //Legitbot/-/-/Hitbox/#/Visibility/Auto Wall||穿墙
    //Legitbot/-/-/Hitbox/#/Visibility/Through Smoke||穿烟
    //Legitbot/-/-/Hitbox/#/Reaction Time||反应时间
    //Legitbot/-/-/Extra||增强
    //Legitbot/-/-/Extra/#
    //Legitbot/-/-/Extra/#/Backtrack||回溯
    //Legitbot/-/-/Extra/Auto Pistol Interval||手枪连发间隔

    //Triggerbot||扳机
    //Triggerbot//Weapon||武器
    //Triggerbot/-/#
    //Triggerbot/*/Main||常规
    //Triggerbot/*/Main/Enabled||总开关
    //Triggerbot/*/Main/Trigger Key||热键
    //Triggerbot/*/Main/Auto Fire||自动开火
    //Triggerbot/*/Main/Knife Triggerbot||自动刀
    //Triggerbot/-/-/Accuracy||准确性
    //Triggerbot/-/-/Accuracy/#
    //Triggerbot/-/-/Accuracy/#/Hit Chance||命中率
    //Triggerbot/-/-/Accuracy/#/Reaction Time||反应时间
    //Triggerbot/-/-/Accuracy/#/Trigger Delay||延迟
    //Triggerbot/-/-/Accuracy/#/Trigger Burst||连发时间
    //Triggerbot/-/-/Accuracy/#/Anti Spread||扩散处理||选择处理扩散的方式||无||预测||移除
    //Triggerbot/-/-/Accuracy/#/Accuracy||额外
    //Triggerbot/-/-/Accuracy/#/Accuracy//Anti-Recoil||考虑后坐
    //Triggerbot/-/-/Extra||增强
    //Triggerbot/-/-/Extra/#
    //Triggerbot/-/-/Extra/#/Backtrack||回溯
    //Triggerbot/-/-/Hitbox||部位
    //Triggerbot/-/-/Hitbox/#
    //Triggerbot/-/-/Hitbox/#/Minimum Damage||最低伤害
    //Triggerbot/-/-/Hitbox/#/Visibility||可见性
    //Triggerbot/-/-/Hitbox/#/Visibility//Auto Wall||穿墙
    //Triggerbot/-/-/Hitbox/#/Visibility//Through Smoke||穿烟

    //Ragebot||暴力
    //Ragebot//Weapon||武器
    //Ragebot/-/-/Aiming||常规
    //Ragebot/-/-/Aiming//Enabled||总开关
    //Ragebot/-/-/Aiming//Fov||范围
    //Ragebot/-/-/Aiming//Silent Aim||静默自瞄
    //Ragebot/-/-/Aiming//Refine Shot||射击优化
    //Ragebot/-/-/Aiming//Target Selection||目标选择||选择多目标时的目标优先级||最低血量||距离最近||离准星最近
    //Ragebot/-/-/Aiming//Backtrack||回溯挡位||击中敌人曾经的位置也造成伤害||禁用||低||中||高||最大
    //Ragebot/-/-/Aiming//Extrapolation||预测
    //Ragebot/-/-/Aiming//Extrapolation/-/Amount||准确度||越高越准, 但预测范围越小
    //Ragebot/-/-/Aiming//Anti-Spread||扩散处理||选择处理扩散的方式||无||移除||预测
    //Ragebot/-/-/Aiming//Anti-Recoil||移除后坐
    //Ragebot/-/-/Aiming//Double-Tap||双发速射
    //Ragebot/-/-/Aiming//Delay Shot||延迟射击
    //Ragebot/-/-/Aiming//Delay Shot/-/More Damage||更多伤害
    //Ragebot/-/-/Aiming//Delay Shot/-/More Accuracy||更高准度
    //Ragebot/-/-/Aiming//Delay Shot/-/Ticks||延迟刻数
    //Ragebot/-/-/Anti-Aim||反瞄准
    //Ragebot/-/-/Anti-Aim//Enabled||总开关
    //Ragebot/-/-/Anti-Aim//Pitch||俯仰角度模式||选择反瞄准的俯仰角度模式||禁用||低头||抬头||抖动||自定义
    //Ragebot/-/-/Anti-Aim//Custom Pitch||自定义俯仰角度
    //Ragebot/-/-/Anti-Aim//Pitch Jitter Range||俯仰角度抖动范围
    //Ragebot/-/-/Anti-Aim//Yaw||偏航角度基准模式||偏航角度以此为基准||禁用||基于目标||基于视角||旋转
    //Ragebot/-/-/Anti-Aim//Yaw/-/Auto Adjust||自动调整
    //Ragebot/-/-/Anti-Aim//Yaw/-/Offset||偏移角度
    //Ragebot/-/-/Anti-Aim//Yaw/-/Jitter||抖动模式||选择偏航角度抖动的模式||禁用||中心||偏移||钟摆
    //Ragebot/-/-/Anti-Aim//Yaw/-/Range||抖动范围
    //Ragebot/-/-/Anti-Aim//Yaw/-/Spin||旋转
    //Ragebot/-/-/Anti-Aim//Yaw/-/Speed||转速
    //Ragebot/-/-/Anti-Aim//Yaw/-/Anti Backstab||防背刺
    //Ragebot/-/-/Anti-Aim//Mouse Override||鼠标控制||鼠标控制反瞄准偏航角度
    //Ragebot/-/-/Anti-Aim//Mouse Override/-/Sensitivity||灵敏度||鼠标控制的灵敏度
    //Ragebot/-/-/Anti-Aim//Mouse Override/-/Yaw Base||偏航角度基准模式||当鼠标控制偏航角度时, 偏航角度以此为基准||静态||基于目标||基于视角
    //Ragebot/-/-/Anti-Aim//Mouse Override/-/Allow Jitter||允许偏航角度抖动
    //Ragebot/-/-/Anti-Aim//Mouse Override/-/Key||热键
    //Ragebot/-/-/Anti-Aim//Mouse Override//Active Color||激活颜色
    //Ragebot/-/-/Anti-Aim//Mouse Override//Deadzone Color||死区颜色
    //Ragebot/-/-/Anti-Aim//Suppress Breathing||抑制呼吸动画
    //Ragebot/-/-/Anti-Aim//Silent Actions||静默动作
    //Ragebot/-/-/Target||目标
    //Ragebot/-/-/Target/#
    //Ragebot/-/-/Target/#/Hitboxes||部位
    //Ragebot/-/-/Target/#/Hitboxes//Head||头
    //Ragebot/-/-/Target/#/Hitboxes//Chest||胸
    //Ragebot/-/-/Target/#/Hitboxes//Stomach||腹
    //Ragebot/-/-/Target/#/Hitboxes//Arms||手臂
    //Ragebot/-/-/Target/#/Hitboxes//Legs||腿
    //Ragebot/-/-/Target/#/Hitboxes//Feet||脚
    //Ragebot/-/-/Target/#/Multipoint||多点扫描部位
    //Ragebot/-/-/Target/#/Multipoint//Head||头
    //Ragebot/-/-/Target/#/Multipoint//Chest||胸
    //Ragebot/-/-/Target/#/Multipoint//Stomach||腹
    //Ragebot/-/-/Target/#/Multipoint//Arms||手臂
    //Ragebot/-/-/Target/#/Multipoint//Legs||腿
    //Ragebot/-/-/Target/#/Multipoint//Feet||脚
    //Ragebot/-/-/Target/#/Minimum Damage||最低伤害
    //Ragebot/-/-/Target/#/Auto Wall||穿墙
    //Ragebot/-/-/Accuracy||准确性
    //Ragebot/-/-/Accuracy/#
    //Ragebot/-/-/Accuracy/#/Hit Chance||命中率
    //Ragebot/-/-/Accuracy/#/Force Shot||强制射击
    //Ragebot/-/-/Accuracy/#/Force Shot/-/Threshold||阈值
    //Ragebot/-/-/Accuracy/#/Auto Stop||自动急停
    //Ragebot/-/-/Accuracy/#/Auto Stop/-/In Air||空中
    //Ragebot/-/-/Accuracy/#/Auto Stop/-/On Landing||地面
    //Ragebot/-/-/Accuracy/#/Auto Stop/-/Between Shots||射击间
    //Ragebot/-/-/Accuracy/#/Auto Stop/-/Slow Walk||慢走
    //Ragebot/-/-/Accuracy/#/Auto Stop/-/Early||提前
    //Ragebot/-/-/Accuracy/#/Auto Scope||自动开镜
    //Ragebot/-/-/Accuracy/#/Auto Scope/-/Unscope||取消开镜
    //Ragebot/-/-/Accuracy/#/Auto Fire||杂项
    //Ragebot/-/-/Accuracy/#/Auto Fire//Auto Pistol||长按连发
    //Ragebot/-/-/Accuracy/#/Auto Fire//Auto Revolver||左轮预热
    //Ragebot/-/-/Assist||辅助
    //Ragebot/-/-/Assist//Auto Peek||自动Peek
    //Ragebot/-/-/Assist//Auto Peek/-/Retreat||回撤条件
    //Ragebot/-/-/Assist//Auto Peek/-/Retreat//On Shot||射击后
    //Ragebot/-/-/Assist//Auto Peek/-/Retreat//On Key Release||松开热键
    //Ragebot/-/-/Assist//Auto Peek/-/Retreat//On Grenade Throw||投掷手雷后
    //Ragebot/-/-/Assist//Auto Peek/-/Jump||跳跃
    //Ragebot/-/-/Assist//Auto Peek/-/Distance||距离
    //Ragebot/-/-/Assist//Auto Peek/-/Allow Movement||允许中断
    //Ragebot/-/-/Assist//Auto Peek/-/Key||热键
    //Ragebot/-/-/Assist//Auto Peek/-/Show indicator||显示指示器
    //Ragebot/-/-/Assist//Auto Peek/-/Type||热键模式||选择热键的工作模式||按住生效||开关切换
    //Ragebot/-/-/Assist//Auto Peek/-/Maintain Origin||持续Peek
    //Ragebot/-/-/Assist//Auto Peek//Active Color||激活颜色
    //Ragebot/-/-/Assist//Auto Peek//Inactive Color||未激活颜色
    //Ragebot/-/-/Assist//Duck Peek Assist||蹲起Peek辅助
    //Ragebot/-/-/Assist//Knifebot||自动刀||自动刀模式, 不受总开关影响||关闭||重击||仅背刺||快速

]=]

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
        return WeaponNameSet[name] == true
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
local translateWeaponNames = false

for line in string.gmatch(TransData, "[^\r\n]+") do
    if not string.match(line, "^%s*$") then
        local content = string.match(line, "^%s*//(.*)$")
        if content == nil then
            NewPrint("TransData格式错误: ", line)
        else
            local separator = string.find(content, "||", 1, true)
            local path = separator and string.sub(content, 1, separator - 1) or content
            if string.find(path, "#", 1, true) then
                translateWeaponNames = true
            end

            if separator then
                local fields = splitFields(content)
                if fields[2] and fields[2] ~= "" then
                    entries[#entries + 1] = {
                        path = fields[1],
                        name = fields[2],
                        description = fields[3],
                        options = fields[4] and {unpack(fields, 4)} or nil
                    }
                end
            end
        end
    end
end

for _, entry in ipairs(entries) do
    entry.matches = findPathMatches(entry.path)
    if #entry.matches == 0 then
        NewPrint("汉化路径未匹配: ", entry.path)
    end
end

local originalWeaponNames = {}
if translateWeaponNames then
    local function translateWeapons(parent)
        for _, child in ipairs(collectChildren(parent)) do
            local originalName = child:GetName()
            local translatedName = WeaponList[originalName]
            if translatedName then
                originalWeaponNames[child] = originalName
                child:SetName(translatedName)
            end
            translateWeapons(child)
        end
    end

    translateWeapons(gui.Reference())
end

for _, entry in ipairs(entries) do
    for _, control in ipairs(entry.matches) do
        local name = entry.name
        if name == "#" then
            name = WeaponList[originalWeaponNames[control] or control:GetName()] or name
        end
        if name ~= "" then
            control:SetName(name)
        end
        if entry.description and entry.description ~= "" then
            control:SetDescription(entry.description)
        end
        if entry.options then
            control:SetOptions(unpack(entry.options))
        end
    end
end

NewPrint("Loaded")
