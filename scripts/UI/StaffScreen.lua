-- ============================================================================
-- 员工管理界面: 查看已雇佣、招聘新员工
-- Phase 2: 完整 MVP
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")
local Comp = require("UI.Components")

local Staff = {}

--- 构建员工管理界面
---@param state table gameState
---@param router table Router
---@return Widget
function Staff.build(state, router)
    local hiredSet = {}
    for _, id in ipairs(state.hiredStaff) do
        hiredSet[id] = true
    end

    local scrollContent = {}

    -- ========== 已雇佣员工 ==========
    if #state.hiredStaff > 0 then
        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = 16, gap = 8,
            children = {
                Comp.SectionTitle("当前团队", "👥"),
            }
        })
        for _, staffId in ipairs(state.hiredStaff) do
            local def = Data.staffDefs[staffId]
            if def then
                local roleName = Data.roleNames[def.role] or def.role
                local rarityName = Data.rarityNames[def.rarity] or "普通"
                local rarityColor = Data.rarityColors[def.rarity] or Theme.colors.textLight

                local skillTexts = {}
                for _, sk in ipairs(def.skills) do
                    table.insert(skillTexts, sk.name .. ": " .. sk.desc)
                end

                table.insert(scrollContent, UI.Panel {
                    width = "100%", padding = { 0, 16, 0, 16 },
                    children = {
                        UI.Panel {
                            width = "100%", padding = 14,
                            backgroundColor = Theme.colors.bgCard,
                            borderRadius = Theme.radius.md,
                            borderWidth = 1, borderColor = rarityColor,
                            gap = 4,
                            children = {
                                UI.Panel {
                                    flexDirection = "row", alignItems = "center",
                                    justifyContent = "space-between",
                                    children = {
                                        UI.Label {
                                            text = def.emoji .. " " .. def.name,
                                            fontSize = Theme.fontSize.heading,
                                            fontColor = Theme.colors.textDark,
                                        },
                                        Comp.Badge(rarityName .. " · " .. roleName, rarityColor),
                                    }
                                },
                                UI.Label {
                                    text = def.desc,
                                    fontSize = Theme.fontSize.small,
                                    fontColor = Theme.colors.textBody,
                                },
                                UI.Label {
                                    text = "技能: " .. table.concat(skillTexts, " | "),
                                    fontSize = Theme.fontSize.small,
                                    fontColor = Theme.colors.primary,
                                },
                                -- 属性条(进度条)
                                UI.Panel {
                                    width = "100%", gap = 4, marginTop = 4,
                                    children = {
                                        Comp.ProgressBar({ label = "🔧 技术", value = def.stats.skill / 10, text = tostring(def.stats.skill), color = Theme.colors.primary, height = 6 }),
                                        Comp.ProgressBar({ label = "⚡ 速度", value = def.stats.speed / 10, text = tostring(def.stats.speed), color = Theme.colors.gold, height = 6 }),
                                        Comp.ProgressBar({ label = "💪 体力", value = def.stats.stamina / 10, text = tostring(def.stats.stamina), color = Theme.colors.success, height = 6 }),
                                        Comp.ProgressBar({ label = "💕 亲和", value = def.stats.charm / 10, text = tostring(def.stats.charm), color = Theme.colors.accent, height = 6 }),
                                    }
                                },
                            }
                        },
                    }
                })
            end
        end
    else
        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = 16, alignItems = "center", gap = 8,
            children = {
                UI.Label { text = "👥", fontSize = 36 },
                UI.Label {
                    text = "还没有员工，从下方招聘吧！",
                    fontSize = Theme.fontSize.body, fontColor = Theme.colors.textLight,
                },
            }
        })
    end

    -- ========== 可招聘员工 ==========
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 16, 16, 8, 16 },
        children = { Comp.SectionTitle("可招聘", "🔍") },
    })

    for _, staffId in ipairs(Data.staffOrder) do
        if not hiredSet[staffId] then
            local def = Data.staffDefs[staffId]
            if def then
                local roleName = Data.roleNames[def.role] or def.role
                local rarityName = Data.rarityNames[def.rarity] or "普通"
                local rarityColor = Data.rarityColors[def.rarity] or Theme.colors.textLight
                local canAfford = state.cash >= def.hireCost

                local skillTexts = {}
                for _, sk in ipairs(def.skills) do
                    table.insert(skillTexts, sk.name .. ": " .. sk.desc)
                end

                table.insert(scrollContent, UI.Panel {
                    width = "100%", padding = { 0, 16, 8, 16 },
                    children = {
                        UI.Panel {
                            width = "100%", padding = 14,
                            backgroundColor = Theme.colors.bgCard,
                            borderRadius = Theme.radius.md,
                            borderWidth = 1, borderColor = Theme.colors.border,
                            gap = 6,
                            children = {
                                UI.Panel {
                                    flexDirection = "row", alignItems = "center",
                                    justifyContent = "space-between",
                                    children = {
                                        UI.Label {
                                            text = def.emoji .. " " .. def.name,
                                            fontSize = Theme.fontSize.heading,
                                            fontColor = Theme.colors.textDark,
                                        },
                                        Comp.Badge(rarityName .. " · " .. roleName, rarityColor),
                                    }
                                },
                                UI.Label {
                                    text = def.desc,
                                    fontSize = Theme.fontSize.small,
                                    fontColor = Theme.colors.textBody,
                                },
                                UI.Label {
                                    text = "技能: " .. table.concat(skillTexts, " | "),
                                    fontSize = Theme.fontSize.small,
                                    fontColor = Theme.colors.primary,
                                },
                                UI.Button {
                                    text = canAfford
                                        and ("💰 招聘 ¥" .. def.hireCost)
                                        or ("💰 招聘 ¥" .. def.hireCost .. " (资金不足)"),
                                    variant = canAfford and "primary" or "text",
                                    width = "100%",
                                    fontSize = Theme.fontSize.body,
                                    disabled = not canAfford,
                                    onClick = function(self)
                                        if state.cash >= def.hireCost then
                                            state.cash = state.cash - def.hireCost
                                            table.insert(state.hiredStaff, staffId)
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
            Comp.TitleBar("👥 员工管理", function() router.navigate("prepare") end),
            sv,
        }
    }
end

return Staff
