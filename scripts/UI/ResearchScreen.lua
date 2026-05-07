-- ============================================================================
-- 研发界面: 灵感 + 食材 → 解锁新菜
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")
local Comp = require("UI.Components")

local Research = {}

--- 构建研发界面 UI 树
---@param state table gameState
---@param router table Router
---@return Widget
function Research.build(state, router)
    local scrollContent = {}

    -- 灵感信息栏
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = 16,
        children = {
            UI.Panel {
                width = "100%", padding = 16,
                backgroundColor = Theme.colors.parchment,
                borderRadius = Theme.radius.md,
                borderWidth = 1, borderColor = Theme.colors.borderGold,
                flexDirection = "row", alignItems = "center", gap = 12,
                children = {
                    UI.Label { text = "💡", fontSize = 32 },
                    UI.Panel {
                        gap = 2,
                        children = {
                            UI.Label {
                                text = "当前灵感: " .. (state.inspiration or 0),
                                fontSize = Theme.fontSize.heading,
                                fontColor = Theme.colors.primaryDark,
                            },
                            UI.Label {
                                text = "灵感来源: 服务顾客(好评+3, 普通+1)、事件奖励",
                                fontSize = Theme.fontSize.tiny,
                                fontColor = Theme.colors.textLight,
                            },
                        }
                    },
                }
            },
        }
    })

    -- 研发配方列表
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 0, 16 },
        children = { Comp.SectionTitle("可研发菜品", "🔬") },
    })

    for _, recipe in ipairs(Data.researchRecipes) do
        local resultItem = Data.menuItems[recipe.resultItem]
        if not resultItem then goto continue end

        local alreadyResearched = state.researchedItems and state.researchedItems[recipe.resultItem]
        local dayOk = state.day >= recipe.requireDay
        local inspOk = (state.inspiration or 0) >= recipe.inspirationCost

        -- 检查食材是否足够
        local ingOk = true
        local ingParts = {}
        for _, ing in ipairs(recipe.ingredients) do
            local ingDef = Data.ingredients[ing.id]
            if ingDef then
                local have = state.inventory[ing.id] or 0
                local enough = have >= ing.qty
                if not enough then ingOk = false end
                local mark = enough and "" or " ⚠️"
                table.insert(ingParts, ingDef.name .. "×" .. ing.qty .. "(有" .. have .. ")" .. mark)
            end
        end

        local canResearch = dayOk and inspOk and ingOk and not alreadyResearched

        local cardChildren = {}

        -- 标题行
        table.insert(cardChildren, UI.Panel {
            flexDirection = "row", justifyContent = "space-between", alignItems = "center",
            children = {
                UI.Panel {
                    flexDirection = "row", alignItems = "center", gap = 6,
                    children = {
                        Comp.FoodIcon(recipe.resultItem, 56),
                        UI.Label {
                            text = recipe.name,
                            fontSize = Theme.fontSize.heading,
                            fontColor = alreadyResearched and Theme.colors.textLight or Theme.colors.textDark,
                        },
                    }
                },
                Comp.Badge(
                    alreadyResearched and "\xe2\x9c\x85 \xe5\xb7\xb2\xe7\xa0\x94\xe5\x8f\x91" or (dayOk and "\xe5\x8f\xaf\xe7\xa0\x94\xe5\x8f\x91" or "\xf0\x9f\x94\x92 \xe7\xac\xac" .. recipe.requireDay .. "\xe5\xa4\xa9"),
                    alreadyResearched and Theme.colors.primaryLight or (dayOk and Theme.colors.goldLight or Theme.colors.parchment),
                    alreadyResearched and Theme.colors.success or (dayOk and Theme.colors.goldDark or Theme.colors.textLight)
                ),
            }
        })

        -- 描述
        table.insert(cardChildren, UI.Label {
            text = recipe.desc,
            fontSize = Theme.fontSize.small,
            fontColor = Theme.colors.textBody,
        })

        if not alreadyResearched and dayOk then
            -- 灵感进度
            table.insert(cardChildren, Comp.ProgressBar({
                label = "\xf0\x9f\x92\xa1 \xe7\x81\xb5\xe6\x84\x9f",
                value = math.min(1, (state.inspiration or 0) / recipe.inspirationCost),
                text = (state.inspiration or 0) .. "/" .. recipe.inspirationCost,
                color = inspOk and Theme.colors.success or Theme.colors.danger,
                height = 6,
            }))
            table.insert(cardChildren, UI.Label {
                text = "🧂 食材: " .. table.concat(ingParts, ", "),
                fontSize = Theme.fontSize.tiny,
                fontColor = ingOk and Theme.colors.success or Theme.colors.warning,
            })

            -- 研发按钮
            table.insert(cardChildren, UI.Button {
                text = canResearch and "🔬 开始研发" or "条件不足",
                variant = canResearch and "primary" or "text",
                disabled = not canResearch,
                fontSize = Theme.fontSize.body,
                onClick = function(self)
                    if not canResearch then return end
                    -- 消耗灵感
                    state.inspiration = state.inspiration - recipe.inspirationCost
                    -- 消耗食材
                    for _, ing in ipairs(recipe.ingredients) do
                        state.inventory[ing.id] = (state.inventory[ing.id] or 0) - ing.qty
                    end
                    -- 标记已研发
                    state.researchedItems[recipe.resultItem] = true
                    -- 同时加入图鉴
                    state.discoveredItems[recipe.resultItem] = true
                    router.refresh()
                end,
            })
        end

        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = { 0, 16, 8, 16 },
            children = {
                UI.Panel {
                    width = "100%", padding = 16,
                    backgroundColor = alreadyResearched and Theme.colors.parchment or Theme.colors.bgCard,
                    borderRadius = Theme.radius.md,
                    borderWidth = 1,
                    borderColor = alreadyResearched and Theme.colors.divider or Theme.colors.border,
                    gap = 6,
                    children = cardChildren,
                },
            }
        })

        ::continue::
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
            Comp.TitleBar("🔬 菜品研发", function() router.navigate("prepare") end),
            sv,
        }
    }
end

return Research
