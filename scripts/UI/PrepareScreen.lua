-- ============================================================================
-- 备料界面: 采购食材、事件处理、导航到员工/设施
-- Phase 3: 天气显示 + 章节引导
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")
local Comp = require("UI.Components")
local GameState = require("Game.GameState")
local DaySim = require("Game.DaySimulation")

local Prepare = {}

--- 构建备料界面 UI 树
---@param state table gameState
---@param router table Router
---@return Widget
function Prepare.build(state, router)
    -- 天气滚动(每日一次，在事件滚动之前)
    if not state.todayWeather then
        state.todayWeather = Data.rollWeather()
    end

    -- 事件滚动(每日一次)
    if not state.eventRolled then
        state.eventRolled = true
        -- 先计算食材损耗
        DaySim.applySpoilage(state)
        -- 再滚动事件
        local evt = DaySim.rollTodayEvent(state)
        if evt then
            state.todayEvent = evt
            state.eventResolved = false
            state.eventFeedback = nil
        end
    end

    -- 章节引导检测
    local showChapterIntro = false
    local currentChapterDef = nil
    for _, ch in ipairs(Data.chapters) do
        if ch.order == state.currentChapter then
            currentChapterDef = ch
            break
        end
    end
    if currentChapterDef and not state.chapterIntroShown[state.currentChapter] then
        showChapterIntro = true
    end

    -- 采购折扣
    local discount = DaySim.getPurchaseDiscount(state)

    -- 获取已解锁的菜品ID集合
    local unlockedIds = Data.getUnlockedMenuItems(state.day, state.facilities)
    local unlockedSet = {}
    for _, id in ipairs(unlockedIds) do unlockedSet[id] = true end

    -- 食材行
    local ingredientRows = {}
    for _, ingId in ipairs(Data.ingredientOrder) do
        local currentQty = state.inventory[ingId] or 0
        table.insert(ingredientRows, Comp.IngredientRow(
            ingId, currentQty, state.cash,
            function(id, qty)
                local ing = Data.ingredients[id]
                local unitCost = math.max(1, math.floor(ing.cost * (1 - discount)))
                local cost = unitCost * qty
                if state.cash >= cost then
                    state.cash = state.cash - cost
                    state.inventory[id] = (state.inventory[id] or 0) + qty
                    state.todayExpense = state.todayExpense + cost
                    router.refresh()
                end
            end,
            discount
        ))
    end

    -- 菜单预览(仅已解锁)
    local menuPreview = {}
    for _, itemId in ipairs(unlockedIds) do
        local item = Data.menuItems[itemId]
        if item then
            local canMake = Data.canMake(itemId, state.inventory)
            local recipe = Data.recipes[itemId]
            local parts = {}
            if recipe then
                for _, r in ipairs(recipe) do
                    local ing = Data.ingredients[r.id]
                    if ing then
                        local have = state.inventory[r.id] or 0
                        local mark = have >= r.qty and "" or "⚠️"
                        table.insert(parts, ing.name .. "×" .. r.qty .. mark)
                    end
                end
            end
            table.insert(menuPreview, UI.Panel {
                width = "100%",
                flexDirection = "row", alignItems = "center",
                padding = { 6, 10 },
                backgroundColor = canMake and { 230, 242, 228, 255 } or { 250, 238, 232, 255 },
                borderRadius = Theme.radius.sm,
                marginBottom = 4, gap = 6,
                children = {
                    Comp.FoodIcon(itemId, 56),
                    UI.Label {
                        text = item.name,
                        fontSize = Theme.fontSize.body,
                        fontColor = canMake and Theme.colors.textDark or Theme.colors.textLight,
                        width = 75,
                    },
                    UI.Label { text = "\xc2\xa5" .. item.price, fontSize = Theme.fontSize.small, fontColor = Theme.colors.gold, width = 35 },
                    UI.Label { text = table.concat(parts, "+"), fontSize = Theme.fontSize.tiny, fontColor = Theme.colors.textLight, flex = 1, flexShrink = 1 },
                    Comp.Badge(
                        canMake and "\xe5\x8f\xaf\xe5\x81\x9a" or "\xe7\xbc\xba\xe6\x96\x99",
                        canMake and Theme.colors.success or Theme.colors.danger
                    ),
                }
            })
        end
    end

    -- 构建可滚动内容(避免 table.unpack 陷阱)
    local scrollContent = {}

    -- 天气信息卡片（竹绿淡底）
    if state.todayWeather then
        local w = state.todayWeather
        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = { 8, 16 },
            children = {
                UI.Panel {
                    width = "100%", padding = 12,
                    backgroundColor = { 228, 240, 228, 255 },
                    borderRadius = Theme.radius.sm,
                    borderWidth = 1, borderColor = Theme.colors.primaryLight,
                    flexDirection = "row", alignItems = "center", gap = 10,
                    children = {
                        UI.Label { text = w.emoji, fontSize = 28 },
                        UI.Panel { flex = 1, gap = 2, children = {
                            UI.Label {
                                text = "今日天气：" .. w.name,
                                fontSize = Theme.fontSize.body,
                                fontColor = Theme.colors.textDark,
                            },
                            UI.Label {
                                text = w.desc,
                                fontSize = Theme.fontSize.small,
                                fontColor = Theme.colors.textLight,
                            },
                        }},
                        UI.Panel { gap = 4, alignItems = "flex-end", children = {
                            Comp.Badge(
                                "客流×" .. string.format("%.1f", w.flowMult),
                                w.flowMult >= 1.0 and Theme.colors.success or Theme.colors.danger
                            ),
                            Comp.Badge(
                                "耐心" .. (w.patienceMod >= 0 and "+" or "") .. w.patienceMod,
                                w.patienceMod >= 0 and Theme.colors.success or Theme.colors.danger
                            ),
                        }},
                    }
                },
            }
        })
    end

    -- 事件区域(如果是 prepare 阶段事件)
    if state.todayEvent and state.todayEvent.phase == "prepare" then
        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = 16,
            children = {
                Comp.EventCard(
                    state.todayEvent,
                    function(choice)
                        DaySim.applyEventChoice(state, choice)
                        router.refresh()
                    end,
                    state.eventResolved,
                    state.eventFeedback
                ),
            }
        })
    end

    -- 损耗提示(如果有损耗)
    if state.todaySpoilTotal and state.todaySpoilTotal > 0 then
        local spoilParts = {}
        for ingId, qty in pairs(state.todaySpoilage or {}) do
            local ing = Data.ingredients[ingId]
            if ing then
                table.insert(spoilParts, ing.name .. "×" .. qty)
            end
        end
        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = 16,
            children = {
                UI.Panel {
                    width = "100%", padding = 12,
                    backgroundColor = { 252, 235, 232, 255 },
                    borderRadius = Theme.radius.sm,
                    borderWidth = 1, borderColor = Theme.colors.danger,
                    gap = 4,
                    children = {
                        UI.Label {
                            text = "📉 隔夜损耗提醒",
                            fontSize = Theme.fontSize.body,
                            fontColor = Theme.colors.danger,
                        },
                        UI.Label {
                            text = table.concat(spoilParts, "、") .. " 已变质（约¥" .. state.todaySpoilTotal .. "）",
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.colors.textBody,
                        },
                        UI.Label {
                            text = "💡 升级冷柜可减少损耗",
                            fontSize = Theme.fontSize.tiny,
                            fontColor = Theme.colors.textLight,
                        },
                    }
                },
            }
        })
    end

    -- 提示 + 食材采购（羊皮纸底 + 金色边）
    local ingredientSection = {
        UI.Panel {
            width = "100%", padding = 12,
            backgroundColor = Theme.colors.parchment,
            borderRadius = Theme.radius.sm,
            borderWidth = 1, borderColor = Theme.colors.border,
            children = {
                UI.Label {
                    text = "💡 采购食材后点击「开始营业」。食材不足会影响出餐。",
                    fontSize = Theme.fontSize.small,
                    fontColor = Theme.colors.textBody,
                },
            }
        },
        Comp.SectionTitle("食材采购", "🛒"),
    }
    for _, row in ipairs(ingredientRows) do
        table.insert(ingredientSection, row)
    end
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = 16, gap = 8,
        children = ingredientSection,
    })

    -- 分隔线
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 0, 16 },
        children = { Comp.Divider("bamboo") },
    })

    -- 菜单预览
    local menuSection = { Comp.SectionTitle("今日可出菜品 (" .. #unlockedIds .. "/" .. #Data.menuOrder .. ")", "📋") }
    for _, item in ipairs(menuPreview) do
        table.insert(menuSection, item)
    end
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 0, 16, 16, 16 }, gap = 6,
        children = menuSection,
    })

    -- 底部操作区
    local bottomChildren = {
        UI.Button {
            text = "🔔 开始营业",
            variant = "primary",
            width = "100%", height = 48,
            fontSize = Theme.fontSize.heading,
            onClick = function(self)
                state.todayCustomers = DaySim.generateCustomers(state)
                state.currentCustomerIdx = 1
                state.phase = "business"
                state.businessTimeLeft = state.businessDuration
                state.businessRunning = true
                GameState.save(state)
                router.navigate("business")
            end,
        },
        -- 管理按钮行1
        UI.Panel {
            width = "100%",
            flexDirection = "row", gap = 8, marginTop = 4,
            children = {
                UI.Button {
                    text = "👥 员工",
                    variant = "outline",
                    flex = 1, height = 40,
                    fontSize = Theme.fontSize.body,
                    onClick = function(self) router.navigate("staff") end,
                },
                UI.Button {
                    text = "🏗️ 设施",
                    variant = "outline",
                    flex = 1, height = 40,
                    fontSize = Theme.fontSize.body,
                    onClick = function(self) router.navigate("facility") end,
                },
            }
        },
        -- 管理按钮行2
        UI.Panel {
            width = "100%",
            flexDirection = "row", gap = 8,
            children = {
                UI.Button {
                    text = "🔬 研发 (💡" .. (state.inspiration or 0) .. ")",
                    variant = "outline",
                    flex = 1, height = 40,
                    fontSize = Theme.fontSize.body,
                    onClick = function(self) router.navigate("research") end,
                },
                UI.Button {
                    text = "📖 图鉴",
                    variant = "outline",
                    flex = 1, height = 40,
                    fontSize = Theme.fontSize.body,
                    onClick = function(self) router.navigate("collection") end,
                },
            }
        },
    }

    -- 章节引导覆盖层（古卷风）
    if showChapterIntro and currentChapterDef then
        return UI.Panel {
            width = "100%", height = "100%",
            backgroundColor = { 25, 35, 25, 230 },
            justifyContent = "center", alignItems = "center",
            children = {
                UI.Panel {
                    width = "85%", maxWidth = 380,
                    padding = 32, gap = 16,
                    backgroundColor = Theme.colors.parchment,
                    borderRadius = Theme.radius.lg,
                    borderWidth = 2, borderColor = Theme.colors.borderGold,
                    alignItems = "center",
                    children = {
                        UI.Label { text = "📖", fontSize = 40 },
                        UI.Label {
                            text = "第" .. currentChapterDef.order .. "章",
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.colors.textLight,
                            textAlign = "center",
                        },
                        UI.Label {
                            text = currentChapterDef.name,
                            fontSize = 24,
                            fontColor = Theme.colors.primaryDark,
                            textAlign = "center",
                        },
                        UI.Panel {
                            width = 60, height = 2,
                            backgroundColor = Theme.colors.gold,
                        },
                        UI.Label {
                            text = currentChapterDef.intro,
                            fontSize = Theme.fontSize.body,
                            fontColor = Theme.colors.textBody,
                            textAlign = "center",
                        },
                        UI.Button {
                            text = "开始这一章",
                            variant = "primary",
                            width = 180, height = 44,
                            fontSize = Theme.fontSize.heading,
                            marginTop = 8,
                            onClick = function(self)
                                state.chapterIntroShown[state.currentChapter] = true
                                GameState.save(state)
                                router.refresh()
                            end,
                        },
                    }
                },
            }
        }
    end

    -- 标题栏带天气
    local titleText = "☀️ 备料采购 · 第 " .. state.day .. " 天"
    if state.todayWeather then
        titleText = state.todayWeather.emoji .. " 备料采购 · 第 " .. state.day .. " 天"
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
            Comp.TitleBar(titleText),
            sv,
            UI.Panel {
                width = "100%", padding = 12,
                backgroundColor = Theme.colors.bgCard,
                borderTopWidth = 2, borderColor = Theme.colors.border,
                gap = 4,
                children = bottomChildren,
            },
        }
    }
end

return Prepare
