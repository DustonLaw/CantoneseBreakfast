-- ============================================================================
-- 结算界面: 日终总结 + 任务 + 成就 + 星级 + 章节进度
-- 分 Tab 展示: 经营数据 / 财务亮点 / 任务成就
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")
local Comp = require("UI.Components")
local DaySim = require("Game.DaySimulation")
local GameState = require("Game.GameState")

local Settlement = {}

--- 当前选中的 Tab（模块级变量，跨 refresh 保持）
Settlement.activeTab_ = "business"

--- Tab 定义
local TAB_DEFS = {
    { id = "business", label = "经营数据", emoji = "📊" },
    { id = "finance",  label = "财务亮点", emoji = "💰" },
    { id = "quests",   label = "任务成就", emoji = "🏆" },
}

-- ============================================================================
-- 卡片包装辅助
-- ============================================================================

--- 将一组子组件包装为统一风格的卡片（含外层 padding）
---@param children table
---@param extraProps table|nil 额外的卡片属性覆盖
---@return Widget
local function wrapCard(children, extraProps)
    local props = {
        width = "100%", padding = 16,
        backgroundColor = Theme.colors.bgCard,
        borderRadius = Theme.radius.md, borderWidth = 1,
        borderColor = Theme.colors.border, gap = 2,
        children = children,
    }
    if extraProps then
        for k, v in pairs(extraProps) do props[k] = v end
    end
    return UI.Panel {
        width = "100%", padding = { 8, 16 },
        children = { UI.Panel(props) },
    }
end

-- ============================================================================
-- Tab 内容构建
-- ============================================================================

--- Tab: 经营数据
local function buildBusinessTab(summary, state)
    local items = {}

    -- 经营数据卡片
    do
        local c = { Comp.SectionTitle("经营数据", "💼") }
        if summary.weather then
            table.insert(c, Comp.StatRow(
                "今日天气",
                summary.weather.emoji .. " " .. summary.weather.name
            ))
        end
        table.insert(c, Comp.StatRow("顾客总数", tostring(summary.totalCustomers)))
        table.insert(c, Comp.StatRow("已服务", tostring(summary.served)))
        table.insert(c, Comp.StatRow("好评", "+" .. summary.goodReviews, Theme.colors.success))
        table.insert(c, Comp.StatRow("差评", tostring(summary.badReviews), Theme.colors.danger))
        table.insert(c, Comp.ProgressBar({
            label = "平均满意度",
            value = summary.avgSatisfaction / 100,
            text = tostring(summary.avgSatisfaction) .. "/100",
            color = Theme.satColor(summary.avgSatisfaction),
            height = 10,
        }))
        table.insert(items, wrapCard(c))
    end

    -- 街坊反馈卡片
    if state.todayFeedbacks and #state.todayFeedbacks > 0 then
        local c = { Comp.SectionTitle("街坊反馈", "💬") }
        for i, fb in ipairs(state.todayFeedbacks) do
            if i <= 6 then
                table.insert(c, UI.Panel {
                    width = "100%", flexDirection = "row", gap = 6, paddingVertical = 4,
                    children = {
                        UI.Label {
                            text = fb.name .. ":",
                            fontSize = Theme.fontSize.small, fontColor = Theme.colors.textBody, width = 70,
                        },
                        UI.Label {
                            text = "「" .. fb.text .. "」",
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.satColor(fb.sat),
                            flex = 1, flexShrink = 1,
                        },
                    }
                })
            end
        end
        table.insert(items, wrapCard(c))
    end

    return items
end

--- Tab: 财务亮点
local function buildFinanceTab(summary, state, profitColor)
    local items = {}

    -- 财务报告卡片
    do
        local c = {
            Comp.SectionTitle("财务报告", "💰"),
            Comp.StatRow("营业收入", "¥" .. summary.totalIncome, Theme.colors.success),
            Comp.StatRow("食材支出", "¥" .. summary.totalExpense, Theme.colors.danger),
            UI.Panel {
                width = "100%", height = 1,
                backgroundColor = Theme.colors.divider, marginVertical = 4,
            },
            Comp.StatRow("净利润",
                (summary.profit >= 0 and "+" or "") .. "¥" .. summary.profit,
                profitColor),
            Comp.StatRow("口碑变化",
                (summary.repDelta >= 0 and "+" or "") .. summary.repDelta,
                summary.repDelta >= 0 and Theme.colors.success or Theme.colors.danger),
        }
        table.insert(items, wrapCard(c))
    end

    -- 今日亮点卡片
    do
        local c = { Comp.SectionTitle("今日亮点", "✨") }

        -- 热门菜
        if summary.popularItems and #summary.popularItems > 0 then
            local topCount = math.min(3, #summary.popularItems)
            for i = 1, topCount do
                local p = summary.popularItems[i]
                local mi = Data.menuItems[p.itemId]
                if mi then
                    local medal = i == 1 and "\xf0\x9f\xa5\x87"
                        or (i == 2 and "\xf0\x9f\xa5\x88" or "\xf0\x9f\xa5\x89")
                    table.insert(c, UI.Panel {
                        width = "100%", flexDirection = "row",
                        justifyContent = "space-between", alignItems = "center",
                        paddingVertical = 6,
                        borderBottomWidth = 1, borderColor = Theme.colors.divider,
                        children = {
                            UI.Panel {
                                flexDirection = "row", alignItems = "center", gap = 6,
                                children = {
                                    UI.Label { text = medal, fontSize = Theme.fontSize.body },
                                    Comp.FoodIcon(p.itemId, 56),
                                    UI.Label {
                                        text = mi.name,
                                        fontSize = Theme.fontSize.body,
                                        fontColor = Theme.colors.textBody,
                                    },
                                }
                            },
                            UI.Label {
                                text = "\xc3\x97" .. p.count,
                                fontSize = Theme.fontSize.body,
                                fontColor = Theme.colors.textDark,
                            },
                        }
                    })
                end
            end
        end

        -- 灵感获得
        table.insert(c, Comp.StatRow(
            "💡 今日灵感",
            "+" .. (summary.inspirationEarned or 0)
                .. " (总:" .. (summary.totalInspiration or 0) .. ")",
            Theme.colors.primaryLight
        ))

        -- 损耗
        if summary.spoilTotal and summary.spoilTotal > 0 then
            local spoilParts = {}
            for ingId, qty in pairs(summary.spoilage or {}) do
                local ing = Data.ingredients[ingId]
                if ing then
                    table.insert(spoilParts, ing.name .. "×" .. qty)
                end
            end
            table.insert(c, Comp.StatRow(
                "📉 食材损耗", "约¥" .. summary.spoilTotal, Theme.colors.danger
            ))
            if #spoilParts > 0 then
                table.insert(c, UI.Label {
                    text = "  " .. table.concat(spoilParts, "、"),
                    fontSize = Theme.fontSize.tiny,
                    fontColor = Theme.colors.textLight,
                })
            end
        else
            table.insert(c, Comp.StatRow(
                "📉 食材损耗", "无", Theme.colors.success
            ))
        end

        table.insert(items, wrapCard(c))
    end

    -- 品质提升卡片（如果有星级升级）
    if summary.starUpgrades and #summary.starUpgrades > 0 then
        local c = { Comp.SectionTitle("品质提升", "⬆️") }
        for _, su in ipairs(summary.starUpgrades) do
            table.insert(c, UI.Panel {
                width = "100%", flexDirection = "row",
                justifyContent = "space-between", alignItems = "center",
                paddingVertical = 4,
                children = {
                    UI.Panel {
                        flexDirection = "row", alignItems = "center", gap = 6,
                        children = {
                            Comp.FoodIcon(su.itemId or "", 56),
                            UI.Label {
                                text = su.name,
                                fontSize = Theme.fontSize.body,
                                fontColor = Theme.colors.textDark,
                            },
                        }
                    },
                    UI.Panel {
                        flexDirection = "row", alignItems = "center", gap = 6,
                        children = {
                            Comp.StarRating(su.newStar, 5, 14),
                            Comp.Badge(su.starName, Theme.colors.gold, Theme.colors.textWhite),
                        }
                    },
                }
            })
        end
        table.insert(items, wrapCard(c))
    end

    return items
end

--- Tab: 任务成就
local function buildQuestsTab(summary, state, router)
    local items = {}

    -- 每日任务卡片
    do
        local c = { Comp.SectionTitle("每日任务", "📋") }
        for _, qDef in ipairs(Data.dailyQuests) do
            local done = DaySim.isQuestComplete(qDef, state.questProgress)
            local claimed = state.questsClaimed[qDef.id]
            local statusText = claimed and "已领取"
                or (done and "可领取" or "未完成")
            local statusBg = claimed and Theme.colors.textLight
                or (done and Theme.colors.success or Theme.colors.divider)
            local statusFg = claimed and Theme.colors.textWhite
                or (done and Theme.colors.textWhite or Theme.colors.textBody)

            local questRow = {
                UI.Panel {
                    width = "100%", flexDirection = "row",
                    justifyContent = "space-between", alignItems = "center",
                    children = {
                        UI.Label {
                            text = qDef.name .. " - " .. qDef.desc,
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.colors.textBody, flex = 1, flexShrink = 1,
                        },
                        Comp.Badge(statusText, statusBg, statusFg),
                    }
                },
            }
            if done and not claimed then
                local rewardText = ""
                if qDef.reward.cash then
                    rewardText = rewardText .. "💰+" .. qDef.reward.cash .. " "
                end
                if qDef.reward.reputation then
                    rewardText = rewardText .. "⭐+" .. qDef.reward.reputation
                end
                table.insert(questRow, UI.Button {
                    text = "领取奖励: " .. rewardText,
                    variant = "primary",
                    fontSize = Theme.fontSize.small,
                    onClick = function(self)
                        state.questsClaimed[qDef.id] = true
                        if qDef.reward.cash then
                            state.cash = state.cash + qDef.reward.cash
                        end
                        if qDef.reward.reputation then
                            state.reputation = state.reputation + qDef.reward.reputation
                        end
                        router.refresh()
                    end,
                })
            end
            table.insert(c, UI.Panel {
                width = "100%", gap = 4, paddingVertical = 4,
                children = questRow,
            })
        end
        table.insert(items, wrapCard(c, { gap = 4 }))
    end

    -- 每周任务卡片
    do
        local c = { Comp.SectionTitle("每周任务", "📅") }
        local weekDay = state.day - state.weekStartDay + 1
        table.insert(c, UI.Label {
            text = "本周第 " .. weekDay .. " / 7 天",
            fontSize = Theme.fontSize.tiny, fontColor = Theme.colors.textLight,
        })

        for _, wq in ipairs(Data.weeklyQuests) do
            local done = DaySim.isWeeklyQuestComplete(wq, state.weeklyProgress or {})
            local claimed = state.weeklyClaimed and state.weeklyClaimed[wq.id]
            local curVal = (state.weeklyProgress or {})[wq.target] or 0

            local statusText = claimed and "✅ 已领取"
                or (done and "🎁 可领取"
                or ("⬜ " .. curVal .. "/" .. wq.targetCount))
            local statusColor = claimed and Theme.colors.textLight
                or (done and Theme.colors.success or Theme.colors.textLight)

            local wqRow = {
                UI.Panel {
                    width = "100%", flexDirection = "row",
                    justifyContent = "space-between", alignItems = "center",
                    children = {
                        UI.Label {
                            text = (wq.emoji or "") .. " " .. wq.name .. " - " .. wq.desc,
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.colors.textBody, flex = 1, flexShrink = 1,
                        },
                        UI.Label {
                            text = statusText,
                            fontSize = Theme.fontSize.small, fontColor = statusColor,
                        },
                    }
                },
            }
            if done and not claimed then
                local rewardText = ""
                if wq.reward.cash then
                    rewardText = rewardText .. "💰+" .. wq.reward.cash .. " "
                end
                if wq.reward.reputation then
                    rewardText = rewardText .. "⭐+" .. wq.reward.reputation .. " "
                end
                if wq.reward.inspiration then
                    rewardText = rewardText .. "💡+" .. wq.reward.inspiration
                end
                table.insert(wqRow, UI.Button {
                    text = "领取: " .. rewardText,
                    variant = "primary",
                    fontSize = Theme.fontSize.small,
                    onClick = function(self)
                        if not state.weeklyClaimed then state.weeklyClaimed = {} end
                        state.weeklyClaimed[wq.id] = true
                        if wq.reward.cash then
                            state.cash = state.cash + wq.reward.cash
                        end
                        if wq.reward.reputation then
                            state.reputation = state.reputation + wq.reward.reputation
                        end
                        if wq.reward.inspiration then
                            state.inspiration = (state.inspiration or 0) + wq.reward.inspiration
                        end
                        router.refresh()
                    end,
                })
            end
            table.insert(c, UI.Panel {
                width = "100%", gap = 4, paddingVertical = 4,
                children = wqRow,
            })
        end
        table.insert(items, wrapCard(c, { gap = 4 }))
    end

    -- 成就解锁卡片
    if summary.newAchievements and #summary.newAchievements > 0 then
        local c = { Comp.SectionTitle("成就解锁！", "🏆") }
        for _, ach in ipairs(summary.newAchievements) do
            local rewardParts = {}
            if ach.reward.cash then
                table.insert(rewardParts, "💰+" .. ach.reward.cash)
            end
            if ach.reward.reputation then
                table.insert(rewardParts, "⭐+" .. ach.reward.reputation)
            end
            if ach.reward.inspiration then
                table.insert(rewardParts, "💡+" .. ach.reward.inspiration)
            end
            table.insert(c, UI.Panel {
                width = "100%", padding = 10,
                backgroundColor = Theme.colors.parchment,
                borderRadius = Theme.radius.sm, borderWidth = 1,
                borderColor = Theme.colors.borderGold, gap = 4,
                children = {
                    UI.Label {
                        text = ach.emoji .. " " .. ach.name,
                        fontSize = Theme.fontSize.heading,
                        fontColor = Theme.colors.primaryDark,
                    },
                    UI.Label {
                        text = ach.desc,
                        fontSize = Theme.fontSize.small,
                        fontColor = Theme.colors.textBody,
                    },
                    UI.Label {
                        text = "奖励: " .. table.concat(rewardParts, "  "),
                        fontSize = Theme.fontSize.small,
                        fontColor = Theme.colors.success,
                    },
                }
            })
        end
        table.insert(items, wrapCard(c, {
            borderWidth = 2, borderColor = Theme.colors.gold, gap = 6,
        }))
    end

    -- 章节进度卡片
    do
        local c = { Comp.SectionTitle("章节进度", "📖") }
        local hasItems = false
        for _, ch in ipairs(Data.chapters) do
            local unlocked = state.reputation >= ch.unlockRep
            local isCurrent = ch.order == state.currentChapter
            local claimed = state.chapterRewardsClaimed
                and state.chapterRewardsClaimed[ch.id]
            local passed = ch.order < state.currentChapter

            if unlocked and isCurrent and not claimed then
                hasItems = true
                local rewardText = ""
                if ch.reward.cash then
                    rewardText = rewardText .. "💰+" .. ch.reward.cash
                end
                if ch.reward.reputation then
                    rewardText = rewardText .. " ⭐+" .. ch.reward.reputation
                end
                table.insert(c, UI.Panel {
                    width = "100%", padding = 10,
                    backgroundColor = Theme.colors.parchment,
                    borderRadius = Theme.radius.sm, borderWidth = 1,
                    borderColor = Theme.colors.borderGold, gap = 4,
                    children = {
                        UI.Label {
                            text = "📖 " .. ch.name .. " (当前章节)",
                            fontSize = Theme.fontSize.body,
                            fontColor = Theme.colors.primaryDark,
                        },
                        UI.Label {
                            text = ch.intro,
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.colors.textBody,
                        },
                        UI.Button {
                            text = "🎁 领取章节奖励: " .. rewardText,
                            variant = "primary",
                            fontSize = Theme.fontSize.small,
                            onClick = function(self)
                                state.chapterRewardsClaimed[ch.id] = true
                                if ch.reward.cash then
                                    state.cash = state.cash + ch.reward.cash
                                end
                                if ch.reward.reputation then
                                    state.reputation = state.reputation + ch.reward.reputation
                                end
                                state.currentChapter = state.currentChapter + 1
                                router.refresh()
                            end,
                        },
                    }
                })
            elseif passed or claimed then
                hasItems = true
                table.insert(c, UI.Panel {
                    width = "100%", paddingVertical = 4,
                    children = {
                        UI.Label {
                            text = "✅ " .. ch.name,
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.colors.textLight,
                        },
                    }
                })
            else
                hasItems = true
                table.insert(c, UI.Panel {
                    width = "100%", paddingVertical = 4,
                    children = {
                        UI.Label {
                            text = "🔒 " .. ch.name
                                .. " (需要口碑 " .. ch.unlockRep .. ")",
                            fontSize = Theme.fontSize.small,
                            fontColor = Theme.colors.textLight,
                        },
                    }
                })
            end
        end
        if hasItems then
            table.insert(items, wrapCard(c, { gap = 4 }))
        end
    end

    return items
end

-- ============================================================================
-- 主界面构建
-- ============================================================================

--- 构建结算界面 UI 树
---@param state table gameState
---@param router table Router
---@return Widget
function Settlement.build(state, router)
    local summary = DaySim.calcSettlement(state)
    local profitColor = summary.profit >= 0
        and Theme.colors.success or Theme.colors.danger

    -- Tab 切换回调（切换时重置滚动位置）
    local function onTabChange(tabId)
        Settlement.activeTab_ = tabId
        if router.currentScreen then
            router.savedScrollY_[router.currentScreen] = 0
        end
        router.refresh()
    end

    -- 按当前 Tab 构建滚动内容
    local scrollContent = {}
    if Settlement.activeTab_ == "business" then
        scrollContent = buildBusinessTab(summary, state)
    elseif Settlement.activeTab_ == "finance" then
        scrollContent = buildFinanceTab(summary, state, profitColor)
    elseif Settlement.activeTab_ == "quests" then
        scrollContent = buildQuestsTab(summary, state, router)
    end

    -- 底部留白
    table.insert(scrollContent, UI.Panel { width = "100%", height = 12 })

    local sv = UI.ScrollView {
        flex = 1, width = "100%",
        children = scrollContent,
    }
    router.setScrollView(sv)

    return UI.Panel {
        width = "100%", height = "100%",
        backgroundColor = Theme.colors.bgMain,
        children = {
            -- ===== 顶部栏 =====
            UI.Panel {
                width = "100%", flexDirection = "row",
                justifyContent = "space-between", alignItems = "center",
                padding = { 10, 16 },
                backgroundColor = Theme.colors.bgDark,
                children = {
                    UI.Label {
                        text = "第 " .. state.day .. " 天 · 收市结算",
                        fontSize = Theme.fontSize.body,
                        fontColor = Theme.colors.primaryLight,
                    },
                    UI.Label {
                        text = "💰 " .. state.cash,
                        fontSize = Theme.fontSize.body,
                        fontColor = Theme.colors.gold,
                    },
                }
            },
            -- ===== 摘要指标条（所有 Tab 可见） =====
            UI.Panel {
                width = "100%", flexDirection = "row",
                justifyContent = "space-around", alignItems = "center",
                padding = { 8, 12 },
                backgroundColor = Theme.colors.parchment,
                borderBottomWidth = 1, borderColor = Theme.colors.border,
                children = {
                    UI.Label {
                        text = "👥 " .. summary.served .. "/" .. summary.totalCustomers,
                        fontSize = Theme.fontSize.small,
                        fontColor = Theme.colors.textBody,
                    },
                    UI.Label {
                        text = (summary.profit >= 0 and "📈 +" or "📉 ")
                            .. "¥" .. summary.profit,
                        fontSize = Theme.fontSize.small,
                        fontColor = profitColor,
                    },
                    UI.Label {
                        text = "😊 " .. summary.avgSatisfaction,
                        fontSize = Theme.fontSize.small,
                        fontColor = Theme.satColor(summary.avgSatisfaction),
                    },
                    UI.Label {
                        text = "⭐ " .. (summary.repDelta >= 0 and "+" or "")
                            .. summary.repDelta,
                        fontSize = Theme.fontSize.small,
                        fontColor = summary.repDelta >= 0
                            and Theme.colors.success or Theme.colors.danger,
                    },
                }
            },
            -- ===== 滚动内容区 =====
            sv,
            -- ===== Tab 栏 =====
            Comp.TabBar(TAB_DEFS, Settlement.activeTab_, onTabChange),
            -- ===== 底部操作按钮 =====
            UI.Panel {
                width = "100%", padding = { 8, 16 },
                backgroundColor = Theme.colors.bgCard,
                borderTopWidth = 1, borderColor = Theme.colors.border,
                flexDirection = "row", gap = 8,
                children = {
                    UI.Button {
                        text = "☀️ 下一天",
                        variant = "primary", flex = 1, height = 44,
                        fontSize = Theme.fontSize.body,
                        onClick = function(self)
                            Settlement.activeTab_ = "business"
                            state.cash = state.cash + summary.totalIncome
                            state.reputation = math.max(0,
                                state.reputation + summary.repDelta)
                            state.day = state.day + 1
                            GameState.resetDay(state)
                            state.phase = "prepare"
                            GameState.save(state)
                            router.navigate("prepare")
                        end,
                    },
                    UI.Button {
                        text = "🏠 主菜单",
                        variant = "text", width = 100, height = 44,
                        fontSize = Theme.fontSize.small,
                        fontColor = Theme.colors.textLight,
                        onClick = function(self)
                            Settlement.activeTab_ = "business"
                            state.cash = state.cash + summary.totalIncome
                            state.reputation = math.max(0,
                                state.reputation + summary.repDelta)
                            state.day = state.day + 1
                            GameState.resetDay(state)
                            GameState.save(state)
                            router.navigate("mainMenu")
                        end,
                    },
                }
            },
        }
    }
end

return Settlement
