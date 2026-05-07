-- ============================================================================
-- 设施管理界面: 购买/升级设施
-- Phase 2: 完整 MVP
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")
local Comp = require("UI.Components")

local Facility = {}

--- 构建设施管理界面
---@param state table gameState
---@param router table Router
---@return Widget
function Facility.build(state, router)
    local scrollContent = {}

    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 16, 16, 8, 16 },
        children = {
            UI.Panel {
                width = "100%", padding = 12,
                backgroundColor = Theme.colors.parchment,
                borderRadius = Theme.radius.sm,
                borderWidth = 1, borderColor = Theme.colors.border,
                children = {
                    UI.Label {
                        text = "💡 设施可提升出品效率和顾客满意度。部分菜品需要特定设施才能解锁。",
                        fontSize = Theme.fontSize.small,
                        fontColor = Theme.colors.textBody,
                    },
                }
            },
        }
    })

    for _, facId in ipairs(Data.facilityOrder) do
        local def = Data.facilityDefs[facId]
        if def then
            local currentLevel = state.facilities[facId] or 0
            local maxed = currentLevel >= def.maxLevel
            local upgradeCost = Data.facilityUpgradeCost(facId, currentLevel)
            local canAfford = state.cash >= upgradeCost
            local isNew = currentLevel == 0

            local actionText
            if maxed then
                actionText = "已满级"
            elseif isNew then
                actionText = "🔨 购买 ¥" .. upgradeCost
            else
                actionText = "⬆️ 升级到 Lv." .. (currentLevel + 1) .. " ¥" .. upgradeCost
            end

            local levelText
            if currentLevel == 0 then
                levelText = "未购买"
            else
                levelText = "Lv." .. currentLevel .. "/" .. def.maxLevel
            end

            local levelColor = currentLevel > 0 and Theme.colors.success or Theme.colors.textLight

            table.insert(scrollContent, UI.Panel {
                width = "100%", padding = { 0, 16, 8, 16 },
                children = {
                    UI.Panel {
                        width = "100%", padding = 14,
                        backgroundColor = Theme.colors.bgCard,
                        borderRadius = Theme.radius.md,
                        borderWidth = 1,
                        borderColor = currentLevel > 0 and Theme.colors.primary or Theme.colors.border,
                        gap = 6,
                        children = {
                            -- 名称行
                            UI.Panel {
                                flexDirection = "row", justifyContent = "space-between",
                                alignItems = "center",
                                children = {
                                    UI.Label {
                                        text = def.emoji .. " " .. def.name,
                                        fontSize = Theme.fontSize.heading,
                                        fontColor = Theme.colors.textDark,
                                    },
                                    Comp.Badge(
                                        levelText,
                                        currentLevel > 0 and Theme.colors.primaryLight or Theme.colors.parchment,
                                        levelColor
                                    ),
                                }
                            },
                            -- 等级进度
                            Comp.ProgressBar({
                                label = "等级进度",
                                value = currentLevel / def.maxLevel,
                                text = currentLevel .. "/" .. def.maxLevel,
                                color = maxed and Theme.colors.gold or Theme.colors.primary,
                                height = 6,
                            }),
                            -- 描述
                            UI.Label {
                                text = def.desc,
                                fontSize = Theme.fontSize.small,
                                fontColor = Theme.colors.textBody,
                            },
                            -- 效果
                            UI.Label {
                                text = "效果: " .. def.effect,
                                fontSize = Theme.fontSize.small,
                                fontColor = Theme.colors.primary,
                            },
                            -- 类型
                            UI.Label {
                                text = "类型: " .. def.type,
                                fontSize = Theme.fontSize.tiny,
                                fontColor = Theme.colors.textLight,
                            },
                            -- 操作按钮
                            UI.Button {
                                text = actionText,
                                variant = (not maxed and canAfford) and "primary" or "text",
                                width = "100%",
                                fontSize = Theme.fontSize.body,
                                disabled = maxed or not canAfford,
                                onClick = function(self)
                                    if not maxed and state.cash >= upgradeCost then
                                        state.cash = state.cash - upgradeCost
                                        state.facilities[facId] = currentLevel + 1
                                        router.refresh()
                                    end
                                end,
                            },
                        }
                    },
                }
            })
        end
    end

    local sv = UI.ScrollView {
        flex = 1, width = "100%",
        children = scrollContent,
    }
    router.setScrollView(sv)

    return UI.Panel {
        width = "100%", height = "100%",
        backgroundColor = Theme.colors.bgMain,
        children = {
            Comp.ResourceBar(state),
            Comp.TitleBar("🏗️ 设施管理", function() router.navigate("prepare") end),
            sv,
        }
    }
end

return Facility
