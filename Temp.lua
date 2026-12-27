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

    //Visuals
    //Visuals//Team
    //Visuals//Team//Players
    //Visuals//Team//Players//Overlay
    //Visuals//Team//Players//Overlay//Box
    //Visuals//Team//Players//Overlay//Box//Style
    //Visuals//Team//Players//Overlay//Box//Precision
    //Visuals//Team//Players//Overlay//Box//Color
    //Visuals//Team//Players//Overlay//Name
    //Visuals//Team//Players//Overlay//Name//Color
    //Visuals//Team//Players//Overlay//Ammo
    //Visuals//Team//Players//Overlay//Ammo//Ammo Full Color
    //Visuals//Team//Players//Overlay//Ammo//Ammo Empty Color
    //Visuals//Team//Players//Overlay//Ammo//Glow
    //Visuals//Team//Players//Overlay//Shot Timer
    //Visuals//Team//Players//Overlay//Shot Timer//Shot Timer Full Color
    //Visuals//Team//Players//Overlay//Shot Timer//Shot Timer Empty Color
    //Visuals//Team//Players//Overlay//Shot Timer//Glow
    //Visuals//Team//Players//Overlay//Health
    //Visuals//Team//Players//Overlay//Health//Health Bar
    //Visuals//Team//Players//Overlay//Health//Health Bar//Health Max Color
    //Visuals//Team//Players//Overlay//Health//Health Bar//Health Low Color
    //Visuals//Team//Players//Overlay//Health//Health Number
    //Visuals//Team//Players//Overlay//Health//Glow
    //Visuals//Team//Players//Overlay//Skeleton
    //Visuals//Team//Players//Overlay//Skeleton//Color
    //Visuals//Team//Players//Overlay//Armor
    //Visuals//Team//Players//Overlay//Armor//Color
    //Visuals//Team//Players//Overlay//Money
    //Visuals//Team//Players//Overlay//Money//Color
    //Visuals//Team//Players//Overlay//Ping
    //Visuals//Team//Players//Overlay//Ping//Color
    //Visuals//Team//Players//Overlay//Flags
    //Visuals//Team//Players//Overlay//Flags//Defusing
    //Visuals//Team//Players//Overlay//Flags//Planting
    //Visuals//Team//Players//Overlay//Flags//Scoped
    //Visuals//Team//Players//Overlay//Flags//Reloading
    //Visuals//Team//Players//Overlay//Flags//Pin Pulled
    //Visuals//Team//Players//Overlay//Flags//Flashed
    //Visuals//Team//Players//Overlay//Flags//Has Defuser
    //Visuals//Team//Players//Overlay//Flags//Has C4
    //Visuals//Team//Players//Overlay//Flags//Sim Priority
    //Visuals//Team//Players//Overlay//Weapon
    //Visuals//Team//Players//Overlay//Weapon//Style
    //Visuals//Team//Players//Overlay//Weapon//Filter
    //Visuals//Team//Players//Overlay//Weapon//Filter//Active
    //Visuals//Team//Players//Overlay//Weapon//Filter//Inventory
    //Visuals//Team//Players//Overlay//Weapon//Filter//Nades
    //Visuals//Team//Players//Overlay//Weapon//Color
    //Visuals//Team//Players//Overlay//Weapon//Important Color
    //Visuals//Team//Players//Overlay//Barrel
    //Visuals//Team//Players//Overlay//Barrel//Start
    //Visuals//Team//Players//Overlay//Barrel//End
    //Visuals//Team//Players//Chams
    //Visuals//Team//Players//Chams//Model Visible
    //Visuals//Team//Players//Chams//Model Occluded
    //Visuals//Team//Players//Chams//Attachment Visible
    //Visuals//Team//Players//Chams//Attachment Occluded
    //Visuals//Team//Players//Chams//Ragdoll Visible
    //Visuals//Team//Players//Chams//Ragdoll Occluded
    //Visuals//Team//Players//Chams//Glow
    //Visuals//Enemy
    //Visuals//Enemy//Players
    //Visuals//Enemy//Players//Overlay
    //Visuals//Enemy//Players//Overlay//Box
    //Visuals//Enemy//Players//Overlay//Box//Style
    //Visuals//Enemy//Players//Overlay//Box//Precision
    //Visuals//Enemy//Players//Overlay//Box//Color
    //Visuals//Enemy//Players//Overlay//Name
    //Visuals//Enemy//Players//Overlay//Name//Color
    //Visuals//Enemy//Players//Overlay//Ammo
    //Visuals//Enemy//Players//Overlay//Ammo//Ammo Full Color
    //Visuals//Enemy//Players//Overlay//Ammo//Ammo Empty Color
    //Visuals//Enemy//Players//Overlay//Ammo//Glow
    //Visuals//Enemy//Players//Overlay//Shot Timer
    //Visuals//Enemy//Players//Overlay//Shot Timer//Shot Timer Full Color
    //Visuals//Enemy//Players//Overlay//Shot Timer//Shot Timer Empty Color
    //Visuals//Enemy//Players//Overlay//Shot Timer//Glow
    //Visuals//Enemy//Players//Overlay//Health
    //Visuals//Enemy//Players//Overlay//Health//Health Bar
    //Visuals//Enemy//Players//Overlay//Health//Health Bar//Health Max Color
    //Visuals//Enemy//Players//Overlay//Health//Health Bar//Health Low Color
    //Visuals//Enemy//Players//Overlay//Health//Health Number
    //Visuals//Enemy//Players//Overlay//Health//Glow
    //Visuals//Enemy//Players//Overlay//Skeleton
    //Visuals//Enemy//Players//Overlay//Skeleton//Color
    //Visuals//Enemy//Players//Overlay//Armor
    //Visuals//Enemy//Players//Overlay//Armor//Color
    //Visuals//Enemy//Players//Overlay//Money
    //Visuals//Enemy//Players//Overlay//Money//Color
    //Visuals//Enemy//Players//Overlay//Ping
    //Visuals//Enemy//Players//Overlay//Ping//Color
    //Visuals//Enemy//Players//Overlay//Flags
    //Visuals//Enemy//Players//Overlay//Flags//Defusing
    //Visuals//Enemy//Players//Overlay//Flags//Planting
    //Visuals//Enemy//Players//Overlay//Flags//Scoped
    //Visuals//Enemy//Players//Overlay//Flags//Reloading
    //Visuals//Enemy//Players//Overlay//Flags//Pin Pulled
    //Visuals//Enemy//Players//Overlay//Flags//Flashed
    //Visuals//Enemy//Players//Overlay//Flags//Has Defuser
    //Visuals//Enemy//Players//Overlay//Flags//Has C4
    //Visuals//Enemy//Players//Overlay//Flags//Sim Priority
    //Visuals//Enemy//Players//Overlay//Weapon
    //Visuals//Enemy//Players//Overlay//Weapon//Style
    //Visuals//Enemy//Players//Overlay//Weapon//Filter
    //Visuals//Enemy//Players//Overlay//Weapon//Filter//Active
    //Visuals//Enemy//Players//Overlay//Weapon//Filter//Inventory
    //Visuals//Enemy//Players//Overlay//Weapon//Filter//Nades
    //Visuals//Enemy//Players//Overlay//Weapon//Color
    //Visuals//Enemy//Players//Overlay//Weapon//Important Color
    //Visuals//Enemy//Players//Overlay//Barrel
    //Visuals//Enemy//Players//Overlay//Barrel//Start
    //Visuals//Enemy//Players//Overlay//Barrel//End
    //Visuals//Enemy//Players//Chams
    //Visuals//Enemy//Players//Chams//Model Visible
    //Visuals//Enemy//Players//Chams//Model Occluded
    //Visuals//Enemy//Players//Chams//Attachment Visible
    //Visuals//Enemy//Players//Chams//Attachment Occluded
    //Visuals//Enemy//Players//Chams//Ragdoll Visible
    //Visuals//Enemy//Players//Chams//Ragdoll Occluded
    //Visuals//Enemy//Players//Chams//Backtrack Visible
    //Visuals//Enemy//Players//Chams//Backtrack Occluded
    //Visuals//Enemy//Players//Chams//Shot Visible
    //Visuals//Enemy//Players//Chams//Shot Occluded
    //Visuals//Enemy//Players//Chams//Glow
    //Visuals//Local
    //Visuals//Local//Players
    //Visuals//Local//Players//Overlay
    //Visuals//Local//Players//Overlay//Box
    //Visuals//Local//Players//Overlay//Box//Style
    //Visuals//Local//Players//Overlay//Box//Precision
    //Visuals//Local//Players//Overlay//Box//Color
    //Visuals//Local//Players//Overlay//Name
    //Visuals//Local//Players//Overlay//Name//Color
    //Visuals//Local//Players//Overlay//Ammo
    //Visuals//Local//Players//Overlay//Ammo//Ammo Full Color
    //Visuals//Local//Players//Overlay//Ammo//Ammo Empty Color
    //Visuals//Local//Players//Overlay//Ammo//Glow
    //Visuals//Local//Players//Overlay//Shot Timer
    //Visuals//Local//Players//Overlay//Shot Timer//Shot Timer Full Color
    //Visuals//Local//Players//Overlay//Shot Timer//Shot Timer Empty Color
    //Visuals//Local//Players//Overlay//Shot Timer//Glow
    //Visuals//Local//Players//Overlay//Health
    //Visuals//Local//Players//Overlay//Health//Health Bar
    //Visuals//Local//Players//Overlay//Health//Health Bar//Health Max Color
    //Visuals//Local//Players//Overlay//Health//Health Bar//Health Low Color
    //Visuals//Local//Players//Overlay//Health//Health Number
    //Visuals//Local//Players//Overlay//Health//Glow
    //Visuals//Local//Players//Overlay//Skeleton
    //Visuals//Local//Players//Overlay//Skeleton//Color
    //Visuals//Local//Players//Overlay//Armor
    //Visuals//Local//Players//Overlay//Armor//Color
    //Visuals//Local//Players//Overlay//Money
    //Visuals//Local//Players//Overlay//Money//Color
    //Visuals//Local//Players//Overlay//Ping
    //Visuals//Local//Players//Overlay//Ping//Color
    //Visuals//Local//Players//Overlay//Flags
    //Visuals//Local//Players//Overlay//Flags//Defusing
    //Visuals//Local//Players//Overlay//Flags//Planting
    //Visuals//Local//Players//Overlay//Flags//Scoped
    //Visuals//Local//Players//Overlay//Flags//Reloading
    //Visuals//Local//Players//Overlay//Flags//Pin Pulled
    //Visuals//Local//Players//Overlay//Flags//Flashed
    //Visuals//Local//Players//Overlay//Flags//Has Defuser
    //Visuals//Local//Players//Overlay//Flags//Has C4
    //Visuals//Local//Players//Overlay//Flags//Sim Priority
    //Visuals//Local//Players//Overlay//Weapon
    //Visuals//Local//Players//Overlay//Weapon//Style
    //Visuals//Local//Players//Overlay//Weapon//Filter
    //Visuals//Local//Players//Overlay//Weapon//Filter//Active
    //Visuals//Local//Players//Overlay//Weapon//Filter//Inventory
    //Visuals//Local//Players//Overlay//Weapon//Filter//Nades
    //Visuals//Local//Players//Overlay//Weapon//Color
    //Visuals//Local//Players//Overlay//Weapon//Important Color
    //Visuals//Local//Players//Overlay//Barrel
    //Visuals//Local//Players//Overlay//Barrel//Start
    //Visuals//Local//Players//Overlay//Barrel//End
    //Visuals//Local//Players//Chams
    //Visuals//Local//Players//Chams//Model Visible
    //Visuals//Local//Players//Chams//Model Occluded
    //Visuals//Local//Players//Chams//Attachment Visible
    //Visuals//Local//Players//Chams//Attachment Occluded
    //Visuals//Local//Players//Chams//Weapon Visible
    //Visuals//Local//Players//Chams//Weapon Occluded
    //Visuals//Local//Players//Chams//Arms Visible
    //Visuals//Local//Players//Chams//Arms Occluded
    //Visuals//Weapon
    //Visuals//Weapon//Weapons
    //Visuals//Weapon//Weapons//Overlay
    //Visuals//Weapon//Weapons//Overlay//Box
    //Visuals//Weapon//Weapons//Overlay//Box//Style
    //Visuals//Weapon//Weapons//Overlay//Box//Precision
    //Visuals//Weapon//Weapons//Overlay//Box//Color
    //Visuals//Weapon//Weapons//Overlay//Name
    //Visuals//Weapon//Weapons//Overlay//Name//Style
    //Visuals//Weapon//Weapons//Overlay//Name//Color
    //Visuals//Weapon//Weapons//Overlay//Nades
    //Visuals//Weapon//Weapons//Overlay//Nades//Name
    //Visuals//Weapon//Weapons//Overlay//Nades//Icon
    //Visuals//Weapon//Weapons//Overlay//Nades//Detonate Timer
    //Visuals//Weapon//Weapons//Overlay//Ammo
    //Visuals//Weapon//Weapons//Overlay//Ammo//Ammo Full Color
    //Visuals//Weapon//Weapons//Overlay//Ammo//Ammo Empty Color
    //Visuals//Weapon//Weapons//Overlay//Ammo//Glow
    //Visuals//Weapon//Weapons//Overlay//C4 Timer
    //Visuals//Weapon//Weapons//Overlay//Defuser
    //Visuals//Weapon//Weapons//Chams
    //Visuals//Weapon//Weapons//Chams//ESP
    //Visuals//Weapon//Weapons//Chams//ESP//Box
    //Visuals//Weapon//Weapons//Chams//ESP//Ammo
    //Visuals//Weapon//Weapons//Chams//ESP//Name
    //Visuals//Weapon//Weapons//Chams//ESP//Nades
    //Visuals//Weapon//Weapons//Chams//ESP//C4 Timer
    //Visuals//Weapon//Weapons//Chams//ESP//Defuser
    //Visuals//Weapon//Weapons//Chams//Chams Visible
    //Visuals//Weapon//Weapons//Chams//Chams Occluded
    //Visuals//Weapon//Weapons//Chams//Glow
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
