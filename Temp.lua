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
    //Ragebot/-/-/Assist//Auto Peek/-/Jump||跳跃时机||||禁用||总是||静止时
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

    //Visuals||视觉
    //Visuals//Team||队友
    //Visuals//Team//Players||玩家
    //Visuals//Team//Players//Overlay||叠加显示
    //Visuals//Team//Players//Overlay//Box||方框
    //Visuals//Team//Players//Overlay//Box//Style||样式
    //Visuals//Team//Players//Overlay//Box//Precision||精度
    //Visuals//Team//Players//Overlay//Box//Color||颜色
    //Visuals//Team//Players//Overlay//Name||名称
    //Visuals//Team//Players//Overlay//Name//Color||颜色
    //Visuals//Team//Players//Overlay//Ammo||弹药
    //Visuals//Team//Players//Overlay//Ammo//Ammo Full Color||满弹匣颜色
    //Visuals//Team//Players//Overlay//Ammo//Ammo Empty Color||空弹匣颜色
    //Visuals//Team//Players//Overlay//Ammo//Glow||发光
    //Visuals//Team//Players//Overlay//Shot Timer||射击计时条
    //Visuals//Team//Players//Overlay//Shot Timer//Shot Timer Full Color||计时条满时颜色
    //Visuals//Team//Players//Overlay//Shot Timer//Shot Timer Empty Color||计时条空时颜色
    //Visuals//Team//Players//Overlay//Shot Timer//Glow||发光
    //Visuals//Team//Players//Overlay//Health||生命值
    //Visuals//Team//Players//Overlay//Health//Health Bar||血条
    //Visuals//Team//Players//Overlay//Health//Health Bar//Health Max Color||满血颜色
    //Visuals//Team//Players//Overlay//Health//Health Bar//Health Low Color||低血量颜色
    //Visuals//Team//Players//Overlay//Health//Health Number||血量数值
    //Visuals//Team//Players//Overlay//Health//Glow||发光
    //Visuals//Team//Players//Overlay//Skeleton||骨骼
    //Visuals//Team//Players//Overlay//Skeleton//Color||颜色
    //Visuals//Team//Players//Overlay//Armor||护甲
    //Visuals//Team//Players//Overlay//Armor//Color||颜色
    //Visuals//Team//Players//Overlay//Money||金钱
    //Visuals//Team//Players//Overlay//Money//Color||颜色
    //Visuals//Team//Players//Overlay//Ping||网络延迟
    //Visuals//Team//Players//Overlay//Ping//Color||颜色
    //Visuals//Team//Players//Overlay//Flags||状态标记
    //Visuals//Team//Players//Overlay//Flags//Defusing||正在拆弹
    //Visuals//Team//Players//Overlay//Flags//Planting||正在安放炸弹
    //Visuals//Team//Players//Overlay//Flags//Scoped||已开镜
    //Visuals//Team//Players//Overlay//Flags//Reloading||正在换弹
    //Visuals//Team//Players//Overlay//Flags//Pin Pulled||已拔出保险销
    //Visuals//Team//Players//Overlay//Flags//Flashed||致盲中
    //Visuals//Team//Players//Overlay//Flags//Has Defuser||携带拆弹器
    //Visuals//Team//Players//Overlay//Flags//Has C4||携带 C4
    //Visuals//Team//Players//Overlay//Flags//Sim Priority||模拟优先级
    //Visuals//Team//Players//Overlay//Weapon||武器
    //Visuals//Team//Players//Overlay//Weapon//Style||样式
    //Visuals//Team//Players//Overlay//Weapon//Filter||筛选
    //Visuals//Team//Players//Overlay//Weapon//Filter//Active||当前武器
    //Visuals//Team//Players//Overlay//Weapon//Filter//Inventory||携带的武器
    //Visuals//Team//Players//Overlay//Weapon//Filter//Nades||投掷物
    //Visuals//Team//Players//Overlay//Weapon//Color||颜色
    //Visuals//Team//Players//Overlay//Weapon//Important Color||重要武器颜色
    //Visuals//Team//Players//Overlay//Barrel||枪口指向线
    //Visuals//Team//Players//Overlay//Barrel//Start||起点
    //Visuals//Team//Players//Overlay//Barrel//End||终点
    //Visuals//Team//Players//Chams||模型着色
    //Visuals//Team//Players//Chams//Model Visible||模型（可见）
    //Visuals//Team//Players//Chams//Model Occluded||模型（被遮挡）
    //Visuals//Team//Players//Chams//Attachment Visible||附件（可见）
    //Visuals//Team//Players//Chams//Attachment Occluded||附件（被遮挡）
    //Visuals//Team//Players//Chams//Ragdoll Visible||尸体模型（可见）
    //Visuals//Team//Players//Chams//Ragdoll Occluded||尸体模型（被遮挡）
    //Visuals//Team//Players//Chams//Glow||发光
    //Visuals//Enemy||敌人
    //Visuals//Enemy//Players||玩家
    //Visuals//Enemy//Players//Overlay||叠加显示
    //Visuals//Enemy//Players//Overlay//Box||方框
    //Visuals//Enemy//Players//Overlay//Box//Style||样式
    //Visuals//Enemy//Players//Overlay//Box//Precision||精度
    //Visuals//Enemy//Players//Overlay//Box//Color||颜色
    //Visuals//Enemy//Players//Overlay//Name||名称
    //Visuals//Enemy//Players//Overlay//Name//Color||颜色
    //Visuals//Enemy//Players//Overlay//Ammo||弹药
    //Visuals//Enemy//Players//Overlay//Ammo//Ammo Full Color||满弹匣颜色
    //Visuals//Enemy//Players//Overlay//Ammo//Ammo Empty Color||空弹匣颜色
    //Visuals//Enemy//Players//Overlay//Ammo//Glow||发光
    //Visuals//Enemy//Players//Overlay//Shot Timer||射击计时条
    //Visuals//Enemy//Players//Overlay//Shot Timer//Shot Timer Full Color||计时条满时颜色
    //Visuals//Enemy//Players//Overlay//Shot Timer//Shot Timer Empty Color||计时条空时颜色
    //Visuals//Enemy//Players//Overlay//Shot Timer//Glow||发光
    //Visuals//Enemy//Players//Overlay//Health||生命值
    //Visuals//Enemy//Players//Overlay//Health//Health Bar||血条
    //Visuals//Enemy//Players//Overlay//Health//Health Bar//Health Max Color||满血颜色
    //Visuals//Enemy//Players//Overlay//Health//Health Bar//Health Low Color||低血量颜色
    //Visuals//Enemy//Players//Overlay//Health//Health Number||血量数值
    //Visuals//Enemy//Players//Overlay//Health//Glow||发光
    //Visuals//Enemy//Players//Overlay//Skeleton||骨骼
    //Visuals//Enemy//Players//Overlay//Skeleton//Color||颜色
    //Visuals//Enemy//Players//Overlay//Armor||护甲
    //Visuals//Enemy//Players//Overlay//Armor//Color||颜色
    //Visuals//Enemy//Players//Overlay//Money||金钱
    //Visuals//Enemy//Players//Overlay//Money//Color||颜色
    //Visuals//Enemy//Players//Overlay//Ping||网络延迟
    //Visuals//Enemy//Players//Overlay//Ping//Color||颜色
    //Visuals//Enemy//Players//Overlay//Flags||状态标记
    //Visuals//Enemy//Players//Overlay//Flags//Defusing||正在拆弹
    //Visuals//Enemy//Players//Overlay//Flags//Planting||正在安放炸弹
    //Visuals//Enemy//Players//Overlay//Flags//Scoped||已开镜
    //Visuals//Enemy//Players//Overlay//Flags//Reloading||正在换弹
    //Visuals//Enemy//Players//Overlay//Flags//Pin Pulled||已拔出保险销
    //Visuals//Enemy//Players//Overlay//Flags//Flashed||致盲中
    //Visuals//Enemy//Players//Overlay//Flags//Has Defuser||携带拆弹器
    //Visuals//Enemy//Players//Overlay//Flags//Has C4||携带 C4
    //Visuals//Enemy//Players//Overlay//Flags//Sim Priority||模拟优先级
    //Visuals//Enemy//Players//Overlay//Weapon||武器
    //Visuals//Enemy//Players//Overlay//Weapon//Style||样式
    //Visuals//Enemy//Players//Overlay//Weapon//Filter||筛选
    //Visuals//Enemy//Players//Overlay//Weapon//Filter//Active||当前武器
    //Visuals//Enemy//Players//Overlay//Weapon//Filter//Inventory||携带的武器
    //Visuals//Enemy//Players//Overlay//Weapon//Filter//Nades||投掷物
    //Visuals//Enemy//Players//Overlay//Weapon//Color||颜色
    //Visuals//Enemy//Players//Overlay//Weapon//Important Color||重要武器颜色
    //Visuals//Enemy//Players//Overlay//Barrel||枪口指向线
    //Visuals//Enemy//Players//Overlay//Barrel//Start||起点
    //Visuals//Enemy//Players//Overlay//Barrel//End||终点
    //Visuals//Enemy//Players//Chams||模型着色
    //Visuals//Enemy//Players//Chams//Model Visible||模型（可见）
    //Visuals//Enemy//Players//Chams//Model Occluded||模型（被遮挡）
    //Visuals//Enemy//Players//Chams//Attachment Visible||附件（可见）
    //Visuals//Enemy//Players//Chams//Attachment Occluded||附件（被遮挡）
    //Visuals//Enemy//Players//Chams//Ragdoll Visible||尸体模型（可见）
    //Visuals//Enemy//Players//Chams//Ragdoll Occluded||尸体模型（被遮挡）
    //Visuals//Enemy//Players//Chams//Backtrack Visible||回溯模型（可见）
    //Visuals//Enemy//Players//Chams//Backtrack Occluded||回溯模型（被遮挡）
    //Visuals//Enemy//Players//Chams//Shot Visible||开火瞬间模型（可见）
    //Visuals//Enemy//Players//Chams//Shot Occluded||开火瞬间模型（被遮挡）
    //Visuals//Enemy//Players//Chams//Glow||发光
    //Visuals//Local||自身
    //Visuals//Local//Players||玩家
    //Visuals//Local//Players//Overlay||叠加显示
    //Visuals//Local//Players//Overlay//Box||方框
    //Visuals//Local//Players//Overlay//Box//Style||样式
    //Visuals//Local//Players//Overlay//Box//Precision||精度
    //Visuals//Local//Players//Overlay//Box//Color||颜色
    //Visuals//Local//Players//Overlay//Name||名称
    //Visuals//Local//Players//Overlay//Name//Color||颜色
    //Visuals//Local//Players//Overlay//Ammo||弹药
    //Visuals//Local//Players//Overlay//Ammo//Ammo Full Color||满弹匣颜色
    //Visuals//Local//Players//Overlay//Ammo//Ammo Empty Color||空弹匣颜色
    //Visuals//Local//Players//Overlay//Ammo//Glow||发光
    //Visuals//Local//Players//Overlay//Shot Timer||射击计时条
    //Visuals//Local//Players//Overlay//Shot Timer//Shot Timer Full Color||计时条满时颜色
    //Visuals//Local//Players//Overlay//Shot Timer//Shot Timer Empty Color||计时条空时颜色
    //Visuals//Local//Players//Overlay//Shot Timer//Glow||发光
    //Visuals//Local//Players//Overlay//Health||生命值
    //Visuals//Local//Players//Overlay//Health//Health Bar||血条
    //Visuals//Local//Players//Overlay//Health//Health Bar//Health Max Color||满血颜色
    //Visuals//Local//Players//Overlay//Health//Health Bar//Health Low Color||低血量颜色
    //Visuals//Local//Players//Overlay//Health//Health Number||血量数值
    //Visuals//Local//Players//Overlay//Health//Glow||发光
    //Visuals//Local//Players//Overlay//Skeleton||骨骼
    //Visuals//Local//Players//Overlay//Skeleton//Color||颜色
    //Visuals//Local//Players//Overlay//Armor||护甲
    //Visuals//Local//Players//Overlay//Armor//Color||颜色
    //Visuals//Local//Players//Overlay//Money||金钱
    //Visuals//Local//Players//Overlay//Money//Color||颜色
    //Visuals//Local//Players//Overlay//Ping||网络延迟
    //Visuals//Local//Players//Overlay//Ping//Color||颜色
    //Visuals//Local//Players//Overlay//Flags||状态标记
    //Visuals//Local//Players//Overlay//Flags//Defusing||正在拆弹
    //Visuals//Local//Players//Overlay//Flags//Planting||正在安放炸弹
    //Visuals//Local//Players//Overlay//Flags//Scoped||已开镜
    //Visuals//Local//Players//Overlay//Flags//Reloading||正在换弹
    //Visuals//Local//Players//Overlay//Flags//Pin Pulled||已拔出保险销
    //Visuals//Local//Players//Overlay//Flags//Flashed||致盲中
    //Visuals//Local//Players//Overlay//Flags//Has Defuser||携带拆弹器
    //Visuals//Local//Players//Overlay//Flags//Has C4||携带 C4
    //Visuals//Local//Players//Overlay//Flags//Sim Priority||模拟优先级
    //Visuals//Local//Players//Overlay//Weapon||武器
    //Visuals//Local//Players//Overlay//Weapon//Style||样式
    //Visuals//Local//Players//Overlay//Weapon//Filter||筛选
    //Visuals//Local//Players//Overlay//Weapon//Filter//Active||当前武器
    //Visuals//Local//Players//Overlay//Weapon//Filter//Inventory||携带的武器
    //Visuals//Local//Players//Overlay//Weapon//Filter//Nades||投掷物
    //Visuals//Local//Players//Overlay//Weapon//Color||颜色
    //Visuals//Local//Players//Overlay//Weapon//Important Color||重要武器颜色
    //Visuals//Local//Players//Overlay//Barrel||枪口指向线
    //Visuals//Local//Players//Overlay//Barrel//Start||起点
    //Visuals//Local//Players//Overlay//Barrel//End||终点
    //Visuals//Local//Players//Chams||模型着色
    //Visuals//Local//Players//Chams//Model Visible||模型（可见）
    //Visuals//Local//Players//Chams//Model Occluded||模型（被遮挡）
    //Visuals//Local//Players//Chams//Attachment Visible||附件（可见）
    //Visuals//Local//Players//Chams//Attachment Occluded||附件（被遮挡）
    //Visuals//Local//Players//Chams//Weapon Visible||武器（可见）
    //Visuals//Local//Players//Chams//Weapon Occluded||武器（被遮挡）
    //Visuals//Local//Players//Chams//Arms Visible||手臂（可见）
    //Visuals//Local//Players//Chams//Arms Occluded||手臂（被遮挡）
    //Visuals//Weapon||武器
    //Visuals//Weapon//Weapons||武器
    //Visuals//Weapon//Weapons//Overlay||叠加显示
    //Visuals//Weapon//Weapons//Overlay//Box||方框
    //Visuals//Weapon//Weapons//Overlay//Box//Style||样式
    //Visuals//Weapon//Weapons//Overlay//Box//Precision||精度
    //Visuals//Weapon//Weapons//Overlay//Box//Color||颜色
    //Visuals//Weapon//Weapons//Overlay//Name||名称
    //Visuals//Weapon//Weapons//Overlay//Name//Style||样式
    //Visuals//Weapon//Weapons//Overlay//Name//Color||颜色
    //Visuals//Weapon//Weapons//Overlay//Nades||投掷物
    //Visuals//Weapon//Weapons//Overlay//Nades//Name||名称
    //Visuals//Weapon//Weapons//Overlay//Nades//Icon||图标
    //Visuals//Weapon//Weapons//Overlay//Nades//Detonate Timer||引爆倒计时
    //Visuals//Weapon//Weapons//Overlay//Ammo||弹药
    //Visuals//Weapon//Weapons//Overlay//Ammo//Ammo Full Color||满弹匣颜色
    //Visuals//Weapon//Weapons//Overlay//Ammo//Ammo Empty Color||空弹匣颜色
    //Visuals//Weapon//Weapons//Overlay//Ammo//Glow||发光
    //Visuals//Weapon//Weapons//Overlay//C4 Timer||C4 爆炸倒计时
    //Visuals//Weapon//Weapons//Overlay//Defuser||拆弹器
    //Visuals//Weapon//Weapons//Chams||模型着色
    //Visuals//Weapon//Weapons//Chams//ESP||透视
    //Visuals//Weapon//Weapons//Chams//ESP//Box||方框
    //Visuals//Weapon//Weapons//Chams//ESP//Ammo||弹药
    //Visuals//Weapon//Weapons//Chams//ESP//Name||名称
    //Visuals//Weapon//Weapons//Chams//ESP//Nades||投掷物
    //Visuals//Weapon//Weapons//Chams//ESP//C4 Timer||C4 爆炸倒计时
    //Visuals//Weapon//Weapons//Chams//ESP//Defuser||拆弹器
    //Visuals//Weapon//Weapons//Chams//Chams Visible||模型着色（可见）
    //Visuals//Weapon//Weapons//Chams//Chams Occluded||模型着色（被遮挡）
    //Visuals//Weapon//Weapons//Chams//Glow||发光

    //World||场景
    //World/-/-/Camera||镜头
    //World/-/-/Camera//Third Person||第三人称
    //World/-/-/Camera//Third Person/-/Distance||镜头距离
    //World/-/-/Camera//Third Person/-/Remove Local Team ID||隐藏自身队伍标识
    //World/-/-/Camera//View Override||自定义视角
    //World/-/-/Camera//View Override/-/View FOV||视野角度
    //World/-/-/Camera//View Override/-/Override Aspect Ratio||自定义宽高比
    //World/-/-/Camera//View Override/-/Aspect Ratio||宽高比
    //World/-/-/Camera//Viewmodel Override||自定义第一人称模型
    //World/-/-/Camera//Viewmodel Override/-/Viewmodel FOV||第一人称模型视野角度
    //World/-/-/Camera//Viewmodel Override/-/X||X 轴偏移
    //World/-/-/Camera//Viewmodel Override/-/Y||Y 轴偏移
    //World/-/-/Camera//Viewmodel Override/-/Z||Z 轴偏移
    //World/-/-/Camera//Viewmodel Override/-/Pitch||俯仰角
    //World/-/-/Camera//Viewmodel Override/-/Yaw||偏航角
    //World/-/-/Camera//Viewmodel Override/-/Roll||滚转角
    //World/-/-/Camera//Scope Override||自定义瞄准镜
    //World/-/-/Camera//Scope Override/-/Type||类型
    //World/-/-/Camera//Scope Override/-/1x Zoom||1 倍变焦
    //World/-/-/Camera//Scope Override/-/2x Zoom||2 倍变焦
    //World/-/-/Camera//Scope Override/-/Show Viewmodel||显示第一人称模型
    //World/-/-/Camera//Scope Override/-/Instant Zoom||瞬间开镜
    //World/-/-/Camera//Scope Override/-/Show Crosshair||显示准星
    //World/-/-/Camera//Scope Override/-/Gap||准星间距
    //World/-/-/Camera//Scope Override/-/Spread Scale||散布缩放比例
    //World/-/-/Camera//Scope Override/-/Thickness||线条粗细
    //World/-/-/Camera//Scope Override/-/Length||线条长度
    //World/-/-/Camera//Scope Override/-/Glow||发光
    //World/-/-/Helper||辅助
    //World/-/-/Helper//Wallbang Info||穿墙信息
    //World/-/-/Helper//Wallbang Info//Damage||伤害
    //World/-/-/Helper//Wallbang Info//Circle||圆圈
    //World/-/-/Helper//Wallbang Info//Crosshair||准星
    //World/-/-/Helper//Out Of View||屏外提示
    //World/-/-/Helper//Out Of View/-/Scale||缩放比例
    //World/-/-/Helper//Out Of View/-/Glow||发光
    //World/-/-/Helper//ESP Animation Options||透视动画设置
    //World/-/-/Helper//ESP Animation Options//Fading||淡入淡出
    //World/-/-/Helper//ESP Animation Options//Easing||缓动
    //World/-/-/Helper//Molotov Radius||燃烧瓶作用半径
    //World/-/-/Helper//Smoke Radius||烟雾弹作用半径
    //World/-/-/Helper//Grenade Prediction||投掷物轨迹预测
    //World/-/-/Helper//Grenade Prediction//Local||自身
    //World/-/-/Helper//Grenade Prediction//Friendly||队友
    //World/-/-/Helper//Grenade Prediction//Enemy||敌人
    //World/-/-/Helper//Grenade Warning||投掷物预警
    //World/-/-/Helper//Bullet Impacts||子弹落点
    //World/-/-/Helper//Bullet Impacts/-/Client Color||客户端颜色
    //World/-/-/Helper//Bullet Impacts/-/Server Color||服务器颜色
    //World/-/-/Helper//Bullet Impacts/-/Size||大小
    //World/-/-/Helper//Bullet Impacts/-/Duration||持续时间
    //World/-/-/Helper//Bullet Tracers||子弹轨迹
    //World/-/-/Helper//Bullet Tracers//Local||自身
    //World/-/-/Helper//Bullet Tracers//Friendly||队友
    //World/-/-/Helper//Bullet Tracers//Enemy||敌人
    //World/-/-/Helper//Hit Effect||命中特效
    //World/-/-/Helper//Hit Effect//Damage||伤害
    //World/-/-/Helper//Hit Effect//Marker||命中标记
    //World/-/-/Helper//Hit Effect//Sound||命中音效
    //World/-/-/Helper//Kill Effect||击杀特效
    //World/-/-/Helper//Kill Effect/-/Primary Color||主色
    //World/-/-/Helper//Kill Effect/-/Secondary Color||辅助色
    //World/-/-/Helper//Kill Effect/-/Intensity||强度
    //World/-/-/Helper//Kill Effect/-/Dissolve||溶解效果
    //World/-/-/Helper//Indicators||指示器
    //World/-/-/Helper//Indicators//Double-Tap||双发连射
    //World/-/-/Helper//Indicators//Anti Spread||消除散布
    //World/-/-/Helper//Indicators//Min Damage||最低伤害
    //World/-/-/Helper//Indicators//Secure Mode||安全模式
    //World/-/-/Ambience||环境
    //World/-/-/Ambience//Weather||天气
    //World/-/-/Ambience//Weather/-/Color Override||自定义颜色
    //World/-/-/Ambience//Weather/-/Intensity||强度
    //World/-/-/Ambience//Weather/-/Glow||发光
    //World/-/-/Ambience//Weather/-/Lightning||闪电
    //World/-/-/Ambience//Skybox||天空盒
    //World/-/-/Ambience//Sky Color||天空颜色
    //World/-/-/Ambience//World Color||场景颜色
    //World/-/-/Ambience//Wall Alpha||墙体不透明度
    //World/-/-/Ambience//Light Color||光照颜色
    //World/-/-/Ambience//Fog Override||自定义雾效
    //World/-/-/Ambience//Fog Override/-/Distance||雾效距离
    //World/-/-/Ambience//Fog Override/-/Exponent||雾效指数
    //World/-/-/Ambience//Override Exposure||自定义曝光
    //World/-/-/Ambience//Override Exposure/-/Exposure||曝光度
    //World/-/-/Ambience//Override Bloom||自定义辉光
    //World/-/-/Ambience//Override Bloom/-/Strength||强度
    //World/-/-/Ambience//Override Bloom/-/Sensitivity||灵敏度
    //World/-/-/Ambience//Override Bloom/-/Radius||半径
    //World/-/-/Ambience//Override Bloom/-/Dimming||调暗程度
    //World/-/-/Ambience//Override Color Correction||自定义色彩校正
    //World/-/-/Ambience//Override Color Correction/-/Contrast||对比度
    //World/-/-/Ambience//Override Color Correction/-/Highlights||高光
    //World/-/-/Ambience//Override Color Correction/-/Shadows||阴影
    //World/-/-/Ambience//Override Color Correction/-/Saturation||饱和度
    //World/-/-/Ambience//Override Color Correction/-/Vibrance||自然饱和度
    //World/-/-/Ambience//Override Color Correction/-/Temperature||色温
    //World/-/-/Ambience//Override Color Correction/-/Tint||色调
    //World/-/-/Ambience//Override Depth of Field||自定义景深
    //World/-/-/Ambience//Override Depth of Field/-/Distance||对焦距离
    //World/-/-/Ambience//Override Depth of Field/-/Falloff||衰减
    //World/-/-/Ambience//Particles Color||粒子颜色
    //World/-/-/Ambience//Particles Color//Explosion||爆炸
    //World/-/-/Ambience//Particles Color//Fire||火焰
    //World/-/-/Ambience//Particles Color//Muzzle Flash||枪口火光
    //World/-/-/Ambience//Particles Color//Smoke||烟雾
    //World/-/-/Ambience//Apply on Main Menu||在主菜单中应用
    //World/-/-/Extra||增强
    //World/-/-/Extra//Radar||雷达
    //World/-/-/Extra//Visualize Aimbot||自瞄可视化
    //World/-/-/Extra//Show Spread||显示散布范围
    //World/-/-/Extra//Show Spread/-/Follow Recoil||跟随后坐力
    //World/-/-/Extra//Sniper Crosshair||狙击枪准星
    //World/-/-/Extra//Effect Removal||移除效果
    //World/-/-/Extra//Effect Removal//Flash||闪光致盲
    //World/-/-/Extra//Effect Removal//Smoke||烟雾
    //World/-/-/Extra//Effect Removal//Recoil||后坐力
    //World/-/-/Extra//Effect Removal//Landing Bob||落地晃动
    //World/-/-/Extra//Effect Removal//Team ID||队伍标识
    //World/-/-/Extra//Effect Removal//Legs||腿部
    //World/-/-/Extra//Effect Removal//Sky||天空
    //Inventory||库存
    //Inventory/-/-/Name||名称
    //Inventory/-/-/Seed||图案模板
    //Inventory/-/-/Wear||磨损度
    //Inventory/-/-/StatTrak||StatTrak 计数器
    //Inventory/-/-/Colors||颜色
    //Inventory/-/-/Extra Colors||附加颜色
    //Inventory/-/-/Style||样式
    //Inventory/-/-/Growth||成长度
    //Inventory/-/-/Spawn Pet||生成宠物
    //Inventory/-/-/Idle Behavior||待机动作
    //Inventory/-/-/Follow Distance||跟随距离
    //Inventory/-/-/Walk Speed||行走速度
    //Inventory/-/Sticker||印花
    //Inventory/-/Sticker//Wear||磨损度
    //Inventory/-/Sticker//Seed||图案模板
    //Inventory/-/-/-/Name||名称
    //Inventory/-/-/-/Seed||图案模板
    //Inventory/-/-/-/Wear||磨损度
    //Inventory/-/-/-/StatTrak||StatTrak 计数器
    //Inventory/-/-/-/Colors||颜色
    //Inventory/-/-/-/Extra Colors||附加颜色
    //Inventory/-/-/-/Style||样式
    //Inventory/-/-/-/Growth||成长度
    //Inventory/-/-/-/Spawn Pet||生成宠物
    //Inventory/-/-/-/Idle Behavior||待机动作
    //Inventory/-/-/-/Follow Distance||跟随距离
    //Inventory/-/-/-/Walk Speed||行走速度
    //Inventory/-/-/Sticker||印花
    //Inventory/-/-/Sticker//Wear||磨损度
    //Inventory/-/-/Sticker//Seed||图案模板
    //Miscellaneous||杂项
    //Miscellaneous/-/-/Features||功能
    //Miscellaneous/-/-/Features//Secure Mode||安全模式
    //Miscellaneous/-/-/Features//Chat Spam||聊天刷屏
    //Miscellaneous/-/-/Features//Auto Accept Match||自动接受比赛
    //Miscellaneous/-/-/Features//Auto Buy||自动购买
    //Miscellaneous/-/-/Features//Auto Buy/-/Primary||主武器
    //Miscellaneous/-/-/Features//Auto Buy/-/Secondary||副武器
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility||装备与道具
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility//Kevlar||防弹衣
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility//Kevlar + Helmet||防弹衣和头盔
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility//Smoke Grenade||烟雾弹
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility//HE Grenade||高爆手雷
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility//Molotov / Incendiary||燃烧瓶 / 燃烧弹
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility//Taser||电击枪
    //Miscellaneous/-/-/Features//Auto Buy/-/Utility//Defuser||拆弹器
    //Miscellaneous/-/-/Features//Quick Plant||快速下包
    //Miscellaneous/-/-/Features//Unlock Spectator||解锁观战
    //Miscellaneous/-/-/Features//Unlock Spectator//Enemies||观战敌人
    //Miscellaneous/-/-/Features//Unlock Spectator//Free Cam||自由视角
    //Miscellaneous/-/-/Features//Straight Throw||直线投掷
    //Miscellaneous/-/-/Features//Anti-OBS||防止 OBS 捕获
    //Miscellaneous/-/-/UI||界面
    //Miscellaneous/-/-/UI//Watermark||水印
    //Miscellaneous/-/-/UI//Watermark Elements||水印内容
    //Miscellaneous/-/-/UI//Watermark Elements//Username||用户名
    //Miscellaneous/-/-/UI//Watermark Elements//FPS||帧率
    //Miscellaneous/-/-/UI//Watermark Elements//Velocity||移动速度
    //Miscellaneous/-/-/UI//Watermark Elements//Valve Server||Valve 官方服务器
    //Miscellaneous/-/-/UI//Watermark Elements//Cooldown||冷却时间
    //Miscellaneous/-/-/UI//Preserve killfeed||保留击杀信息
    //Miscellaneous/-/-/UI//Show Spectators||显示观战者
    //Miscellaneous/-/-/UI//Show Binds||显示快捷键
    //Miscellaneous/-/-/UI//Logs||日志
    //Miscellaneous/-/-/UI//Logs//Console||控制台
    //Miscellaneous/-/-/UI//Logs//Purchases||购买记录
    //Miscellaneous/-/-/UI//Logs//Damage||伤害
    //Miscellaneous/-/-/Movement||移动
    //Miscellaneous/-/-/Movement//Auto Jump||自动跳跃
    //Miscellaneous/-/-/Movement//Auto Strafe||自动空中加速
    //Miscellaneous/-/-/Movement//Auto Strafe/-/Speed Boost||速度提升
    //Miscellaneous/-/-/Movement//Auto Strafe/-/Air Turn Speed||空中转向速度
    //Miscellaneous/-/-/Movement//Auto Strafe/-/Avoid Walls||避开墙壁
    //Miscellaneous/-/-/Movement//Auto Strafe/-/Distance||避墙距离
    //Miscellaneous/-/-/Movement//Auto Strafe/-/Angle Limit||角度限制
    //Miscellaneous/-/-/Movement//Jump Bug||落地跳
    //Miscellaneous/-/-/Movement//Slow Walk||慢走
    //Miscellaneous/-/-/Movement//Slow Walk/-/Slow Walk Speed||慢走速度
    //Miscellaneous/-/-/Movement//Fast Ladder||快速爬梯
    //Miscellaneous/-/-/Movement//Quick Stop||急停
    //Miscellaneous/-/-/Movement//Slide Walk||滑步
    //Miscellaneous/-/-/Movement//Edge Jump||边缘跳
    //Miscellaneous/-/-/Menu||菜单
    //Miscellaneous/-/-/Menu//Theme||主题
    //Miscellaneous/-/-/Menu//Theme/-/Accent Color||强调色
    //Miscellaneous/-/-/Menu//Theme/-/UI Opacity||界面不透明度
    //Miscellaneous/-/-/Menu//Theme/-/Show UI Hints||显示界面提示
    //Miscellaneous/-/-/Menu//DPI Scale||DPI 缩放
    //Miscellaneous/-/-/Menu//Menu Key||菜单热键
    //Miscellaneous/-/-/Menu//Console Key||控制台热键
    //Lua Scripts||Lua 脚本
    //Lua Scripts/-/-/Local||本地脚本
    //Lua Scripts/-/-/Local/-/Create||新建脚本
    //Lua Scripts/-/-/Security||安全设置
    //Lua Scripts/-/-/Security//Allow scripts to edit lua files||允许脚本编辑 Lua 文件
    //Lua Scripts/-/-/Security//Allow scripts to edit cfg files||允许脚本编辑 CFG 文件
    //Lua Scripts/-/-/Security//Allow internet connections||允许连接互联网
    //Lua Scripts/-/-/Security//Allow game scripting||允许执行游戏脚本
    //Lua Scripts/-/-/Security//Allow insecure FFI||允许使用不安全的 FFI
    //Lua Scripts/-/-/Security//Save Lua Permissions||保存 Lua 权限
    //Lua Scripts/-/-/Other||其他
    //Lua Scripts/-/-/Other//Load With Configurations||随配置加载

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
