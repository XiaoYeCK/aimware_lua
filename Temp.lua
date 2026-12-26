callbacks.Register("Draw", function() end)

Space = " "
Enter = "\n"
Tab = "\t"

function NewPrint(...)
    gui.SetValue("misc.log.console", true)
    print(..., Enter)
end

RF=gui.Reference

function SN(RF,Name)
    RF:SetName(Name)
end

function SO(RF, ...)
    RF:SetOptions(...)
end

function SD(RF,Description)
    RF:SetDescription(Description)
end

function FCR(RF, ...)
    local names = {...}
    if #names == 0 then
        return
    end

    if RF == "*" then
        RF = gui.Reference()
    end

    if names[1] ~= "*" then
        table.insert(names, 1, "*")
    end

    local matches = {RF}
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

    WeaponList={
            -- 11种武器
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

    SN(RF("Configurations"), "参数")
        SN(RF("参数", "Local"), "本地")
            SN(FCR(RF("参数", "本地"), "Create"), "创建")

    SN(RF("Legitbot"), "自瞄")
        SN(FCR(RF("自瞄"), "Aiming"), "瞄准")
            SN(FCR(RF("自瞄"), "瞄准", "Enabled"), "总开关")
--
            SN(FCR(RF("自瞄"), "瞄准", "Aim Key"), "热键")
            SN(FCR(RF("自瞄"), "瞄准", "Always On"), "常开")

            for i = 1, 11, 1 do
                SN(FCR(RF("自瞄"), "瞄准", WeaponList[i], "Smoothing"), "平滑")
                SN(FCR(RF("自瞄"), "瞄准", WeaponList[i], "Curve"), "曲线")
            end

