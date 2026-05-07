-- ============================================================================
-- 营业界面: 接待顾客、上菜、事件处理（带倒计时）
-- Phase 2: 完整 MVP
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")
local Comp = require("UI.Components")
local DaySim = require("Game.DaySimulation")

local Business = {}

--- 倒计时 Label 引用，供外部直接更新文本（避免每秒 refresh 整个 UI 树导致闪烁）
Business.timerLabel = nil

--- 更新倒计时文本（由 main.lua HandleUpdate 调用）
---@param timeLeft number 剩余秒数
function Business.updateTimer(timeLeft)
    if not Business.timerLabel then return end
    local sec = math.ceil(math.max(0, timeLeft))
    local mm = math.floor(sec / 60)
    local ss = sec % 60
    local text = string.format("%d:%02d", mm, ss)
    Business.timerLabel.text = text
    -- 紧急状态变色
    if sec <= 15 then
        Business.timerLabel.fontColor = { 255, 255, 255, 255 }
    end
end

--- 构建营业界面 UI 树
---@param state table gameState
---@param router table Router
---@return Widget
function Business.build(state, router)
    local customers = state.todayCustomers
    local curIdx = state.currentCustomerIdx
    local totalCount = #customers

    -- 倒计时
    local timeLeft = math.max(0, state.businessTimeLeft or 0)
    local timeSeconds = math.ceil(timeLeft)
    local timeMM = math.floor(timeSeconds / 60)
    local timeSS = timeSeconds % 60
    local timeText = string.format("%d:%02d", timeMM, timeSS)
    local timeUrgent = timeSeconds <= 15

    -- 统计已服务
    local servedCount = 0
    for _, c in ipairs(customers) do
        if c.served then servedCount = servedCount + 1 end
    end

    local currentCustomer = customers[curIdx]
    local allDone = curIdx > totalCount

    -- 库存概览
    local invItems = {}
    for _, ingId in ipairs(Data.ingredientOrder) do
        local qty = state.inventory[ingId] or 0
        if qty > 0 then
            local ing = Data.ingredients[ingId]
            table.insert(invItems, UI.Panel {
                flexDirection = "row", alignItems = "center", gap = 3,
                children = {
                    Comp.IngredientIcon(ingId, 36),
                    UI.Label {
                        text = ing.name .. ":" .. qty,
                        fontSize = Theme.fontSize.tiny,
                        fontColor = qty > 2 and Theme.colors.textBody or Theme.colors.danger,
                    },
                }
            })
        end
    end

    -- 内容
    local contentChildren = {}

    -- 营业阶段事件(在第一位顾客之前显示)
    if state.todayEvent and state.todayEvent.phase == "business" then
        table.insert(contentChildren, UI.Panel {
            width = "100%", padding = { 16, 16, 0, 16 },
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

    if allDone then
        -- 全部完成（古典收市风）
        table.insert(contentChildren, UI.Panel {
            width = "100%", flex = 1,
            justifyContent = "center", alignItems = "center", gap = 16,
            padding = 24,
            children = {
                UI.Label { text = "🏮", fontSize = 52 },
                UI.Label {
                    text = "今日营业结束！",
                    fontSize = Theme.fontSize.title,
                    fontColor = Theme.colors.gold,
                },
                UI.Label {
                    text = "共服务 " .. servedCount .. "/" .. totalCount .. " 位顾客",
                    fontSize = Theme.fontSize.body,
                    fontColor = Theme.colors.textBody,
                },
                UI.Button {
                    text = "📊 查看结算",
                    variant = "primary", width = 200, height = 44,
                    fontSize = Theme.fontSize.heading,
                    onClick = function(self)
                        state.businessRunning = false
                        state.phase = "settlement"
                        router.navigate("settlement")
                    end,
                },
            }
        })
    else
        -- 进度 + 库存（羊皮纸底）
        local progressDone = math.max(0, curIdx - 1)
        table.insert(contentChildren, UI.Panel {
            width = "100%", padding = { 12, 16 },
            backgroundColor = Theme.colors.parchment, gap = 8,
            children = {
                Comp.ProgressBar({
                    label = "📋 顾客进度",
                    value = totalCount > 0 and progressDone / totalCount or 0,
                    text = progressDone .. "/" .. totalCount .. " (已服务" .. servedCount .. ")",
                    color = Theme.colors.primary,
                }),
                UI.Panel {
                    width = "100%", flexDirection = "row", flexWrap = "wrap", gap = 8,
                    children = invItems,
                },
            }
        })

        -- 当前顾客
        if currentCustomer and not currentCustomer.served then
            table.insert(contentChildren, UI.Panel {
                width = "100%", padding = 16, gap = 8,
                children = {
                    UI.Label {
                        text = "🔔 当前顾客",
                        fontSize = Theme.fontSize.heading,
                        fontColor = Theme.colors.primary,
                    },
                    Comp.CustomerCard(
                        currentCustomer,
                        function(customer, strategy)
                            strategy = strategy or "normal"
                            local sat, income, feedback, _ =
                                DaySim.serveCustomer(customer, state.inventory, state, strategy)
                            customer.served = true
                            customer.satisfaction = sat
                            customer.income = income
                            customer.feedback = feedback
                            -- 记录使用的策略标签
                            local strategyLabels = {
                                normal = "已服务",
                                rush = "加急出餐",
                                substitute = "推荐替代",
                                gift_tea = "赠茶安抚",
                            }
                            customer.strategyLabel = strategyLabels[strategy] or "已服务"
                            state.todayIncome = state.todayIncome + income
                            state.todayServed = state.todayServed + 1
                            if sat >= 70 then
                                state.todayGoodReviews = state.todayGoodReviews + 1
                            elseif sat < 40 then
                                state.todayBadReviews = state.todayBadReviews + 1
                            end
                            table.insert(state.todayFeedbacks, {
                                name = customer.name,
                                text = feedback,
                                sat = sat,
                                strategy = strategy,
                            })
                            state.currentCustomerIdx = state.currentCustomerIdx + 1
                            router.refresh()
                        end,
                        state.inventory
                    ),
                }
            })
        end

        -- 已服务历史
        local historyCards = {}
        for i = curIdx - 1, 1, -1 do
            local c = customers[i]
            if c and c.served then
                table.insert(historyCards, Comp.CustomerCard(c, nil, nil))
            end
        end
        if #historyCards > 0 then
            local histChildren = {
                UI.Label {
                    text = "📝 已服务",
                    fontSize = Theme.fontSize.body,
                    fontColor = Theme.colors.textLight, marginBottom = 4,
                },
            }
            for _, card in ipairs(historyCards) do
                table.insert(histChildren, card)
            end
            table.insert(contentChildren, UI.Panel {
                width = "100%", padding = { 0, 16, 16, 16 }, gap = 4,
                children = histChildren,
            })
        end


    end

    local sv = UI.ScrollView {
        flex = 1, width = "100%",
        children = contentChildren,
    }
    router.setScrollView(sv)

    return UI.Panel {
        width = "100%", height = "100%",
        backgroundColor = Theme.colors.bgMain,
        children = {
            Comp.ResourceBar(state),
            -- 标题 + 倒计时
            (function()
                local timerLbl = UI.Label { text = timeText, fontSize = Theme.fontSize.title, fontColor = Theme.colors.textWhite }
                Business.timerLabel = timerLbl
                return UI.Panel {
                    width = "100%", flexDirection = "row",
                    alignItems = "center", justifyContent = "space-between",
                    padding = { 10, 12 }, backgroundColor = Theme.colors.primary,
                    borderBottomWidth = 2, borderColor = Theme.colors.gold,
                    children = {
                        UI.Label {
                            text = "\xf0\x9f\x8f\xae 营业中 \xc2\xb7 第 " .. state.day .. " 天",
                            fontSize = Theme.fontSize.heading,
                            fontColor = Theme.colors.textWhite,
                        },
                        UI.Panel {
                            flexDirection = "row", alignItems = "center", gap = 4,
                            paddingHorizontal = 12, paddingVertical = 4,
                            backgroundColor = timeUrgent and Theme.colors.danger or Theme.colors.primaryDark,
                            borderRadius = Theme.radius.sm,
                            children = {
                                UI.Label { text = "\xe2\x8f\xb1\xef\xb8\x8f", fontSize = Theme.fontSize.heading },
                                timerLbl,
                            }
                        },
                    }
                }
            end)(),
            sv,
        }
    }
end

return Business
