--<START>
--[[
AimWare V6 CS2 汉化

旨在方便小白上手, 翻译可能不符合高手之间的叫法, 但大体意思是对的
人工校对, 描述为个人理解, 可能不够准确, 欢迎指正
本项目仅利用闲暇时间无偿维护, 纯属兴趣驱动, 并无商业收益, 因此更新 / 回复可能不及时, 本人没有义务提供及时支持

本项目基于 GNU Affero General Public License v3.0 (AGPL‑v3.0) 开源
您可以自由地使用、修改、分发源代码, 但必须遵守 AGPL‑v3.0 协议的条款

https://aimware.net/forum/thread/179941
https://github.com/XiaoYeCK/aimware_lua
]]

callbacks.Register("Draw", function() end)--保持脚本加载, 为了参数保存“随参数加载脚本”

UpdateInfo = "2026-12-14 (UTC+8) test-7"
Notice = "汉化脚本在AW官方论坛免费发布, 源代码在GitHub"

--后续可切换分支
Branches = {
    "main",
    "test"
}

ThisBranch = "test"

Lines = {
    "https://raw.githubusercontent.com",
    "https://raw.githubusercontent.proxy.unkhax.top"
}

LuaCheckPath = "/XiaoYeCK/aimware_lua/" .. ThisBranch .. "/TranslateToChinese.lua"
UpdateCheckPath = "/XiaoYeCK/aimware_lua/" .. ThisBranch .. "/Check.en"

Space = " "
Enter = "\n"
Tab = "\t"

function NewPrint(...)
    gui.SetValue("misc.master", true)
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

function FCR(RF, Name)
    for child in RF:Children() do
        if child:GetName() == Name then
            return child
        end

        found = FCR(child, Name)
        if found then
            return found
        end
    end
end

function DumpGUI()
    output = ""

    function traverse(obj, prefix)
        output = output .. prefix .. obj:GetName() .. "\n"
        for child in obj:Children() do
            traverse(child, prefix .. "\t")
        end
    end

    traverse(RF(), "")

    return "--<START>" .. Enter .. output .. Enter .. "--<END>"
end

DumpOutput = DumpGUI()

function TranslateToChinese()

    WeaponList={"Shared",-- 全局共享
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

    SN(FCR(RF(), "Dpi Scale"), "界面缩放比例")
        SD(FCR(RF(), "界面缩放比例"), "调整界面缩放比例, 以适应不同分辨率")
        SO(FCR(RF(), "界面缩放比例"), "75%",
                                    "100% (默认)",
                                    "125%",
                                    "150%",
                                    "175%",
                                    "200%",
                                    "225%",
                                    "250%",
                                    "275%",
                                    "300%")
    SN(FCR(RF(), "Theme"), "主题")
        SD(FCR(RF(), "主题"), "选择预设配色主题")
        SO(FCR(RF(), "主题"), "默认", "浅色", "深色")
    SN(FCR(RF(), "Menu Key"), "菜单热键")
        SD(FCR(RF(), "菜单热键"), "设置开关菜单热键")
    SN(FCR(RF(), "Console Key"), "控制台热键")
        SD(FCR(RF(), "控制台热键"), "设置开关控制台热键")
    SN(FCR(RF(), "Show Binds"), "显示绑定状态")
        SD(FCR(RF(), "显示绑定状态"), "在新的界面 (可拖动) 显示绑定了按键的功能的状态 (开关 / 选项 / 数值)")
        SO(FCR(RF(), "显示绑定状态"), "关闭", "变量", "名称", "短名")
    SN(FCR(RF(), "Show UI Hints"), "显示功能描述")
        SD(FCR(RF(), "显示功能描述"), "指针悬停在功能名上时显示描述")
    SN(FCR(RF(), "UI Opacity"), "界面透明度")
        SD(FCR(RF(), "界面透明度"), "调整界面透明度")

    SN(RF("Configurations"), "参数")
        SN(RF("参数", "Local"), "本地")
            SN(FCR(RF("参数", "本地"), "Create"), "创建")

    SN(RF("Legitbot"), "合法")
        SN(RF("合法", "Aimbot"), "自瞄")
            SN(RF("合法", "自瞄", "Main"), "常规")
                SN(RF("合法", "自瞄", "常规", "Enable"), "总开关")
                    SD(RF("合法", "自瞄", "常规", "总开关"), "合法模式自瞄总开关")
                SN(RF("合法", "自瞄", "常规", "Aim Key"), "自瞄热键")
                    SD(RF("合法", "自瞄", "常规", "自瞄热键"), "按住热键时启用自瞄")
                SN(RF("合法", "自瞄", "常规", "Auto Aim"), "自瞄常开")
                    SD(RF("合法", "自瞄", "常规", "自瞄常开"), "启用时自瞄常开, 不需要按住热键")
                SN(RF("合法", "自瞄", "常规", "Auto Pistol Interval"), "手枪连发间隔")
                    SD(RF("合法", "自瞄", "常规", "手枪连发间隔"), "值不为0时, 长按开火键手枪连发")
            SN(RF("合法", "自瞄", "Hitbox Selection"), "自瞄部位选择")
                for i = 1, 11, 1 do
                    SN(RF("合法", "自瞄", "自瞄部位选择", WeaponList[i], "Hitbox Advance Multiplier"), "部位切换速度")
                        SD(RF("合法", "自瞄", "自瞄部位选择", WeaponList[i], "部位切换速度"), "切换到下一个部位的速度, 值不为0时越大越快。达到设定的最低伤害前提下, 首次瞄准部位按优先级排序, 然后按可造成伤害排序")
                    SN(RF("合法", "自瞄", "自瞄部位选择", WeaponList[i], "Min Damage"), "最低伤害")
                        SD(RF("合法", "自瞄", "自瞄部位选择", WeaponList[i], "最低伤害"), "可造成伤害大于等于该值时才开火")
                    SN(RF("合法", "自瞄", "自瞄部位选择", WeaponList[i], "Nearest To Crosshair"), "准星距离优先")
                        SD(RF("合法", "自瞄", "自瞄部位选择", WeaponList[i], "准星距离优先"), "达到设定的最低伤害前提下, 首次瞄准部位按准星距离排序, 然后按照优先级选择, 最后按可造成伤害排序")
                end
        SN(RF("合法", "Triggerbot"), "扳机")
            SN(RF("合法", "扳机", "Main"), "常规")
                SN(RF("合法", "扳机", "常规", "Enable"), "总开关")
                    SD(RF("合法", "扳机", "常规", "总开关"), "合法模式扳机总开关")
                SN(RF("合法", "扳机", "常规", "Trigger Key"), "扳机热键")
                    SD(RF("合法", "扳机", "常规", "扳机热键"), "按住热键时启用扳机")
                SN(RF("合法", "扳机", "常规", "Auto Fire"), "自动开火")
                    SD(RF("合法", "扳机", "常规", "自动开火"), "启用时扳机常开, 不需要按住热键")
                SN(RF("合法", "扳机", "常规", "Knife Triggerbot"), "自动刀")
                    SD(RF("合法", "扳机", "常规", "自动刀"), "自动按最优决策出刀, 不受总开关影响")
            SN(RF("合法", "扳机", "Weapon"), "武器")
                for i = 1, 11, 1 do
                    SN(RF("合法", "扳机", "武器", WeaponList[i], "Trigger Delay"), "扳机延迟")
                        SD(RF("合法", "扳机", "武器", WeaponList[i], "扳机延迟"), "准星在目标身上时间大于等于该值时才开火")
                    SN(RF("合法", "扳机", "武器", WeaponList[i], "Trigger Burst"), "扳机连发时间")
                        SD(RF("合法", "扳机", "武器", WeaponList[i], "扳机连发时间"), "值不为0时, 扳机触发后连发")
                    SN(RF("合法", "扳机", "武器", WeaponList[i], "Reaction Time"), "反应时间")
                        SD(RF("合法", "扳机", "武器", WeaponList[i], "反应时间"), "目标出现在视野时间大于等于该值时才开火")
                    SN(RF("合法", "扳机", "武器", WeaponList[i], "Hit Chance"), "最低命中率")
                        SD(RF("合法", "扳机", "武器", WeaponList[i], "最低命中率"), "命中率大于等于该值时才开火")
                    SN(RF("合法", "扳机", "武器", WeaponList[i], "Max backtrack time"), "最高回溯时间")
                        SD(RF("合法", "扳机", "武器", WeaponList[i], "最高回溯时间"), "扳机回溯的时间长度, 击中敌人曾经的位置也造成伤害")
                    SN(RF("合法", "扳机", "武器", WeaponList[i], "Accuracy"), "准度")
                        SD(RF("合法", "扳机", "武器", WeaponList[i], "准度"), "启用以提高准度")
                        SN(RF("合法", "扳机", "武器", WeaponList[i], "准度", "Anti-Recoil"), "考虑后坐")
                    SN(RF("合法", "扳机", "武器", WeaponList[i], "Anti-Spread Type"), "扩散处理")
                        SD(RF("合法", "扳机", "武器", WeaponList[i], "扩散处理"), "选择处理扩散的方式")
                        SO(RF("合法", "扳机", "武器", WeaponList[i], "扩散处理"), "无", "预测", "移除")
                end
            SN(RF("合法", "扳机", "Visibility"), "可见性")
                for i = 1, 11, 1 do
                    SN(RF("合法", "扳机", "可见性", WeaponList[i], "Auto Wall"), "穿墙")
                        SD(RF("合法", "扳机", "可见性", WeaponList[i], "穿墙"), "扳机穿墙")
                    SN(RF("合法", "扳机", "可见性", WeaponList[i], "Through Smoke"), "穿烟")
                        SD(RF("合法", "扳机", "可见性", WeaponList[i], "穿烟"), "扳机穿烟")
                end 
            SN(RF("合法", "扳机", "Hitboxes"), "部位")
                for i = 1, 11, 1 do
                    SN(RF("合法", "扳机", "部位", WeaponList[i], "Min Damage"), "最低伤害")
                        SD(RF("合法", "扳机", "部位", WeaponList[i], "最低伤害"), "可造成伤害大于等于该值时才开火")
                end
        SN(RF("合法", "Weapon"), "武器")
            SN(RF("合法", "武器", "Accuracy"), "准度")
                for i = 1, 11, 1 do
                    SN(RF("合法", "武器", "准度", WeaponList[i], "Recoil Control System"), "压枪")
                        SD(RF("合法", "武器", "准度", WeaponList[i], "压枪"), "选择压枪时机")
                        SO(RF("合法", "武器", "准度", WeaponList[i], "压枪"), "禁用", "自瞄时", "开火时")
                    SN(RF("合法", "武器", "准度", WeaponList[i], "Horizontal Recoil"), "水平压枪")
                        SD(RF("合法", "武器", "准度", WeaponList[i], "水平压枪"), "抵消水平后坐的程度")
                    SN(RF("合法", "武器", "准度", WeaponList[i], "Vertical Recoil"), "垂直压枪")
                        SD(RF("合法", "武器", "准度", WeaponList[i], "垂直压枪"), "抵消垂直后坐的程度")
                   SN(RF("合法", "武器", "准度", WeaponList[i], "Max backtrack time"), "最高回溯时间")
                       SD(RF("合法", "武器", "准度", WeaponList[i], "最高回溯时间"), "自瞄回溯的时间长度, 击中敌人曾经的位置也造成伤害")
                    SN(RF("合法", "武器", "准度", WeaponList[i], "Auto Stop"), "自动急停")
                        SD(RF("合法", "武器", "准度", WeaponList[i], "自动急停"), "自动急停以提高精度")
                end
            SN(RF("合法", "武器", "Target"), "目标")
                for i = 1, 11, 1 do
                    SN(RF("合法", "武器", "目标", WeaponList[i], "Minimum FOV Range"), "最小范围")
                        SD(RF("合法", "武器", "目标", WeaponList[i], "最小范围"), "准星在最小范围以内中断自瞄")
                    SN(RF("合法", "武器", "目标", WeaponList[i], "Maximum FOV Range"), "最大范围")
                        SD(RF("合法", "武器", "目标", WeaponList[i], "最大范围"), "准星在最大范围以外中断自瞄")
                    SN(RF("合法", "武器", "目标", WeaponList[i], "Non-Sticky Target"), "超出最大范围中断自瞄")
                        SD(RF("合法", "武器", "目标", WeaponList[i], "超出最大范围中断自瞄"), "启用后, 自瞄生效时, 目标超出最大范围中断自瞄")
                    SN(RF("合法", "武器", "目标", WeaponList[i], "Target Switch Delay"), "击杀后目标切换延迟")
                        SD(RF("合法", "武器", "目标", WeaponList[i], "击杀后目标切换延迟"), "造成击杀后自瞄切换目标前的等待时间")
                    SN(RF("合法", "武器", "目标", WeaponList[i], "First Shot Delay"), "首发开火延迟")
                        SD(RF("合法", "武器", "目标", WeaponList[i], "首发开火延迟"), "首发开火前的等待时间")
                end
            SN(RF("合法", "武器", "Aiming"), "自瞄")
                for i = 1, 11, 1 do
                    SN(RF("合法", "武器", "自瞄", WeaponList[i], "Smooth Factor"), "平滑系数")
                        SD(RF("合法", "武器", "自瞄", WeaponList[i], "平滑系数"), "使自瞄更平滑, 越大越慢")
                    SN(RF("合法", "武器", "自瞄", WeaponList[i], "Smooth Method"), "平滑模式")
                        SD(RF("合法", "武器", "自瞄", WeaponList[i], "平滑模式"), "自瞄的平滑模式")
                        SO(RF("合法", "武器", "自瞄", WeaponList[i], "平滑模式"), "动态", "静态")
                    SN(RF("合法", "武器", "自瞄", WeaponList[i], "Randomize Factor"), "随机因子")
                        SD(RF("合法", "武器", "自瞄", WeaponList[i], "随机因子"), "调整自瞄至部位后的随机抖动程度")
                    SN(RF("合法", "武器", "自瞄", WeaponList[i], "Curve Factor"), "曲线因子")
                        SD(RF("合法", "武器", "自瞄", WeaponList[i], "曲线因子"), "调整自瞄轨迹的非线性程度")
                end
          SN(RF("合法", "武器", "Visibility"), "可见性")
                for i = 1, 11, 1 do
                    SN(RF("合法", "武器", "可见性", WeaponList[i], "Auto Wall"), "穿墙")
                        SD(RF("合法", "武器", "可见性", WeaponList[i], "穿墙"), "自瞄穿墙")
                    SN(RF("合法", "武器", "可见性", WeaponList[i], "Through Smoke"), "穿烟")
                        SD(RF("合法", "武器", "可见性", WeaponList[i], "穿烟"), "自瞄穿烟")
                end

    SN(RF("Ragebot"), "暴力")
        SN(RF("暴力", "Main"), "常规")
            SN(RF("暴力", "常规", "Enabled"), "总开关")
                SD(RF("暴力", "常规", "总开关"), "暴力模式开火总开关")
            SN(RF("暴力", "常规", "Refine Shot"), "射击优化")
                SD(RF("暴力", "常规", "射击优化"), "多方面优化射击表现")
            SN(RF("暴力", "常规", "Double Precision"), "加速精度恢复")
                SD(RF("暴力", "常规", "加速精度恢复"), "缩短武器精度恢复时间, 与\"杂项/移动/快速爬梯\"冲突")
            SN(RF("暴力", "常规", "Silent Aim"), "静默自瞄")
                SD(RF("暴力", "常规", "静默自瞄"), "自瞄不会更改你的视角")
            SN(RF("暴力", "常规", "Backtrack"), "射击回溯")
                SD(RF("暴力", "常规", "射击回溯"), "击中敌人曾经的位置也造成伤害")
            SN(RF("暴力", "常规", "Anti-Recoil"), "无后坐")
                SD(RF("暴力", "常规", "无后坐"), "抵消武器后坐")
            SN(RF("暴力", "常规", "Anti-Spread Mode"), "扩散处理")
                SD(RF("暴力", "常规", "扩散处理"), "选择处理扩散的方式")
                SO(RF("暴力", "常规", "扩散处理"), "无", "移除", "预测")
            SN(RF("暴力", "常规", "Double-Tap"), "双发速射")
                SD(RF("暴力", "常规", "双发速射"), "充能后短时间射出两发, 不受总开关影响")
            SN(RF("暴力", "常规", "Max extrapolation ticks"), "最大预测Tick数")
                SD(RF("暴力", "常规", "最大预测Tick数"), "预测移动目标位置的最大Tick数")
            SN(RF("暴力", "常规", "Target Selection"), "目标优先级")
                SD(RF("暴力", "常规", "目标优先级"), "选择多目标时的目标优先级")
                SO(RF("暴力", "常规", "目标优先级"), "最低血量", "距离最近", "离准星最近")
            SN(RF("暴力", "常规", "FOV"), "范围")
                SD(RF("暴力", "常规", "范围"), "自瞄的最大范围, 范围以外不自瞄")
            SN(RF("暴力", "常规", "Knifebot"), "自动刀")
                SD(RF("暴力", "常规", "自动刀"), "自动刀模式, 不受总开关影响")
                SO(RF("暴力", "常规", "自动刀"), "关闭", "重击", "仅背刺", "快速")
            SN(RF("暴力", "常规", "Duck Peek assist"), "[失效] 蹲起Peek辅助")
                SD(RF("暴力", "常规", "[失效] 蹲起Peek辅助"), "按住蹲下, 若站起时可造成的伤害大于最低伤害, 则自动站起 (自动急停关闭时生效)")
        SN(RF("暴力", "Anti-Aim"), "反瞄准")
            SN(RF("暴力", "反瞄准", "Enabled"), "总开关")
               SD(RF("暴力", "反瞄准", "总开关"), "暴力模式反瞄准总开关")
            SN(RF("暴力", "反瞄准", "Pitch Angle"), "俯仰角度模式")
                SD(RF("暴力", "反瞄准", "俯仰角度模式"), "选择反瞄准的俯仰角度模式")
                SO(RF("暴力", "反瞄准", "俯仰角度模式"), "禁用", "低头", "抬头", "抖动", "自定义")
            SN(RF("暴力", "反瞄准", "Jitter Range"), "俯仰角度抖动范围")
                SD(RF("暴力", "反瞄准", "俯仰角度抖动范围"), "调整俯仰角度抖动的范围")
            SN(RF("暴力", "反瞄准", "Pitch"), "自定义俯仰角度")
                SD(RF("暴力", "反瞄准", "自定义俯仰角度"), "字面意思")
            SN(RF("暴力", "反瞄准", "Yaw Base"), "偏航角度基准模式")
                SD(RF("暴力", "反瞄准", "偏航角度基准模式"), "偏航角度以此为基准")
                SO(RF("暴力", "反瞄准", "偏航角度基准模式"), "禁用", "基于目标", "基于视角", "旋转")
            SN(RF("暴力", "反瞄准", "Yaw Offset"), "偏航基准角度")
                SD(RF("暴力", "反瞄准", "偏航基准角度"), "调整偏航基准角度")
            SN(RF("暴力", "反瞄准", "Spin Speed"), "偏航角度转速")
                SD(RF("暴力", "反瞄准", "偏航角度转速"), "RPM: 每分钟旋转圈数")
            SN(RF("暴力", "反瞄准", "Jitter"), "偏航角度抖动")
                SN(FCR(RF("暴力", "反瞄准", "偏航角度抖动"), "Jitter Style"), "抖动模式")
                    SD(FCR(RF("暴力", "反瞄准", "偏航角度抖动"), "抖动模式"), "选择偏航角度抖动的模式")
                    SO(FCR(RF("暴力", "反瞄准", "偏航角度抖动"), "抖动模式"), "中心", "偏移", "钟摆")
                SN(FCR(RF("暴力", "反瞄准", "偏航角度抖动"), "Amount"), "抖动角度范围")
                    SD(FCR(RF("暴力", "反瞄准", "偏航角度抖动"), "抖动角度范围"), "调整偏航角度抖动的范围")
            SN(RF("暴力", "反瞄准", "Mouse Override"), "鼠标控制")
                SD(RF("暴力", "反瞄准", "鼠标控制"), "鼠标控制反瞄准偏航角度")
                SN(FCR(RF("暴力", "反瞄准", "鼠标控制"), "Key"), "热键")
                    SD(FCR(RF("暴力", "反瞄准", "鼠标控制"), "热键"), "按住热键时启用鼠标控制")
                SN(FCR(RF("暴力", "反瞄准", "鼠标控制"), "Sensitivity"), "灵敏度")
                    SD(FCR(RF("暴力", "反瞄准", "鼠标控制"), "灵敏度"), "鼠标控制的灵敏度")
                SN(FCR(RF("暴力", "反瞄准", "鼠标控制"), "Deadzone Color"), "死区颜色")
                    SD(FCR(RF("暴力", "反瞄准", "鼠标控制"), "死区颜色"), "指示箭头在死区内的颜色。当按住热键时, 指示箭头在死区内不改变偏航角度")
                SN(FCR(RF("暴力", "反瞄准", "鼠标控制"), "Active Color"), "激活颜色")
                    SD(FCR(RF("暴力", "反瞄准", "鼠标控制"), "激活颜色"), "指示箭头在死区外的颜色。当按住热键时, 指示箭头在死区外则改变偏航角度")
                SN(FCR(RF("暴力", "反瞄准", "鼠标控制"), "Yaw Base"), "偏航角度基准模式")
                    SD(FCR(RF("暴力", "反瞄准", "鼠标控制"), "偏航角度基准模式"), "当鼠标控制偏航角度时, 偏航角度以此为基准")
                    SO(FCR(RF("暴力", "反瞄准", "鼠标控制"), "偏航角度基准模式"), "静态", "基于目标", "基于视角")
                SN(FCR(RF("暴力", "反瞄准", "鼠标控制"), "Allow Jitter"), "允许偏航角度抖动")
                    SD(FCR(RF("暴力", "反瞄准", "鼠标控制"), "允许偏航角度抖动"), "当鼠标控制偏航角度时, 允许偏航角度抖动")
            SN(RF("暴力", "反瞄准", "Silent Actions"), "静默动作")
                SD(RF("暴力", "反瞄准", "静默动作"), "特定条件下, 不改变反瞄准角度")
            SN(RF("暴力", "反瞄准", "Suppress Breathing"), "禁用呼吸动画")
                SD(RF("暴力", "反瞄准", "禁用呼吸动画"), "特定条件下, 禁用呼吸动画")
        SN(RF("暴力", "Auto Peek"), "Peek辅助")
            SN(RF("暴力", "Peek辅助", "Enable"), "总开关")
                SD(RF("暴力", "Peek辅助", "总开关"), "暴力模式Peek辅助总开关")
                    SN(FCR(RF("暴力", "Peek辅助", "总开关"), "Key"), "热键")
                        SD(FCR(RF("暴力", "Peek辅助", "总开关"), "热键"), "按住热键时启用Peek辅助")
                    SN(FCR(RF("暴力", "Peek辅助", "总开关"), "Show indicator"), "显示复位指示器")
                        SD(FCR(RF("暴力", "Peek辅助", "总开关"), "显示复位指示器"), "激活Peek辅助后在脚底显示复位指示器")
                    SN(FCR(RF("暴力", "Peek辅助", "总开关"), "Type"), "热键模式")
                        SD(FCR(RF("暴力", "Peek辅助", "总开关"), "热键模式"), "选择热键的工作模式")
                        SO(FCR(RF("暴力", "Peek辅助", "总开关"), "热键模式"), "按住生效", "开关切换")
                    SN(FCR(RF("暴力", "Peek辅助", "总开关"), "Maintain Origin"), "持续Peek")
                        SD(FCR(RF("暴力", "Peek辅助", "总开关"), "持续Peek"), "开启后, Peek复位不清除复位指示器, 可连续Peek, 无需关闭后再开启")
        SN(RF("暴力", "Accuracy"), "射击")
            for i = 1, 11, 1 do
                SN(RF("暴力", "射击", WeaponList[i], "Min Damage"), "最低伤害")
                    SD(RF("暴力", "射击", WeaponList[i], "最低伤害"), "可造成伤害大于等于该值时才开火。自适应伤害开启状态下, 穿墙时可致命自动降低最低伤害, 暴露时自动降低最低伤害至当前武器能造成的最高伤害, 避免过高最低伤害值导致不开枪")
                SN(RF("暴力", "射击", WeaponList[i], "Min Damage Options"), "其它")
                    SD(RF("暴力", "射击", WeaponList[i], "其它"), "无需描述")
                    SN(RF("暴力", "射击", WeaponList[i], "其它", "Auto Wall"), "穿墙")
                    SN(RF("暴力", "射击", WeaponList[i], "其它", "Adaptive Damage"), "自适应伤害")
                SN(RF("暴力", "射击", WeaponList[i], "Hit Chance"), "最低命中率")
                    SD(RF("暴力", "射击", WeaponList[i], "最低命中率"), "命中率大于等于该值时才开火")
            end
        SN(RF("暴力", "Hitbox"), "部位")
                for i = 1, 11, 1 do
                        SN(RF("暴力", "部位", WeaponList[i], "Head"), "头部")
                                SD(RF("暴力", "部位", WeaponList[i], "头部"), "头部选项")
                        SN(RF("暴力", "部位", WeaponList[i], "头部", "Priority"), "优先攻击")
                        SN(RF("暴力", "部位", WeaponList[i], "头部", "Exposed"), "暴露时攻击")
                        SN(RF("暴力", "部位", WeaponList[i], "头部", "Center"), "攻击部位中心")
                        SN(RF("暴力", "部位", WeaponList[i], "Body"), "身体")
                                SD(RF("暴力", "部位", WeaponList[i], "身体"), "身体选项")
                        SN(RF("暴力", "部位", WeaponList[i], "身体", "Priority"), "优先攻击")
                        SN(RF("暴力", "部位", WeaponList[i], "身体", "Lethal"), "致命时攻击")
                        SN(RF("暴力", "部位", WeaponList[i], "身体", "Exposed"), "暴露时攻击")
                        SN(RF("暴力", "部位", WeaponList[i], "身体", "Center"), "攻击部位中心")
                        SN(RF("暴力", "部位", WeaponList[i], "Limbs"), "四肢")
                                SD(RF("暴力", "部位", WeaponList[i], "四肢"), "四肢选项")
                        SN(RF("暴力", "部位", WeaponList[i], "四肢", "Exposed"), "暴露时攻击")
                        SN(RF("暴力", "部位", WeaponList[i], "四肢", "Center"), "攻击部位中心")
                end
        SN(RF("暴力", "Automate"), "自动化")
                -- All (Auto Stop)
                for i = 1, 11, 1 do
                        SN(RF("暴力", "自动化", WeaponList[i], "Auto Stop"), "准度")
                                SD(RF("暴力", "自动化", WeaponList[i], "准度"), "提高准度的自动化移动选项")
                                SN(RF("暴力", "自动化", WeaponList[i], "准度", "Stop"), "急停")
                                SN(RF("暴力", "自动化", WeaponList[i], "准度", "Slow Walk"), "慢走")
                                SN(RF("暴力", "自动化", WeaponList[i], "准度", "Duck"), "蹲下")
                                SN(RF("暴力", "自动化", WeaponList[i], "准度", "Between Shots"), "[失效] 射击间隔急停")
                end

                -- Shared
                SN(RF("暴力", "自动化", "Shared", "Auto Fire"), "射击选项")
                        SD(RF("暴力", "自动化", "Shared", "射击选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Shared", "射击选项", "Auto Pistol"), "长按开火时连续开火")
                        SN(RF("暴力", "自动化", "Shared", "射击选项", "Auto Revolver"), "左轮自动预热")
                SN(RF("暴力", "自动化", "Shared", "Auto Scope"), "狙击枪选项")
                        SD(RF("暴力", "自动化", "Shared", "狙击枪选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Shared", "狙击枪选项", "Scope"), "自动开镜")
                        SN(RF("暴力", "自动化", "Shared", "狙击枪选项", "Unscope"), "自动关镜")
                -- Pistol
                SN(RF("暴力", "自动化", "Pistol", "Auto Fire"), "射击选项")
                        SD(RF("暴力", "自动化", "Pistol", "射击选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Pistol", "射击选项", "Auto Pistol"), "长按开火时连续开火")
                -- Heavy Pistol
                SN(RF("暴力", "自动化", "Heavy Pistol", "Auto Fire"), "射击选项")
                        SD(RF("暴力", "自动化", "Heavy Pistol", "射击选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Heavy Pistol", "射击选项", "Auto Pistol"), "长按开火时连续开火")
                        SN(RF("暴力", "自动化", "Heavy Pistol", "射击选项", "Auto Revolver"), "左轮自动预热")
                -- Scout
                SN(RF("暴力", "自动化", "Scout", "Auto Fire"), "射击选项")
                        SD(RF("暴力", "自动化", "Scout", "射击选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Scout", "射击选项", "Auto Pistol"), "长按开火时连续开火")
                SN(RF("暴力", "自动化", "Scout", "Auto Scope"), "狙击枪选项")
                        SD(RF("暴力", "自动化", "Scout", "狙击枪选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Scout", "狙击枪选项", "Scope"), "自动开镜")
                        SN(RF("暴力", "自动化", "Scout", "狙击枪选项", "Unscope"), "自动关镜")
                -- Auto Sniper
                SN(RF("暴力", "自动化", "Auto Sniper", "Auto Scope"), "狙击枪选项")
                        SD(RF("暴力", "自动化", "Auto Sniper", "狙击枪选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Auto Sniper", "狙击枪选项", "Scope"), "自动开镜")
                        SN(RF("暴力", "自动化", "Auto Sniper", "狙击枪选项", "Unscope"), "自动关镜")
                -- Sniper
                SN(RF("暴力", "自动化", "Sniper", "Auto Fire"), "射击选项")
                        SD(RF("暴力", "自动化", "Sniper", "射击选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Sniper", "射击选项", "Auto Pistol"), "长按开火时连续开火")
                SN(RF("暴力", "自动化", "Sniper", "Auto Scope"), "狙击枪选项")
                        SD(RF("暴力", "自动化", "Sniper", "狙击枪选项"), "无需描述")
                        SN(RF("暴力", "自动化", "Sniper", "狙击枪选项", "Scope"), "自动开镜")
                        SN(RF("暴力", "自动化", "Sniper", "狙击枪选项", "Unscope"), "自动关镜")

    SN(RF("Visuals"), "透视")
        SN(RF("透视", "Enemy"), "敌人")
                SN(RF("透视", "敌人", "Overlay"), "绘制")
                        SN(RF("透视", "敌人", "绘制", "Box"), "方框")
                                SN(RF("透视", "敌人", "绘制", "方框", "Style"), "样式")
                                        SO(RF("透视", "敌人", "绘制", "方框", "样式"), "粗线", "细线")
                                SN(RF("透视", "敌人", "绘制", "方框", "Precision"), "精确贴合")
                                SN(RF("透视", "敌人", "绘制", "方框", "Color"), "颜色")
                        SN(RF("透视", "敌人", "绘制", "Ammo"), "弹药")
                                SN(RF("透视", "敌人", "绘制", "弹药", "Ammo Full Color"), "满弹药颜色")
                                SN(RF("透视", "敌人", "绘制", "弹药", "Ammo Empty Color"), "空弹药颜色")
                        SN(RF("透视", "敌人", "绘制", "Health"), "血量")
                                SN(RF("透视", "敌人", "绘制", "血量", "Health Bar"), "血量条")
                                        SN(RF("透视", "敌人", "绘制", "血量", "血量条", "Health Max Color"), "满血颜色")
                                        SN(RF("透视", "敌人", "绘制", "血量", "血量条", "Health Low Color"), "低血量颜色")
                                SN(RF("透视", "敌人", "绘制", "血量", "Health Number"), "血量数值")
                        SN(RF("透视", "敌人", "绘制", "Name"), "名字")
                                SN(RF("透视", "敌人", "绘制", "名字", "Color"), "颜色")
                        SN(RF("透视", "敌人", "绘制", "Skeleton"), "骨骼")
                                SN(RF("透视", "敌人", "绘制", "骨骼", "Color"), "颜色")
                        SN(RF("透视", "敌人", "绘制", "Armor"), "护甲")
                                SN(RF("透视", "敌人", "绘制", "护甲", "Color"), "颜色")
                        SN(RF("透视", "敌人", "绘制", "Money"), "金钱")
                                SN(RF("透视", "敌人", "绘制", "金钱", "Color"), "颜色")
                        SN(RF("透视", "敌人", "绘制", "Ping"), "延迟")
                                SN(RF("透视", "敌人", "绘制", "延迟", "Color"), "颜色")
                        SN(RF("透视", "敌人", "绘制", "Flags"), "状态")
                                SN(RF("透视", "敌人", "绘制", "状态", "Defusing"), "拆弹中")
                                SN(RF("透视", "敌人", "绘制", "状态", "Planting"), "安包中")
                                SN(RF("透视", "敌人", "绘制", "状态", "Scoped"), "开镜中")
                                SN(RF("透视", "敌人", "绘制", "状态", "Reloading"), "换弹中")
                                SN(RF("透视", "敌人", "绘制", "状态", "Pin Pulled"), "已拉环")
                                SN(RF("透视", "敌人", "绘制", "状态", "Flashed"), "被闪中")
                                SN(RF("透视", "敌人", "绘制", "状态", "Has Defuser"), "有钳子")
                                SN(RF("透视", "敌人", "绘制", "状态", "Has C4"), "带包")
                        SN(RF("透视", "敌人", "绘制", "Barrel"), "视线")
                                SN(RF("透视", "敌人", "绘制", "视线", "Start"), "起始渐变色")
                                SN(RF("透视", "敌人", "绘制", "视线", "End"), "结束渐变色")
                        SN(RF("透视", "敌人", "绘制", "Weapon"), "武器")
                                SN(RF("透视", "敌人", "绘制", "武器", "Style"), "样式")
                                        SO(RF("透视", "敌人", "绘制", "武器", "样式"), "图标", "名称")
                                SN(RF("透视", "敌人", "绘制", "武器", "Filter"), "过滤")
                                        SN(RF("透视", "敌人", "绘制", "武器", "过滤", "Active"), "手持")
                                        SN(RF("透视", "敌人", "绘制", "武器", "过滤", "Inventory"), "背包")
                                        SN(RF("透视", "敌人", "绘制", "武器", "过滤", "Nades"), "投掷物")
                                SN(RF("透视", "敌人", "绘制", "武器", "Color"), "颜色")
                                SN(RF("透视", "敌人", "绘制", "武器", "Important Color"), "重要信息颜色")
                SN(RF("透视", "敌人", "Chams"), "上色")
                        SN(RF("透视", "敌人", "上色", "Model Visible"), "可见模型")
                                SO(RF("透视", "敌人", "上色", "可见模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Model Occluded"), "被遮挡模型")
                                SO(RF("透视", "敌人", "上色", "被遮挡模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Model Glow"), "模型边缘发光")
                                SO(RF("透视", "敌人", "上色", "模型边缘发光"), "关闭", "开启")
                        SN(RF("透视", "敌人", "上色", "Attachments Visible"), "可见武器")
                                SO(RF("透视", "敌人", "上色", "可见武器"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Attachments Occluded"), "被遮挡武器")
                                SO(RF("透视", "敌人", "上色", "被遮挡武器"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Ragdoll Visible"), "可见尸体")
                                SO(RF("透视", "敌人", "上色", "可见尸体"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Ragdoll Occluded"), "被遮挡尸体")
                                SO(RF("透视", "敌人", "上色", "被遮挡尸体"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Backtrack Visible"), "可见回溯")
                                SO(RF("透视", "敌人", "上色", "可见回溯"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Backtrack Occluded"), "被遮挡回溯")
                                SO(RF("透视", "敌人", "上色", "被遮挡回溯"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Shot Visible"), "可见受击残影")
                                SO(RF("透视", "敌人", "上色", "可见受击残影"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "敌人", "上色", "Shot Occluded"), "被遮挡受击残影")
                                SO(RF("透视", "敌人", "上色", "被遮挡受击残影"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
        SN(RF("透视", "Team"), "队友")
                SN(RF("透视", "队友", "Overlay"), "绘制")
                        SN(RF("透视", "队友", "绘制", "Box"), "方框")
                                SN(RF("透视", "队友", "绘制", "方框", "Style"), "样式")
                                        SO(RF("透视", "队友", "绘制", "方框", "样式"), "粗线", "细线")
                                SN(RF("透视", "队友", "绘制", "方框", "Precision"), "精确模式")
                                SN(RF("透视", "队友", "绘制", "方框", "Color"), "颜色")
                        SN(RF("透视", "队友", "绘制", "Ammo"), "弹药")
                                SN(RF("透视", "队友", "绘制", "弹药", "Ammo Full Color"), "满弹药颜色")
                                SN(RF("透视", "队友", "绘制", "弹药", "Ammo Empty Color"), "空弹药颜色")
                        SN(RF("透视", "队友", "绘制", "Health"), "血量")
                                SN(RF("透视", "队友", "绘制", "血量", "Health Bar"), "血量条")
                                        SN(RF("透视", "队友", "绘制", "血量", "血量条", "Health Max Color"), "满血量颜色")
                                        SN(RF("透视", "队友", "绘制", "血量", "血量条", "Health Low Color"), "低血量颜色")
                                SN(RF("透视", "队友", "绘制", "血量", "Health Number"), "血量数值")
                        SN(RF("透视", "队友", "绘制", "Name"), "名字")
                                SN(RF("透视", "队友", "绘制", "名字", "Color"), "颜色")
                        SN(RF("透视", "队友", "绘制", "Skeleton"), "骨骼")
                                SN(RF("透视", "队友", "绘制", "骨骼", "Color"), "颜色")
                        SN(RF("透视", "队友", "绘制", "Armor"), "护甲")
                                SN(RF("透视", "队友", "绘制", "护甲", "Color"), "颜色")
                        SN(RF("透视", "队友", "绘制", "Money"), "金钱")
                                SN(RF("透视", "队友", "绘制", "金钱", "Color"), "颜色")
                        SN(RF("透视", "队友", "绘制", "Ping"), "延迟")
                                SN(RF("透视", "队友", "绘制", "延迟", "Color"), "颜色")
                        SN(RF("透视", "队友", "绘制", "Flags"), "状态")
                                SN(RF("透视", "队友", "绘制", "状态", "Defusing"), "拆弹中")
                                SN(RF("透视", "队友", "绘制", "状态", "Planting"), "安包中")
                                SN(RF("透视", "队友", "绘制", "状态", "Scoped"), "开镜中")
                                SN(RF("透视", "队友", "绘制", "状态", "Reloading"), "换弹中")
                                SN(RF("透视", "队友", "绘制", "状态", "Pin Pulled"), "已拉环")
                                SN(RF("透视", "队友", "绘制", "状态", "Flashed"), "被闪中")
                                SN(RF("透视", "队友", "绘制", "状态", "Has Defuser"), "有钳子")
                                SN(RF("透视", "队友", "绘制", "状态", "Has C4"), "带包")
                        SN(RF("透视", "队友", "绘制", "Barrel"), "视线")
                                SN(RF("透视", "队友", "绘制", "视线", "Start"), "起始渐变色")
                                SN(RF("透视", "队友", "绘制", "视线", "End"), "结束渐变色")
                        SN(RF("透视", "队友", "绘制", "Weapon"), "武器")
                                SN(RF("透视", "队友", "绘制", "武器", "Style"), "样式")
                                        SO(RF("透视", "队友", "绘制", "武器", "样式"), "图标", "名称")
                                SN(RF("透视", "队友", "绘制", "武器", "Filter"), "过滤")
                                        SN(RF("透视", "队友", "绘制", "武器", "过滤", "Active"), "手持")
                                        SN(RF("透视", "队友", "绘制", "武器", "过滤", "Inventory"), "背包")
                                        SN(RF("透视", "队友", "绘制", "武器", "过滤", "Nades"), "投掷物")
                                SN(RF("透视", "队友", "绘制", "武器", "Color"), "颜色")
                                SN(RF("透视", "队友", "绘制", "武器", "Important Color"), "重要信息颜色")
                SN(RF("透视", "队友", "Chams"), "上色")
                        SN(RF("透视", "队友", "上色", "Model Visible"), "可见模型")
                                SO(RF("透视", "队友", "上色", "可见模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "队友", "上色", "Model Occluded"), "被遮挡模型")
                                SO(RF("透视", "队友", "上色", "被遮挡模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "队友", "上色", "Model Glow"), "模型边缘发光")
                                SO(RF("透视", "队友", "上色", "模型边缘发光"), "关闭", "开启")
                        SN(RF("透视", "队友", "上色", "Attachments Visible"), "可见武器")
                                SO(RF("透视", "队友", "上色", "可见武器"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "队友", "上色", "Attachments Occluded"), "被遮挡武器")
                                SO(RF("透视", "队友", "上色", "被遮挡武器"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "队友", "上色", "Ragdoll Visible"), "可见尸体")
                                SO(RF("透视", "队友", "上色", "可见尸体"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "队友", "上色", "Ragdoll Occluded"), "被遮挡尸体")
                                SO(RF("透视", "队友", "上色", "被遮挡尸体"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
        SN(RF("透视", "Weapon"), "武器")
                SN(RF("透视", "武器", "Overlay"), "绘制")
                        SN(RF("透视", "武器", "绘制", "Box"), "方框")
                                SN(RF("透视", "武器", "绘制", "方框", "Style"), "样式")
                                        SO(RF("透视", "武器", "绘制", "方框", "样式"), "粗线", "细线")
                                SN(RF("透视", "武器", "绘制", "方框", "Precision"), "精确模式")
                                SN(RF("透视", "武器", "绘制", "方框", "Color"), "颜色")
                        SN(RF("透视", "武器", "绘制", "Ammo"), "弹药")
                                SN(RF("透视", "武器", "绘制", "弹药", "Ammo Full Color"), "满弹药颜色")
                                SN(RF("透视", "武器", "绘制", "弹药", "Ammo Empty Color"), "空弹药颜色")
                        SN(RF("透视", "武器", "绘制", "Name"), "名字")
                                SN(RF("透视", "武器", "绘制", "名字", "Style"), "样式")
                                        SO(RF("透视", "武器", "绘制", "名字", "样式"), "图标", "名称")
                                SN(RF("透视", "武器", "绘制", "名字", "Color"), "颜色")
                        SN(RF("透视", "武器", "绘制", "Nades"), "投掷物")
                                SN(RF("透视", "武器", "绘制", "投掷物", "Name"), "名称")
                                SN(RF("透视", "武器", "绘制", "投掷物", "Icon"), "图标")
                                SN(RF("透视", "武器", "绘制", "投掷物", "Detonate Timer"), "引爆计时器")
                        SN(RF("透视", "武器", "绘制", "C4 Timer"), "C4计时")
                        SN(RF("透视", "武器", "绘制", "Defuser"), "钳子")
                SN(RF("透视", "武器", "Chams"), "上色")
                        SN(RF("透视", "武器", "上色", "Model Visible"), "可见模型")
                                SO(RF("透视", "武器", "上色", "可见模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "武器", "上色", "Model Occluded"), "被遮挡模型")
                                SO(RF("透视", "武器", "上色", "被遮挡模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "武器", "上色", "Model Glow"), "模型边缘发光")
                                SO(RF("透视", "武器", "上色", "模型边缘发光"), "关闭", "开启")
        SN(RF("透视", "Local"), "自身")
                SN(RF("透视", "自身", "Chams"), "上色")
                        SN(RF("透视", "自身", "上色", "Model Visible"), "可见模型")
                                SO(RF("透视", "自身", "上色", "可见模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "自身", "上色", "Model Occluded"), "被遮挡模型")
                                SO(RF("透视", "自身", "上色", "被遮挡模型"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "自身", "上色", "Attachments Visible"), "可见武器(第三人称)")
                                SO(RF("透视", "自身", "上色", "可见武器(第三人称)"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "自身", "上色", "Attachments Occluded"), "被遮挡武器(第三人称)")
                                SO(RF("透视", "自身", "上色", "被遮挡武器(第三人称)"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "自身", "上色", "Weapon Visible"), "可见武器(第一人称)")
                                SO(RF("透视", "自身", "上色", "可见武器(第一人称)"), "关闭", "平面", "纹理", "发光", "塑料", "金属")
                        SN(RF("透视", "自身", "上色", "Arms Visible"), "可见手臂(第一人称)")
                                SO(RF("透视", "自身", "上色", "可见手臂(第一人称)"), "关闭", "平面", "纹理", "发光", "塑料", "金属")

    SN(RF("World"), "视觉")
        SN(RF("视觉", "Camera"), "相机")
                SN(RF("视觉", "相机", "Third Person Enable"), "第三人称开关")
                        SD(RF("视觉", "相机", "第三人称开关"), "开关第三人称视角")
                SN(RF("视觉", "相机", "Third Person Distance"), "第三人称距离")
                        SD(RF("视觉", "相机", "第三人称距离"), "调整视角距离")
                SN(RF("视觉", "相机", "View FOV"), "视野范围")
                        SD(RF("视觉", "相机", "视野范围"), "调整视野范围")
                SN(RF("视觉", "相机", "Viewmodel FOV"), "模型范围")
                        SD(RF("视觉", "相机", "模型范围"), "调整武器模型视野范围")
        SN(RF("视觉", "Ambience"), "环境")
                SN(RF("视觉", "环境", "Apply on Main Menu"), "主菜单生效")
                        SD(RF("视觉", "环境", "主菜单生效"), "颜色调整在主菜单也生效")
                SN(RF("视觉", "环境", "Weather"), "天气")
                        SO(RF("视觉", "环境", "天气"), "无", "雨天", "雪天", "余烬", "灰烬")
                        for i = 1, 4 do
                                SN(FCR(RF("视觉", "环境", "天气"), "Color Override"), "颜色")
                                        SD(FCR(RF("视觉", "环境", "天气"), "颜色"), "调整天气特效颜色")
                                SN(FCR(RF("视觉", "环境", "天气"), "Intensity"), "强度")
                                        SD(FCR(RF("视觉", "环境", "天气"), "强度"), "调整特效数量")

                        end

                        for i = 1, 3 do
                                SN(FCR(RF("视觉", "环境", "天气"), "Glow"), "边缘发光")
                                        SD(FCR(RF("视觉", "环境", "天气"), "边缘发光"), "特效边缘发光")
                        end

                        for i = 1, 2 do
                                SN(FCR(RF("视觉", "环境", "天气"), "Lightning"), "雷电")
                                        SD(FCR(RF("视觉", "环境", "天气"), "雷电"), "开关雷电和雷声")
                        end
                SN(RF("视觉", "环境", "Skybox"), "天空")
                        SD(RF("视觉", "环境", "天空"), "选择天空盒预设, 或使用自定义天空盒")
                SN(RF("视觉", "环境", "World Color"), "地图颜色")
                        SD(RF("视觉", "环境", "地图颜色"), "调整地图颜色")
                SN(RF("视觉", "环境", "Sky Color"), "天空颜色")
                        SD(RF("视觉", "环境", "天空颜色"), "调整天空颜色")
                SN(RF("视觉", "环境", "Clouds Color"), "云朵颜色")
                        SD(RF("视觉", "环境", "云朵颜色"), "调整云朵颜色")
                SN(RF("视觉", "环境", "Sun Color"), "太阳颜色")
                        SD(RF("视觉", "环境", "太阳颜色"), "调整太阳颜色")
                SN(RF("视觉", "环境", "Light Color"), "光颜色")
                        SD(RF("视觉", "环境", "光颜色"), "调整光颜色")
                SN(RF("视觉", "环境", "Explosion Color"), "爆炸颜色")
                        SD(RF("视觉", "环境", "爆炸颜色"), "调整爆炸特效颜色")
                SN(RF("视觉", "环境", "Fire Color"), "火焰颜色")
                        SD(RF("视觉", "环境", "火焰颜色"), "调整火焰特效颜色")
                SN(RF("视觉", "环境", "Muzzle Flash Color"), "枪口火光颜色")
                        SD(RF("视觉", "环境", "枪口火光颜色"), "调整枪口火光颜色")
                SN(RF("视觉", "环境", "Smoke Color"), "烟雾颜色")
                        SD(RF("视觉", "环境", "烟雾颜色"), "调整烟雾颜色")
                SN(RF("视觉", "环境", "Override Fog"), "雾气")
                        SD(RF("视觉", "环境", "雾气"), "调整雾效")
                        SN(FCR(RF("视觉", "环境", "雾气"), "Color"), "颜色")
                                SD(FCR(RF("视觉", "环境", "雾气"), "颜色"), "调整雾气颜色")
                        SN(FCR(RF("视觉", "环境", "雾气"), "Distance"), "能见距离")
                                SD(FCR(RF("视觉", "环境", "雾气"), "能见距离"), "调整雾气能见距离")
                        SN(FCR(RF("视觉", "环境", "雾气"), "Exponent"), "能见度")
                                SD(FCR(RF("视觉", "环境", "雾气"), "能见度"), "调整雾气能见度")
        SN(RF("视觉", "Extra"), "增强")
                SN(RF("视觉", "增强", "Radar"), "雷达")
                        SD(RF("视觉", "增强", "雷达"), "游戏地图显示敌人位置")
                SN(RF("视觉", "增强", "Visualize Aimbot"), "显示可击中部位")
                        SD(RF("视觉", "增强", "显示可击中部位"), "显示敌人可造成伤害的部位")
                SN(RF("视觉", "增强", "Sniper Crosshair"), "狙击枪准星")
                        SD(RF("视觉", "增强", "狙击枪准星"), "显示狙击枪准星")
                SN(RF("视觉", "增强", "Bullet Impacts"), "子弹落点")
                    SD(RF("视觉", "增强", "子弹落点"), "显示子弹命中的位置")
                    SN(FCR(RF("视觉", "增强", "子弹落点"), "Client Color"), "客户端颜色")
                        SD(FCR(RF("视觉", "增强", "子弹落点"), "客户端颜色"), "调整客户端子弹落点颜色")
                    SN(FCR(RF("视觉", "增强", "子弹落点"), "Server Color"), "服务器颜色")
                        SD(FCR(RF("视觉", "增强", "子弹落点"), "服务器颜色"), "调整服务器子弹落点颜色")
                    SN(FCR(RF("视觉", "增强", "子弹落点"), "Size"), "尺寸")
                        SD(FCR(RF("视觉", "增强", "子弹落点"), "尺寸"), "调整显示的子弹落点尺寸")
                    SN(FCR(RF("视觉", "增强", "子弹落点"), "Duration"), "持续时长")
                        SD(FCR(RF("视觉", "增强", "子弹落点"), "持续时长"), "调整子弹落点显示持续时长")
                SN(RF("视觉", "增强", "Crosshair Recoil"), "射击准度可视化模式")
                        SD(RF("视觉", "增强", "射击准度可视化模式"), "选择直观显示射击准度的模式")
                        SO(RF("视觉", "增强", "射击准度可视化模式"), "禁用", "线条", "渐变", "命中率线条")
                SN(RF("视觉", "增强", "Effects Removal"), "视觉元素移除")
                        SD(RF("视觉", "增强", "视觉元素移除"), "移除视觉元素")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Flash"), "闪光")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Smoke"), "烟雾")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Recoil"), "视觉后坐力")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Landing Bob"), "落地晃动")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Local Team ID"), "自身头顶ID")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Team ID"), "队友头顶ID")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Scope"), "瞄准镜放大")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Scope Overlay"), "瞄准镜虚化")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Legs"), "第一人称腿部")
                        SN(RF("视觉", "增强", "视觉元素移除", "No Sky"), "天空")
        SN(RF("视觉", "Helper"), "辅助")
                SN(RF("视觉", "辅助", "Wallbang Info"), "穿墙指示器")
                        SD(RF("视觉", "辅助", "穿墙指示器"), "显示穿墙信息")
                        SN(RF("视觉", "辅助", "穿墙指示器", "Damage"), "伤害")
                        SN(RF("视觉", "辅助", "穿墙指示器", "Circle"), "圆圈")
                        SN(RF("视觉", "辅助", "穿墙指示器", "Crosshair"), "准星")
                SN(RF("视觉", "辅助", "Out Of View"), "视野外指示器")
                        SD(RF("视觉", "辅助", "视野外指示器"), "显示视野外敌人方位")
                        SO(RF("视觉", "辅助", "视野外指示器"), "关闭", "箭头", "箭头+详细信息")
                SN(RF("视觉", "辅助", "Out Of View Scale"), "指示器距离")
                        SD(RF("视觉", "辅助", "指示器距离"), "调整指示器离准星的距离")
                SN(RF("视觉", "辅助", "Indicators"), "指示器")
                        SD(RF("视觉", "辅助", "指示器"), "显示状态")
                        SN(RF("视觉", "辅助", "指示器", "Double-Tap"), "双发速射")
                        SN(RF("视觉", "辅助", "指示器", "Anti Spread"), "扩散预测与无扩散")
                        SN(RF("视觉", "辅助", "指示器", "Min Damage"), "最低伤害")
                        SN(RF("视觉", "辅助", "指示器", "Secure Mode"), "安全模式")
                SN(RF("视觉", "辅助", "Inferno"), "显示燃烧弹范围")
                        SD(RF("视觉", "辅助", "显示燃烧弹范围"), "燃烧弹蔓延范围")
                        SN(RF("视觉", "辅助", "显示燃烧弹范围", "Local"), "自身")
                        SN(RF("视觉", "辅助", "显示燃烧弹范围", "Friendly"), "友军")
                        SN(RF("视觉", "辅助", "显示燃烧弹范围", "Enemy"), "敌人")
                SN(RF("视觉", "辅助", "Smoke"), "显示烟雾范围")
                        SD(RF("视觉", "辅助", "显示烟雾范围"), "显示烟雾蔓延范围")
                SN(RF("视觉", "辅助", "Grenade Tracer"), "显示手雷轨迹")
                        SD(RF("视觉", "辅助", "显示手雷轨迹"), "手雷空中轨迹")
                        SN(RF("视觉", "辅助", "显示手雷轨迹", "Local"), "自身")
                        SN(RF("视觉", "辅助", "显示手雷轨迹", "Friendly"), "友军")
                        SN(RF("视觉", "辅助", "显示手雷轨迹", "Enemy"), "敌人")
                        SN(RF("视觉", "辅助", "显示手雷轨迹", "Color Fade"), "颜色渐变")
                SN(RF("视觉", "辅助", "Grenade Warning"), "显示手雷警告")
                        SD(RF("视觉", "辅助", "显示手雷警告"), "手雷落点警告")
                        SN(RF("视觉", "辅助", "显示手雷警告", "Local"), "自身")
                        SN(RF("视觉", "辅助", "显示手雷警告", "Friendly"), "友军")
                        SN(RF("视觉", "辅助", "显示手雷警告", "Enemy"), "敌人")
                SN(RF("视觉", "辅助", "Hit Effects"), "显示命中特效")
                        SD(RF("视觉", "辅助", "显示命中特效"), "命中敌人时的特效")
                        SN(RF("视觉", "辅助", "显示命中特效", "Sound"), "声音")
                        SN(RF("视觉", "辅助", "显示命中特效", "Marker"), "标记")
                SN(RF("视觉", "辅助", "Damage Indicator"), "伤害指示器开关")
                        SD(RF("视觉", "辅助", "伤害指示器开关"), "命中后在敌人头顶显示伤害值")
                SN(RF("视觉", "辅助", "Kill Effect"), "击杀特效")
                        SD(RF("视觉", "辅助", "击杀特效"), "击杀敌人后的特效")
                        SO(RF("视觉", "辅助", "击杀特效"), "关闭", "汽化", "液化")
                                SN(FCR(RF("视觉", "辅助", "击杀特效"), "Primary Color"), "主要颜色")
                                SN(FCR(RF("视觉", "辅助", "击杀特效"), "Secondary Color"), "次要颜色")
                                SN(FCR(RF("视觉", "辅助", "击杀特效"), "Intensity"), "强度")
                                SN(FCR(RF("视觉", "辅助", "击杀特效"), "Dissolve"), "扩散")
                SN(RF("视觉", "辅助", "Bullet Tracers"), "显示子弹轨迹")
                        SD(RF("视觉", "辅助", "显示子弹轨迹"), "显示子弹飞行轨迹")
                        SN(RF("视觉", "辅助", "显示子弹轨迹", "Local"), "自身")
                        SN(RF("视觉", "辅助", "显示子弹轨迹", "Friendly"), "友军")
                        SN(RF("视觉", "辅助", "显示子弹轨迹", "Enemy"), "敌人")

    SN(RF("Inventory"), "库存")

        InvRenameMap = {
            ["Name"] = "名称",
            ["Seed"] = "种子",
            ["Wear"] = "磨损",
            ["StatTrak"] = "StatTrak 计数",
            ["Colors"] = "颜色",
            ["Extra Colors"] = "额外颜色"
        }

        function RenameInvChildren(parent)
            for child in parent:Children() do
                oldName = child:GetName()
                if InvRenameMap[oldName] then
                    SN(child, InvRenameMap[oldName])
                end
                RenameInvChildren(child)
            end
        end

        RenameInvChildren(RF("库存"))

    SN(RF("Miscellaneous"), "杂项")
        SN(RF("杂项", "Features"), "功能")
                SN(RF("杂项", "功能", "Secure Mode"), "安全模式")
                        SD(RF("杂项", "功能", "安全模式"), "限制部分功能, 降低封禁概率")
                        SO(RF("杂项", "功能", "安全模式"), "严格", "开启", "关闭")
                SN(RF("杂项", "功能", "Chat Spam"), "广告")
                        SD(RF("杂项", "功能", "广告"), "自动发送AW广告消息")
                SN(RF("杂项", "功能", "Auto-Accept Match"), "自动准备")
                        SD(RF("杂项", "功能", "自动准备"), "自动最后准备比赛")
                SN(RF("杂项", "功能", "Preserve Killfeed"), "保留击杀信息")
                        SD(RF("杂项", "功能", "保留击杀信息"), "不移除击杀信息")
                SN(RF("杂项", "功能", "Show Spectators"), "显示观战者")
                        SD(RF("杂项", "功能", "显示观战者"), "显示观战你的玩家")
                SN(RF("杂项", "功能", "Anti-OBS"), "反OBS")
                        SD(RF("杂项", "功能", "反OBS"), "使OBS录不到作弊画面, 只支持OBS游戏采集模式")
                SN(RF("杂项", "功能", "Show Watermark"), "显示水印")
                        SD(RF("杂项", "功能", "显示水印"), "右上角显示水印")
                SN(RF("杂项", "功能", "Quick Plant"), "快速下包")
                        SD(RF("杂项", "功能", "快速下包"), "快速切到C4")
                SN(RF("杂项", "功能", "Straight Throw"), "投掷偏移修正")
                        SD(RF("杂项", "功能", "投掷偏移修正"), "修正移动时投掷偏移")
                SN(RF("杂项", "功能", "Log"), "日志")
                        SD(RF("杂项", "功能", "日志"), "左上角显示日志信息")
                        SN(RF("杂项", "功能", "日志", "Console"), "控制台")
                        SN(RF("杂项", "功能", "日志", "Purchases"), "购买")
                        SN(RF("杂项", "功能", "日志", "Damage"), "伤害")
        SN(RF("杂项", "Movement"), "移动")
                SN(RF("杂项", "移动", "Auto Strafe"), "空中加速")
                        SD(RF("杂项", "移动", "空中加速"), "滞空时增加移速和灵活性")
                                SN(FCR(RF("杂项", "移动", "空中加速"), "Speed Boost"), "加速增幅")
                                        SD(FCR(RF("杂项", "移动", "空中加速"), "加速增幅"), "调整空中加速的增幅")
                                SN(FCR(RF("杂项", "移动", "空中加速"), "Air Turn Speed"), "转向速度增幅")
                                        SD(FCR(RF("杂项", "移动", "空中加速"), "转向速度增幅"), "调整空中转向的速度增幅")
                SN(RF("杂项", "移动", "Auto Jump"), "自动连跳")
                        SD(RF("杂项", "移动", "自动连跳"), "选择自动连跳的模式")
                        SO(RF("杂项", "移动", "自动连跳"), "关闭", "完美", "合法")
                SN(RF("杂项", "移动", "Jump Bug"), "跳跃漏洞")
                        SD(RF("杂项", "移动", "跳跃漏洞"), "选择阻止落地惩罚的时机")
                        SO(RF("杂项", "移动", "跳跃漏洞"), "关闭", "常开", "坠落受伤时")
                SN(RF("杂项", "移动", "Edge Jump"), "边缘跳跃")
                        SD(RF("杂项", "移动", "边缘跳跃"), "按住热键时走到边缘自动跳跃")
                SN(RF("杂项", "移动", "Slow Walk Key"), "慢走热键")
                        SD(RF("杂项", "移动", "慢走热键"), "按住设定的热键时慢走生效")
                SN(RF("杂项", "移动", "Slow Walk Speed"), "慢走速度")
                        SD(RF("杂项", "移动", "慢走速度"), "按住热键时按设定百分比调整移速")
                SN(RF("杂项", "移动", "Fast Ladder"), "快速爬梯")
                        SD(RF("杂项", "移动", "快速爬梯"), "加快爬梯速度, 与\"暴力/加速精度恢复\"冲突")
                SN(RF("杂项", "移动", "Quick Stop"), "快速急停")
                        SD(RF("杂项", "移动", "快速急停"), "松开移动键时快速急停")

    SN(RF("Lua Scripts"), "Lua脚本")
        SN(RF("Lua脚本", "Local"), "本地")
                SN(FCR(RF("Lua脚本", "本地"), "Create"), "创建")
        SN(RF("Lua脚本", "Security"), "安全")
                SN(RF("Lua脚本", "安全", "Allow scripts to edit lua files"), "允许脚本编辑lua文件")
                        SD(RF("Lua脚本", "安全", "允许脚本编辑lua文件"), "允许修改其他脚本文件")
                SN(RF("Lua脚本", "安全", "Allow scripts to edit cfg files"), "允许脚本编辑cfg文件")
                        SD(RF("Lua脚本", "安全", "允许脚本编辑cfg文件"), "允许修改本地参数文件")
                SN(RF("Lua脚本", "安全", "Allow internet connections"), "允许网络连接")
                        SD(RF("Lua脚本", "安全", "允许网络连接"), "会泄露IP地址")
                SN(RF("Lua脚本", "安全", "Allow game scripting"), "允许游戏脚本")
                        SD(RF("Lua脚本", "安全", "允许游戏脚本"), "可被滥用于通过 Steam API 编写恶意代码")
                SN(RF("Lua脚本", "安全", "Allow insecure FFI"), "允许不安全的FFI")
                        SD(RF("Lua脚本", "安全", "允许不安全的FFI"), "可被滥用于恶意软件或恶意脚本")
                SN(RF("Lua脚本", "安全", "Save Lua Permissions"), "保存Lua权限")
                        SD(RF("Lua脚本", "安全", "保存Lua权限"), "保存Lua权限设置")
        SN(RF("Lua脚本", "Other"), "其它")
                SN(RF("Lua脚本", "其它", "Load With Configurations"), "随参数加载")
                        SD(RF("Lua脚本", "其它", "随参数加载"), "开启后在脚本加载时保存参数, 加载参数时自动加载脚本")

    NewPrint("版本:" .. Space .. UpdateInfo)

    if Notice ~= "" then
        NewPrint("公告:" .. Enter .. Tab .. Notice)
    end

    NewPrint("汉化状态下保存的参数必须先汉化再加载, 分发时也需要带汉化脚本(未汉化加载参数不完整)")
    NewPrint("汉化脚本有可能跟包含\"gui.Reference\"的其它脚本冲突导致游戏崩溃, 请谨慎加载, 崩溃问题需额外适配")

    gui.SetValue("lua.savecfg", true)

    file.Write("CN.txt", DumpGUI())
end

ScriptName = GetScriptName()

TargetName = "!汉化.lua"

if ScriptName ~= TargetName then
    CurrentScript = file.Read(ScriptName)
    file.Write(TargetName, CurrentScript)
    file.Delete(ScriptName)
    NewPrint("脚本已重命名为:" .. Space .. TargetName .. Space .. "(使用感叹号是为了优先加载)")
    NewPrint("请刷新脚本列表后手动重载")
    return
end

function HasValidBoundaries(data)

    local cleanedData = data:gsub("[\n\r\t ]", "")
    local startMarker = "--<START>"
    local endMarker = "--<END>"

    return cleanedData:sub(1, #startMarker) == startMarker
        and cleanedData:sub(-#endMarker) == endMarker

end

function FetchURL(urlOrLines, path)

    if path then
        for _, line in ipairs(urlOrLines) do
            local requestURL = line .. path
            local fetchData = http.Get(requestURL)

            if fetchData then

                if HasValidBoundaries(fetchData) then
                    return fetchData
                else
                    NewPrint("完整性检查未通过: " .. requestURL)
                    return false
                end
            else 
                --NewPrint("请求失败: " .. requestURL)
            end

        end

        NewPrint("所有线路均请求失败")
        return false
    end

    local fetchData = http.Get(urlOrLines)

    if fetchData then
        
        if HasValidBoundaries(fetchData) then
            return fetchData
        else
            NewPrint("完整性检查未通过: " .. urlOrLines)
            return false
        end
    else
        NewPrint("请求失败: " .. urlOrLines)
        return false
    end
end

function CompareWithOnline(localText, urlOrLines, path)
    remote = FetchURL(urlOrLines, path)

    if not remote then
        return "Skip"
    end

    cleanLocal = localText:gsub("[\n\r\t ]", "")
    cleanRemote = remote:gsub("[\n\r\t ]", "")
    
    if cleanRemote ~= cleanLocal then
        return false
    end
end

function ValidateOnline()

    localScript = file.Read(ScriptName)

    LuaResult = CompareWithOnline(localScript, Lines, LuaCheckPath)

    if LuaResult == "Skip" then
        return false
    elseif LuaResult == false then

        NewPrint("脚本更新")

        LuaData = FetchURL(Lines, LuaCheckPath)

        if not LuaData then
            return false
        end
            NewPrint("脚本重载")
            file.Write(ScriptName, LuaData)
            LoadScript(ScriptName)

    end

    UpdateResult = CompareWithOnline(DumpOutput, Lines, UpdateCheckPath)

    if UpdateResult == "Skip" then
        return false
    elseif UpdateResult == false then

        NewPrint("更新检查未通过")
        NewPrint("若是AimWare更新, 请等待汉化更新, 催更请发送电子邮件至 update@xiaoyecloud.asia (仅限催更), 论坛发布页不常看")
        NewPrint("也可能是在此之前加载的其它脚本导致, 影响检查结果的脚本通常包含\"gui.Reference\"")

        UpdateData = FetchURL(Lines, UpdateCheckPath)

        file.Write("EN.txt", DumpOutput)

        if UpdateData then
            file.Write("EN_Old.txt", UpdateData)
        end

        return false
    end

    return true

end

function CheckTranslated()
    for i = 1, #DumpOutput do
        byteVal = string.byte(DumpOutput, i)
        if byteVal > 127 then
            return true
        end
    end
    return false
end

if not CheckTranslated() and ValidateOnline() then
    TranslateToChinese()
else
    NewPrint("汉化已阻止")
end
--<END>