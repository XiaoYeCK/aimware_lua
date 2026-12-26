Space = " "
Enter = "\n"
Tab = "\t"

function NewPrint(...)
    gui.SetValue("misc.log.console", true)
    print(..., Enter)
end

function FR(...)
    local names = {...}
    if #names == 0 then
        return
    end

    if names[1] ~= "*" then
        table.insert(names, 1, "*")
    end

    local matches = {gui.Reference()}
    local wildcard = false
    for _, name in ipairs(names) do
        if name == "*" then
            wildcard = true
        else
            local nextMatches = {}
            for _, parent in ipairs(matches) do
                if wildcard then
                    local children = {}
                    for child in parent:Children() do
                        children[#children + 1] = child
                    end

                    local stack = {{children = children, index = 1}}
                    while #stack > 0 do
                        local frame = stack[#stack]
                        local descendant = frame.children[frame.index]
                        if not descendant then
                            stack[#stack] = nil
                        else
                            frame.index = frame.index + 1
                            if descendant:GetName() == name then
                                nextMatches[#nextMatches + 1] = descendant
                            end

                            local descendants = {}
                            for child in descendant:Children() do
                                descendants[#descendants + 1] = child
                            end
                            if #descendants > 0 then
                                stack[#stack + 1] = {children = descendants, index = 1}
                            end
                        end
                    end
                else
                    for child in parent:Children() do
                        if child:GetName() == name then
                            nextMatches[#nextMatches + 1] = child
                        end
                    end
                end
            end

            if #nextMatches == 0 then
                return
            end
            matches = nextMatches
            wildcard = false
        end
    end

    return matches[1]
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

    WeaponList={
            "Shared",-- 全局共享
            "Zeus",-- 电击枪
            "Pistol",-- 手枪
            "Heavy Pistol",-- 沙鹰和左轮
            "Submachine Gun",-- 冲锋枪
            "Rifle",-- 步枪
            "Shotgun",-- 霰弹枪
            "Scout",-- 鸟狙
            "Auto Sniper",-- 连狙
            "Sniper",-- AWP
            "Light Machine Gun"-- 机枪
    }

    SN(FR("Configurations"), "参数")
        SN(FR("参数", "Local"), "本地")
            SN(FR("参数", "本地", "*", "Create"), "创建")

    SN(FR("Legitbot"), "自瞄")
        SN(FR("自瞄", "*", "Aiming"), "常规")
            SN(FR("自瞄", "*", "常规", "Enabled"), "总开关")
            SN(FR("自瞄", "*", "常规", "Aim Key"), "热键")
            SN(FR("自瞄", "*", "常规", "Always On"), "常开")
            for i = 1, 11, 1 do
                SN(FR("自瞄", "*", "常规", "*", "Smoothing"), "平滑")
                    SN(FR("自瞄", "*", "常规", "*", "平滑", "*", "Curve"), "曲线")
                SN(FR("自瞄", "*", "常规", "*", "Smoothing Method"), "平滑方法")
                    SO(FR("自瞄", "*", "常规", WeaponList[i], "平滑方法"), "动态", "静态")
                SN(FR("自瞄", "*", "常规", "*", "Humanize"), "人性化")
            end
        SN(FR("自瞄", "*", "Target"), "瞄准")
            for i = 1, 11, 1 do
                SN(FR("自瞄", "*", "瞄准", WeaponList[i], "Fov"), "范围")
                    SN(FR("自瞄", "*", "瞄准", WeaponList[i], "范围", "*", "Minimum Fov"), "最小范围")
                SN(FR("自瞄", "*", "瞄准", WeaponList[i], "First Shot Delay"), "首发延迟")
                SN(FR("自瞄", "*", "瞄准", WeaponList[i], "Target Switch Delay"), "目标切换延迟")
                SN(FR("自瞄", "*", "瞄准", WeaponList[i], "Non-Sticky Target"), "超范围中断自瞄")
            end
        SN(FR("自瞄", "*", "Accuracy"), "准确性")
            for i = 1, 11, 1 do
                SN(FR("自瞄", "*", "准确性", WeaponList[i], "Recoil Control"), "压枪")
                    SO(FR("自瞄", "*", "准确性", WeaponList[i], "压枪"), "禁用", "自瞄时", "开火时")
                SN(FR("自瞄", "*", "准确性", WeaponList[i], "Horizontal Recoil"), "水平压枪")
                SN(FR("自瞄", "*", "准确性", WeaponList[i], "Vertical Recoil"), "垂直压枪")
                SN(FR("自瞄", "*", "准确性", WeaponList[i], "Auto Stop"), "自动急停")
            end
        SN(FR("自瞄", "*", "Hitbox"), "部位")
            for i = 1, 11, 1 do
                SN(FR("自瞄", "*", "部位", WeaponList[i], "Minimum Damage"), "最低伤害")
                SN(FR("自瞄", "*", "部位", WeaponList[i], "Nearest To Crosshair"), "准星距离优先")
                SN(FR("自瞄", "*", "部位", WeaponList[i], "Hitbox Advance Multiplier"), "部位切换速度")
                SN(FR("自瞄", "*", "部位", WeaponList[i], "Visibility"), "可见性")
                    SN(FR("自瞄", "*", "部位", WeaponList[i], "可见性", "Auto Wall"), "穿墙")
                    SN(FR("自瞄", "*", "部位", WeaponList[i], "可见性", "Through Smoke"), "穿烟")
                SN(FR("自瞄", "*", "部位", WeaponList[i], "Reaction Time"), "反应时间")
            end
        SN(FR("自瞄", "*", "Extra"), "增强")
            for i = 1, 11, 1 do
                SN(FR("自瞄", "*", "增强", WeaponList[i], "Backtrack"), "回溯")
            end
            SN(FR("自瞄", "*", "增强", "Auto Pistol Interval"), "手枪连发间隔")

    SN(FR("Triggerbot"), "扳机")
        SN(FR("扳机", "*", "Main"), "常规")
            SN(FR("扳机", "*", "常规", "Enabled"), "总开关")
            SN(FR("扳机", "*", "常规", "Trigger Key"), "热键")
            SN(FR("扳机", "*", "常规", "Auto Fire"), "自动开火")
            SN(FR("扳机", "*", "常规", "Knife Triggerbot"), "自动刀")


NewPrint("Loaded")
