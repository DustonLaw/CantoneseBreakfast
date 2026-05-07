-- ============================================================================
-- 共享 UI 组件: 资源栏、顾客卡片、事件卡片等
-- 古典茶楼风格 · 竹绿/暖金/米白配色
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")

local Comp = {}

-- ============================================================================
-- 资源栏（古典顶栏：竹绿底 + 金色数字）
-- ============================================================================

--- 顶部资源栏: 显示现金、口碑、天数
---@param state table gameState
---@return Widget
function Comp.ResourceBar(state)
    local staffCount = state.hiredStaff and #state.hiredStaff or 0

    -- 单个资源项（带图标）
    local function ResourceItem(iconKey, fallbackEmoji, value, color)
        local iconWidget
        local iconPath = Comp.icons[iconKey]
        if iconPath then
            iconWidget = UI.Panel {
                width = 22, height = 22,
                backgroundImage = iconPath,
                backgroundFit = "contain",
            }
        else
            iconWidget = UI.Panel {
                width = 22, height = 22,
                borderRadius = 11,
                backgroundColor = Theme.colors.goldDark,
                justifyContent = "center", alignItems = "center",
                children = {
                    UI.Label { text = fallbackEmoji, fontSize = 12 },
                }
            }
        end
        return UI.Panel {
            flexDirection = "row", alignItems = "center", gap = 4,
            children = {
                iconWidget,
                UI.Label {
                    text = tostring(value),
                    fontSize = Theme.fontSize.body,
                    fontColor = color or Theme.colors.goldLight,
                },
            }
        }
    end

    local rightChildren = {
        ResourceItem("gold", "\xf0\x9f\x92\xb0", state.cash, Theme.colors.goldLight),
        ResourceItem("reputation", "\xe2\xad\x90", state.reputation, Theme.colors.textWhite),
    }
    if staffCount > 0 then
        table.insert(rightChildren, ResourceItem("staff", "\xf0\x9f\x91\xa5", staffCount, Theme.colors.textWhite))
    end

    return UI.Panel {
        width = "100%",
        flexDirection = "row",
        justifyContent = "space-between",
        alignItems = "center",
        padding = { 10, 16 },
        backgroundColor = Theme.colors.bgDark,
        borderWidth = 0,
        borderColor = Theme.colors.gold,
        children = {
            -- 天数标签（带日历图标）
            UI.Panel {
                flexDirection = "row", alignItems = "center", gap = 4,
                children = {
                    Comp.ResourceIcon("calendar", 20),
                    UI.Label {
                        text = "\xe7\xac\xac " .. state.day .. " \xe5\xa4\xa9",
                        fontSize = Theme.fontSize.body,
                        fontColor = Theme.colors.goldLight,
                    },
                }
            },
            UI.Panel {
                flexDirection = "row", gap = 16, alignItems = "center",
                children = rightChildren,
            },
        }
    }
end

-- ============================================================================
-- 标题栏（竹绿底 + 金色标题）
-- ============================================================================

---@param title string
---@param onBack function|nil
---@return Widget
function Comp.TitleBar(title, onBack)
    local children = {}
    if onBack then
        table.insert(children, UI.Button {
            text = "← 返回",
            variant = "text",
            fontSize = Theme.fontSize.small,
            fontColor = Theme.colors.goldLight,
            onClick = function(self) onBack() end,
        })
    else
        table.insert(children, UI.Panel { width = 60 })
    end
    table.insert(children, UI.Label {
        text = "~ " .. title .. " ~",
        fontSize = Theme.fontSize.heading,
        fontColor = Theme.colors.textWhite,
        flex = 1, textAlign = "center",
    })
    table.insert(children, UI.Panel { width = 60 })

    return UI.Panel {
        width = "100%",
        flexDirection = "row",
        alignItems = "center",
        padding = { 10, 12 },
        backgroundColor = Theme.colors.primary,
        borderBottomWidth = 2,
        borderColor = Theme.colors.gold,
        children = children,
    }
end

-- ============================================================================
-- 分区标题（古典风：左右分隔线 + 竹绿文字）
-- ============================================================================

--- 通用分区标题
function Comp.SectionTitle(text, emoji)
    return UI.Panel {
        width = "100%",
        flexDirection = "row",
        alignItems = "center",
        gap = 8,
        marginBottom = 6,
        marginTop = 4,
        children = {
            -- 左分隔线
            UI.Panel {
                flex = 1, height = 1,
                backgroundColor = Theme.colors.border,
            },
            UI.Label {
                text = (emoji or "") .. " " .. text,
                fontSize = Theme.fontSize.heading,
                fontColor = Theme.colors.primary,
            },
            -- 右分隔线
            UI.Panel {
                flex = 1, height = 1,
                backgroundColor = Theme.colors.border,
            },
        }
    }
end

-- ============================================================================
-- 顾客卡片（卷轴风卡片：金色边框 + 米白底）
-- ============================================================================

--- 顾客卡片（支持策略按钮）
--- onServe 签名: function(customer, strategy)
---@param customer table
---@param onServe function|nil  function(customer, strategy)
---@param inventory table|nil
---@return Widget
function Comp.CustomerCard(customer, onServe, inventory)
    local cType = Data.customerTypes[customer.typeId]

    -- 检查缺货（构建图标版订单）
    local hasOutOfStock = false
    local orderWidgets = {}
    local teaItem = Data.menuItems[customer.order.tea]
    if teaItem then
        local teaOk = not inventory or Data.canMake(customer.order.tea, inventory)
        if not teaOk then hasOutOfStock = true end
        local teaChildren = {}
        if not teaOk then table.insert(teaChildren, UI.Label { text = "\xe2\x9d\x8c", fontSize = 12 }) end
        table.insert(teaChildren, Comp.FoodIcon(customer.order.tea, 56))
        table.insert(teaChildren, UI.Label {
            text = teaItem.name,
            fontSize = Theme.fontSize.small,
            fontColor = teaOk and Theme.colors.textDark or Theme.colors.danger,
        })
        table.insert(orderWidgets, UI.Panel {
            flexDirection = "row", alignItems = "center", gap = 3,
            paddingHorizontal = 4, paddingVertical = 2,
            backgroundColor = teaOk and { 230, 242, 228, 255 } or { 250, 235, 232, 255 },
            borderRadius = 6,
            children = teaChildren,
        })
    end
    for _, oi in ipairs(customer.order.items) do
        local mi = Data.menuItems[oi.itemId]
        if mi then
            local canMake = not inventory or Data.canMake(oi.itemId, inventory)
            if not canMake then hasOutOfStock = true end
            local sub = (not canMake and inventory) and Data.findSubstitute(oi.itemId, inventory) or nil
            local itemChildren = {}
            if not canMake then table.insert(itemChildren, UI.Label { text = "\xe2\x9d\x8c", fontSize = 12 }) end
            table.insert(itemChildren, Comp.FoodIcon(oi.itemId, 56))
            local nameText = mi.name
            if not canMake then
                nameText = mi.name .. " \xe7\xbc\xba\xe8\xb4\xa7"
                if sub then nameText = nameText .. " \xe2\x86\x92" .. sub.name end
            end
            table.insert(itemChildren, UI.Label {
                text = nameText,
                fontSize = Theme.fontSize.small,
                fontColor = canMake and Theme.colors.textDark or Theme.colors.danger,
            })
            table.insert(orderWidgets, UI.Panel {
                flexDirection = "row", alignItems = "center", gap = 3,
                paddingHorizontal = 4, paddingVertical = 2,
                backgroundColor = canMake and { 230, 242, 228, 255 } or { 250, 235, 232, 255 },
                borderRadius = 6,
                children = itemChildren,
            })
        end
    end

    local cardChildren = {}

    -- 顾客语录气泡（古卷风：羊皮纸底）
    if not customer.served and cType.orderQuotes and #cType.orderQuotes > 0 then
        local quoteIdx = ((customer.index or 1) - 1) % #cType.orderQuotes + 1
        local quote = cType.orderQuotes[quoteIdx]
        table.insert(cardChildren, UI.Panel {
            width = "100%",
            padding = { 8, 12 },
            backgroundColor = Theme.colors.parchment,
            borderRadius = Theme.radius.sm,
            borderWidth = 1,
            borderColor = Theme.colors.border,
            children = {
                UI.Label {
                    text = "\xe2\x80\x9c" .. quote .. "\xe2\x80\x9d",
                    fontSize = Theme.fontSize.small,
                    fontColor = Theme.colors.textBody,
                },
            }
        })
    end

    -- 信息行
    table.insert(cardChildren, UI.Panel {
        flexDirection = "row", justifyContent = "space-between", alignItems = "center",
        children = {
            UI.Label {
                text = customer.emoji .. " " .. customer.name,
                fontSize = Theme.fontSize.heading,
                fontColor = Theme.colors.textDark,
            },
            Comp.Badge(
                customer.served and ("\xe2\x9c\x85 " .. (customer.strategyLabel or "\xe5\xb7\xb2\xe6\x9c\x8d\xe5\x8a\xa1")) or "\xf0\x9f\x94\x94 \xe7\xad\x89\xe5\xbe\x85\xe4\xb8\xad",
                customer.served and Theme.colors.primaryLight or Theme.colors.goldLight,
                customer.served and Theme.colors.primaryDark or Theme.colors.goldDark
            ),
        }
    })

    -- 订单（图标版，每项独占一行靠左）
    local orderColumnChildren = {
        UI.Label {
            text = "\xf0\x9f\x93\x9c \xe7\x82\xb9\xe5\x8d\x95:",
            fontSize = Theme.fontSize.body,
            fontColor = Theme.colors.textBody,
            marginBottom = 4,
        },
    }
    for _, ow in ipairs(orderWidgets) do
        table.insert(orderColumnChildren, ow)
    end
    table.insert(cardChildren, UI.Panel {
        width = "100%", flexDirection = "column",
        alignItems = "flex-start", gap = 6,
        children = orderColumnChildren,
    })

    -- 等待耐心进度条
    if not customer.served and customer.index and cType then
        local basePatience = cType.patience or 70
        local queueStress = math.max(0, (customer.index - 1) * 5)
        local patienceRatio = math.max(0, math.min(1, 1 - queueStress / 100))
        local patiencePercent = math.floor(patienceRatio * 100)

        local barColor
        if patienceRatio >= 0.6 then
            barColor = Theme.colors.success
        elseif patienceRatio >= 0.3 then
            barColor = Theme.colors.warning
        else
            barColor = Theme.colors.danger
        end

        local patienceDesc
        if patienceRatio >= 0.8 then
            patienceDesc = "心情不错"
        elseif patienceRatio >= 0.5 then
            patienceDesc = "还能等等"
        elseif patienceRatio >= 0.3 then
            patienceDesc = "有点不耐烦"
        else
            patienceDesc = "快要走了！"
        end

        table.insert(cardChildren, Comp.ProgressBar({
            label = "\xe2\x8f\xb3 耐心: " .. patienceDesc,
            value = patienceRatio,
            text = patiencePercent .. "%  (基础:" .. basePatience .. ")",
            color = barColor,
            height = 8,
        }))
    end

    -- 已服务结果
    if customer.served then
        table.insert(cardChildren, UI.Panel {
            width = "100%",
            flexDirection = "row", gap = 12, alignItems = "center",
            padding = { 6, 10 },
            backgroundColor = Theme.colors.parchment,
            borderRadius = Theme.radius.sm,
            children = {
                UI.Label {
                    text = "满意度: " .. customer.satisfaction,
                    fontSize = Theme.fontSize.body,
                    fontColor = Theme.satColor(customer.satisfaction),
                },
                UI.Label {
                    text = "\xf0\x9f\x92\xb0+" .. customer.income,
                    fontSize = Theme.fontSize.body,
                    fontColor = Theme.colors.gold,
                },
            }
        })
        table.insert(cardChildren, UI.Label {
            text = "\xe2\x80\x9c" .. customer.feedback .. "\xe2\x80\x9d",
            fontSize = Theme.fontSize.small,
            fontColor = Theme.colors.textLight,
            marginTop = 2,
        })
    end

    -- 策略按钮区（未服务时显示）
    if not customer.served and onServe then
        -- 按钮行1: 正常 + 加急
        table.insert(cardChildren, UI.Panel {
            width = "100%", flexDirection = "row", gap = 8, marginTop = 6,
            children = {
                UI.Button {
                    text = "\xf0\x9f\x8d\xbd\xef\xb8\x8f 正常上菜",
                    variant = "primary",
                    flex = 1,
                    fontSize = Theme.fontSize.body,
                    onClick = function(self) onServe(customer, "normal") end,
                },
                UI.Button {
                    text = "\xe2\x9a\xa1 加急出餐",
                    variant = "outline",
                    flex = 1,
                    fontSize = Theme.fontSize.body,
                    onClick = function(self) onServe(customer, "rush") end,
                },
            }
        })

        -- 按钮行2: 推荐替代 + 赠茶安抚
        local canGiftTea = false
        if inventory and customer.order.tea then
            local teaRecipe = Data.getRecipe(customer.order.tea)
            if teaRecipe then
                local ok = true
                for _, ing in ipairs(teaRecipe) do
                    if (inventory[ing.id] or 0) < ing.qty * 2 then
                        ok = false; break
                    end
                end
                canGiftTea = ok
            end
        end

        table.insert(cardChildren, UI.Panel {
            width = "100%", flexDirection = "row", gap = 8,
            children = {
                UI.Button {
                    text = "\xf0\x9f\x94\x84 推荐替代",
                    variant = hasOutOfStock and "outline" or "text",
                    flex = 1,
                    fontSize = Theme.fontSize.small,
                    fontColor = hasOutOfStock and Theme.colors.warning or Theme.colors.textLight,
                    onClick = function(self) onServe(customer, "substitute") end,
                },
                UI.Button {
                    text = "\xf0\x9f\x8d\xb5 赠茶安抚" .. (canGiftTea and "" or "(茶叶不足)"),
                    variant = canGiftTea and "outline" or "text",
                    flex = 1,
                    fontSize = Theme.fontSize.small,
                    fontColor = canGiftTea and Theme.colors.primary or Theme.colors.textLight,
                    disabled = not canGiftTea,
                    onClick = function(self) onServe(customer, "gift_tea") end,
                },
            }
        })

        -- 策略提示
        table.insert(cardChildren, UI.Label {
            text = hasOutOfStock
                and "\xf0\x9f\x92\xa1 有缺货菜品，试试「推荐替代」"
                or "\xf0\x9f\x92\xa1 加急: 等待+15 品质-8 | 赠茶: 茶+15 等待+10",
            fontSize = Theme.fontSize.tiny,
            fontColor = hasOutOfStock and Theme.colors.warning or Theme.colors.textLight,
        })
    end

    -- 卡片外框：金色边框 + 卡片暖白底
    return UI.Panel {
        width = "100%",
        padding = 14,
        backgroundColor = customer.served and Theme.colors.parchment or Theme.colors.bgCard,
        borderRadius = Theme.radius.md,
        borderWidth = customer.served and 1 or 2,
        borderColor = customer.served and Theme.colors.divider or Theme.colors.borderGold,
        gap = 8,
        marginBottom = 8,
        children = cardChildren,
    }
end

-- ============================================================================
-- 食材行（竹简风格）
-- ============================================================================

---@param ingId string
---@param currentQty number
---@param cash number
---@param onBuy function(ingId, qty)
---@param discount number|nil 采购折扣 0~1
---@return Widget
function Comp.IngredientRow(ingId, currentQty, cash, onBuy, discount)
    local ing = Data.ingredients[ingId]
    if not ing then return UI.Panel {} end

    local disc = discount or 0
    local unitCost = math.max(1, math.floor(ing.cost * (1 - disc)))
    local batchCost = unitCost * 5

    return UI.Panel {
        width = "100%",
        flexDirection = "row",
        alignItems = "center",
        padding = { 10, 12 },
        backgroundColor = Theme.colors.bgCard,
        borderRadius = Theme.radius.sm,
        borderWidth = 1,
        borderColor = Theme.colors.border,
        marginBottom = 6,
        gap = 8,
        children = {
            Comp.IngredientIcon(ingId, 56),
            UI.Label {
                text = ing.name,
                fontSize = Theme.fontSize.body,
                fontColor = Theme.colors.textDark,
                width = 60,
            },
            UI.Label {
                text = "¥" .. unitCost .. "/份",
                fontSize = Theme.fontSize.small,
                fontColor = disc > 0 and Theme.colors.success or Theme.colors.textLight,
                width = 65,
            },
            -- 库存数字带底色标签
            UI.Panel {
                paddingHorizontal = 6, paddingVertical = 2,
                borderRadius = 8,
                backgroundColor = currentQty > 0 and { 230, 245, 225, 255 } or { 255, 235, 230, 255 },
                children = {
                    UI.Label {
                        text = "存:" .. currentQty,
                        fontSize = Theme.fontSize.small,
                        fontColor = currentQty > 0 and Theme.colors.success or Theme.colors.danger,
                    },
                }
            },
            UI.Panel { flex = 1 },
            UI.Button {
                text = "+5 (¥" .. batchCost .. ")",
                variant = (cash >= batchCost) and "primary" or "text",
                fontSize = Theme.fontSize.small,
                disabled = cash < batchCost,
                onClick = function(self) onBuy(ingId, 5) end,
            },
        }
    }
end

-- ============================================================================
-- 事件卡片（卷轴风：暖黄底 + 金色边 + 红色强调）
-- ============================================================================

--- 随机事件卡片: 未解决时显示选项，已解决显示结果
---@param event table 事件数据
---@param onChoice function(choice) 选择回调
---@param resolved boolean 是否已解决
---@param feedback string|nil 解决反馈
---@return Widget
function Comp.EventCard(event, onChoice, resolved, feedback)
    if resolved then
        return UI.Panel {
            width = "100%",
            padding = 16,
            backgroundColor = { 230, 242, 230, 255 },
            borderRadius = Theme.radius.md,
            borderWidth = 1,
            borderColor = Theme.colors.primary,
            gap = 6,
            marginBottom = 12,
            children = {
                UI.Label {
                    text = event.emoji .. " " .. event.name .. " · 已处理",
                    fontSize = Theme.fontSize.heading,
                    fontColor = Theme.colors.primaryDark,
                },
                UI.Label {
                    text = feedback or "已处理。",
                    fontSize = Theme.fontSize.body,
                    fontColor = Theme.colors.textBody,
                },
            }
        }
    end

    -- 未解决: 卷轴风事件卡
    local cardChildren = {
        UI.Panel {
            flexDirection = "row", alignItems = "center", gap = 8,
            children = {
                UI.Panel {
                    width = 40, height = 40,
                    borderRadius = 20,
                    backgroundColor = Theme.colors.accent,
                    justifyContent = "center", alignItems = "center",
                    children = {
                        UI.Label { text = event.emoji, fontSize = 20 },
                    }
                },
                UI.Panel {
                    gap = 2,
                    children = {
                        UI.Label {
                            text = event.name,
                            fontSize = Theme.fontSize.heading,
                            fontColor = Theme.colors.primaryDark,
                        },
                        UI.Panel {
                            paddingHorizontal = 6, paddingVertical = 1,
                            borderRadius = 6,
                            backgroundColor = Theme.colors.accent,
                            children = {
                                UI.Label {
                                    text = "⚡ 随机事件",
                                    fontSize = Theme.fontSize.tiny,
                                    fontColor = Theme.colors.textWhite,
                                },
                            }
                        },
                    }
                },
            }
        },
        UI.Label {
            text = event.text,
            fontSize = Theme.fontSize.body,
            fontColor = Theme.colors.textBody,
        },
    }

    for i, choice in ipairs(event.choices) do
        local hints = {}
        if choice.effect.cash and choice.effect.cash ~= 0 then
            table.insert(hints, (choice.effect.cash > 0 and "💰+" or "💰") .. choice.effect.cash)
        end
        if choice.effect.reputation and choice.effect.reputation ~= 0 then
            table.insert(hints, (choice.effect.reputation > 0 and "⭐+" or "⭐") .. choice.effect.reputation)
        end
        if choice.effect.satisfaction and choice.effect.satisfaction ~= 0 then
            table.insert(hints, (choice.effect.satisfaction > 0 and "😊+" or "😊") .. choice.effect.satisfaction)
        end
        local hintText = #hints > 0 and (" (" .. table.concat(hints, " ") .. ")") or ""

        table.insert(cardChildren, UI.Button {
            text = choice.text .. hintText,
            variant = i == 1 and "primary" or "outline",
            width = "100%",
            fontSize = Theme.fontSize.body,
            onClick = function(self) onChoice(choice) end,
        })
    end

    return UI.Panel {
        width = "100%",
        padding = 16,
        backgroundColor = Theme.colors.parchment,
        borderRadius = Theme.radius.md,
        borderWidth = 2,
        borderColor = Theme.colors.gold,
        gap = 10,
        marginBottom = 12,
        children = cardChildren,
    }
end

-- ============================================================================
-- 信息卡片(通用)
-- ============================================================================

--- 通用数据行
function Comp.StatRow(label, value, color)
    return UI.Panel {
        width = "100%",
        flexDirection = "row",
        justifyContent = "space-between",
        alignItems = "center",
        paddingVertical = 6,
        borderBottomWidth = 1,
        borderColor = Theme.colors.divider,
        children = {
            UI.Label {
                text = label,
                fontSize = Theme.fontSize.body,
                fontColor = Theme.colors.textBody,
            },
            UI.Label {
                text = value,
                fontSize = Theme.fontSize.body,
                fontColor = color or Theme.colors.textDark,
            },
        }
    }
end

-- ============================================================================
-- 进度条（设计图 §6: 厨艺/满意度/收入/金币 进度条）
-- 支持: 标签 + 值文字 + 彩色填充条
-- ============================================================================

--- 通用进度条
---@param opts table { label:string, value:number(0-1), text:string, color:table|nil, height:number|nil, showPercent:boolean|nil }
---@return Widget
function Comp.ProgressBar(opts)
    local pct = math.max(0, math.min(1, opts.value or 0))
    local pctInt = math.floor(pct * 100)
    local barColor = opts.color or Theme.colors.primary
    local barH = opts.height or 12
    local rightText = opts.text or (pctInt .. "%")

    local children = {}

    -- 标签行: label ... value text
    if opts.label then
        table.insert(children, UI.Panel {
            width = "100%", flexDirection = "row",
            justifyContent = "space-between", alignItems = "center",
            marginBottom = 3,
            children = {
                UI.Label {
                    text = opts.label,
                    fontSize = Theme.fontSize.small,
                    fontColor = Theme.colors.textBody,
                },
                UI.Label {
                    text = rightText,
                    fontSize = Theme.fontSize.small,
                    fontColor = barColor,
                },
            }
        })
    end

    -- 进度槽
    table.insert(children, UI.Panel {
        width = "100%", height = barH,
        backgroundColor = Theme.colors.divider,
        borderRadius = math.floor(barH / 2),
        borderWidth = 1, borderColor = Theme.colors.border,
        overflow = "hidden",
        children = {
            UI.Panel {
                width = pctInt > 0 and (pctInt .. "%") or 1,
                height = "100%",
                backgroundColor = barColor,
                borderRadius = math.floor(barH / 2),
            },
        }
    })

    return UI.Panel {
        width = "100%", gap = 0,
        children = children,
    }
end

-- ============================================================================
-- 徽章/标签（设计图 §5: 新品/热卖/限定/免费/推荐 等）
-- 彩色药丸形标签
-- ============================================================================

--- 彩色徽章
---@param text string
---@param bgColor table|nil  背景色(默认 accent 红)
---@param fgColor table|nil  文字色(默认 textWhite)
---@param size string|nil    "sm"|"md"|"lg" (默认 "sm")
---@return Widget
function Comp.Badge(text, bgColor, fgColor, size)
    local sz = size or "sm"
    local fontSize = sz == "lg" and Theme.fontSize.body
                   or sz == "md" and Theme.fontSize.small
                   or Theme.fontSize.tiny
    local padH = sz == "lg" and 12 or sz == "md" and 8 or 6
    local padV = sz == "lg" and 5 or sz == "md" and 3 or 2

    return UI.Panel {
        paddingHorizontal = padH, paddingVertical = padV,
        borderRadius = 10,
        backgroundColor = bgColor or Theme.colors.accent,
        children = {
            UI.Label {
                text = text,
                fontSize = fontSize,
                fontColor = fgColor or Theme.colors.textWhite,
            },
        }
    }
end

-- ============================================================================
-- 标签页栏（设计图 §1: 点心/茶饮/商店/员工/装饰 Tab）
-- 水平排列，选中项高亮
-- ============================================================================

--- TabBar 标签栏
---@param tabs table { {id:string, label:string, emoji:string|nil}, ... }
---@param activeId string 当前选中的 tab id
---@param onChange function(tabId) 切换回调
---@return Widget
function Comp.TabBar(tabs, activeId, onChange)
    local children = {}
    for _, tab in ipairs(tabs) do
        local isActive = tab.id == activeId
        local label = (tab.emoji or "") .. " " .. tab.label
        table.insert(children, UI.Button {
            text = label,
            variant = "text",
            fontSize = Theme.fontSize.small,
            fontColor = isActive and Theme.colors.textWhite or Theme.colors.primaryDark,
            paddingHorizontal = 14, paddingVertical = 6,
            backgroundColor = isActive and Theme.colors.primary or { 210, 195, 160, 255 },
            borderRadius = 16,
            borderWidth = 0,
            onClick = function(self) onChange(tab.id) end,
        })
    end
    return UI.Panel {
        width = "100%", flexDirection = "row",
        flexWrap = "wrap",
        gap = 8, padding = { 8, 16 },
        backgroundColor = Theme.colors.parchment,
        borderBottomWidth = 1, borderColor = Theme.colors.border,
        children = children,
    }
end

-- ============================================================================
-- 星级评分（设计图 §7: 卡牌底部星级 ⭐⭐⭐）
-- ============================================================================

--- 星级显示
---@param star number 当前星级(1-5)
---@param maxStar number|nil 最大星级(默认5)
---@param size number|nil 字号(默认 14)
---@return Widget
function Comp.StarRating(star, maxStar, size)
    local mx = maxStar or 5
    local fs = size or 14
    local parts = {}
    for i = 1, mx do
        table.insert(parts, i <= star and "★" or "☆")
    end
    return UI.Label {
        text = table.concat(parts),
        fontSize = fs,
        fontColor = Theme.colors.gold,
    }
end

-- ============================================================================
-- 大卡片容器（设计图 §7: 统一卡片框架）
-- 带可选金色顶边、标题栏
-- ============================================================================

--- 卡片容器
---@param opts table { title:string|nil, emoji:string|nil, headerBg:table|nil, borderColor:table|nil, children:table }
---@return Widget
function Comp.Card(opts)
    local cardChildren = {}

    -- 可选标题头
    if opts.title then
        table.insert(cardChildren, UI.Panel {
            width = "100%", padding = { 8, 12 },
            backgroundColor = opts.headerBg or Theme.colors.primary,
            borderTopLeftRadius = Theme.radius.md,
            borderTopRightRadius = Theme.radius.md,
            flexDirection = "row", alignItems = "center", gap = 6,
            children = {
                opts.emoji and UI.Label { text = opts.emoji, fontSize = 16 } or nil,
                UI.Label {
                    text = opts.title,
                    fontSize = Theme.fontSize.body,
                    fontColor = Theme.colors.textWhite,
                },
            }
        })
    end

    -- 内容区
    table.insert(cardChildren, UI.Panel {
        width = "100%", padding = 14, gap = 6,
        children = opts.children,
    })

    return UI.Panel {
        width = "100%",
        backgroundColor = Theme.colors.bgCard,
        borderRadius = Theme.radius.md,
        borderWidth = 1,
        borderColor = opts.borderColor or Theme.colors.border,
        overflow = "hidden",
        children = cardChildren,
    }
end

-- ============================================================================
-- 装饰分隔线（设计图 §8: 古典卷轴分隔）
-- ============================================================================

--- 装饰分隔线
---@param style string|nil "gold"|"bamboo"|"simple" (默认 "gold")
---@return Widget
function Comp.Divider(style)
    local st = style or "gold"
    if st == "gold" then
        return UI.Panel {
            width = "100%", flexDirection = "row",
            alignItems = "center", gap = 8,
            marginVertical = 8,
            children = {
                UI.Panel { flex = 1, height = 1, backgroundColor = Theme.colors.border },
                UI.Label { text = "◆", fontSize = 10, fontColor = Theme.colors.gold },
                UI.Panel { width = 30, height = 2, backgroundColor = Theme.colors.gold },
                UI.Label { text = "◆", fontSize = 10, fontColor = Theme.colors.gold },
                UI.Panel { flex = 1, height = 1, backgroundColor = Theme.colors.border },
            }
        }
    elseif st == "bamboo" then
        return UI.Panel {
            width = "100%", flexDirection = "row",
            alignItems = "center", gap = 6,
            marginVertical = 6,
            children = {
                UI.Panel { flex = 1, height = 1, backgroundColor = Theme.colors.bamboo },
                UI.Label { text = "🎋", fontSize = 12 },
                UI.Panel { flex = 1, height = 1, backgroundColor = Theme.colors.bamboo },
            }
        }
    else
        return UI.Panel {
            width = "100%", height = 1,
            backgroundColor = Theme.colors.divider,
            marginVertical = 6,
        }
    end
end

-- ============================================================================
-- 资源图标路径映射
-- ============================================================================
Comp.icons = {
    gold        = "image/icon_gold_20260506053726.png",
    reputation  = "image/icon_reputation_20260506053737.png",
    staff       = "image/icon_staff_20260506053932.png",
    calendar    = "image/icon_calendar_20260506053943.png",
    inspiration = "image/icon_inspiration_20260506053713.png",
}

-- ============================================================================
-- 食物图标（图片 + emoji 兜底）
-- 在有 icon 字段时显示图片，否则回退到 emoji
-- ============================================================================

--- 食物/菜品图标
---@param itemId string 菜品 id
---@param size number|nil 尺寸（默认 36）
---@return Widget
function Comp.FoodIcon(itemId, size)
    local sz = size or 36
    local mi = Data.menuItems[itemId]
    if not mi then
        return UI.Panel { width = sz, height = sz }
    end

    if mi.icon then
        return UI.Panel {
            width = sz, height = sz,
            borderRadius = 6,
            backgroundColor = Theme.colors.parchment,
            backgroundImage = mi.icon,
            backgroundFit = "contain",
        }
    else
        return UI.Panel {
            width = sz, height = sz,
            borderRadius = 6,
            backgroundColor = Theme.colors.parchment,
            justifyContent = "center", alignItems = "center",
            children = {
                UI.Label { text = mi.emoji, fontSize = math.floor(sz * 0.6) },
            }
        }
    end
end

--- 食材图标（按分类显示图片，无图则回退 emoji）
---@param ingId string 食材 id
---@param size number|nil 尺寸（默认 36）
---@return Widget
function Comp.IngredientIcon(ingId, size)
    local sz = size or 36
    local ing = Data.ingredients[ingId]
    if not ing then
        return UI.Panel { width = sz, height = sz }
    end

    if ing.icon then
        return UI.Panel {
            width = sz, height = sz,
            borderRadius = 6,
            backgroundImage = ing.icon,
            backgroundFit = "contain",
        }
    else
        return UI.Panel {
            width = sz, height = sz,
            borderRadius = 6,
            backgroundColor = Theme.colors.parchment,
            justifyContent = "center", alignItems = "center",
            children = {
                UI.Label { text = ing.emoji, fontSize = math.floor(sz * 0.6) },
            }
        }
    end
end

--- 资源图标（小尺寸，用于资源栏）
---@param iconKey string 图标键名（gold/reputation/staff/calendar/inspiration）
---@param size number|nil 尺寸（默认 22）
---@return Widget
function Comp.ResourceIcon(iconKey, size)
    local sz = size or 22
    local path = Comp.icons[iconKey]
    if path then
        return UI.Panel {
            width = sz, height = sz,
            backgroundImage = path,
            backgroundFit = "contain",
        }
    else
        return UI.Panel { width = sz, height = sz }
    end
end

return Comp
