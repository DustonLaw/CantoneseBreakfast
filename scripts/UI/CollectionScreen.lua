-- ============================================================================
-- 图鉴界面: 菜品(含星级) + 熟客档案 + 成就展示
-- Phase 3: 星级 / 成就
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Data = require("Data.DimSumData")
local Comp = require("UI.Components")

local Collection = {}

--- 构建图鉴界面 UI 树
---@param state table gameState
---@param router table Router
---@return Widget
function Collection.build(state, router)
    local scrollContent = {}

    -- ============================================================
    -- 统计摘要
    -- ============================================================
    local totalItems = 0
    local discoveredCount = 0
    for _ in pairs(Data.menuItems) do totalItems = totalItems + 1 end
    if state.discoveredItems then
        for _ in pairs(state.discoveredItems) do discoveredCount = discoveredCount + 1 end
    end
    local achTotal = #Data.achievements
    local achUnlocked = 0
    if state.achievementsUnlocked then
        for _ in pairs(state.achievementsUnlocked) do achUnlocked = achUnlocked + 1 end
    end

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
                    UI.Label { text = "📖", fontSize = 32 },
                    UI.Panel {
                        gap = 2,
                        children = {
                            UI.Panel {
                                flexDirection = "row", gap = 8, alignItems = "center",
                                children = {
                                    Comp.Badge("图鉴 " .. discoveredCount .. "/" .. totalItems, Theme.colors.primary),
                                    Comp.Badge("成就 " .. achUnlocked .. "/" .. achTotal, Theme.colors.gold, Theme.colors.textWhite),
                                }
                            },
                            Comp.ProgressBar({
                                label = "收集进度",
                                value = totalItems > 0 and discoveredCount / totalItems or 0,
                                text = math.floor(totalItems > 0 and discoveredCount / totalItems * 100 or 0) .. "%",
                                color = Theme.colors.primary,
                                height = 8,
                            }),
                        }
                    },
                }
            },
        }
    })

    -- ============================================================
    -- 成就展示
    -- ============================================================
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 0, 16, 4, 16 },
        children = { Comp.SectionTitle("成就", "🏆") },
    })

    for _, ach in ipairs(Data.achievements) do
        local unlocked = state.achievementsUnlocked and state.achievementsUnlocked[ach.id]

        local rewardParts = {}
        if ach.reward.cash then table.insert(rewardParts, "💰" .. ach.reward.cash) end
        if ach.reward.reputation then table.insert(rewardParts, "⭐" .. ach.reward.reputation) end
        if ach.reward.inspiration then table.insert(rewardParts, "💡" .. ach.reward.inspiration) end

        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = { 0, 16, 6, 16 },
            children = {
                UI.Panel {
                    width = "100%", padding = 12,
                    backgroundColor = unlocked and Theme.colors.parchment or Theme.colors.bgCard,
                    borderRadius = Theme.radius.sm,
                    borderWidth = 1,
                    borderColor = unlocked and Theme.colors.borderGold or Theme.colors.divider,
                    flexDirection = "row", alignItems = "center", gap = 10,
                    children = {
                        UI.Label {
                            text = unlocked and ach.emoji or "🔒",
                            fontSize = 24,
                        },
                        UI.Panel {
                            flex = 1, flexShrink = 1, gap = 2,
                            children = {
                                UI.Label {
                                    text = unlocked and ach.name or "???",
                                    fontSize = Theme.fontSize.body,
                                    fontColor = unlocked and Theme.colors.textDark or Theme.colors.textLight,
                                },
                                UI.Label {
                                    text = unlocked and ach.desc or "达成条件后解锁",
                                    fontSize = Theme.fontSize.tiny,
                                    fontColor = Theme.colors.textLight,
                                },
                            }
                        },
                        UI.Label {
                            text = unlocked and "✅" or table.concat(rewardParts, " "),
                            fontSize = Theme.fontSize.tiny,
                            fontColor = unlocked and Theme.colors.success or Theme.colors.textLight,
                        },
                    }
                },
            }
        })
    end

    -- ============================================================
    -- 菜品图鉴 (含星级)
    -- ============================================================
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 12, 16, 4, 16 },
        children = { Comp.SectionTitle("菜品图鉴", "🍽️") },
    })

    for _, itemId in ipairs(Data.menuOrder) do
        local item = Data.menuItems[itemId]
        if not item then goto continue_item end

        local discovered = state.discoveredItems and state.discoveredItems[itemId]
        local researched = state.researchedItems and state.researchedItems[itemId]

        local cardChildren = {}

        -- 第一行: 名称 + 状态 + 星级
        local statusParts = {}
        if discovered then table.insert(statusParts, "✅") end
        if researched then table.insert(statusParts, "🔬") end

        table.insert(cardChildren, UI.Panel {
            flexDirection = "row", justifyContent = "space-between", alignItems = "center",
            children = {
                UI.Panel {
                    flexDirection = "row", alignItems = "center", gap = 6,
                    children = {
                        discovered and Comp.FoodIcon(itemId, 56) or UI.Label { text = "\xe2\x9d\x93", fontSize = 42 },
                        UI.Label {
                            text = discovered and item.name or "???",
                            fontSize = Theme.fontSize.heading,
                            fontColor = discovered and Theme.colors.textDark or Theme.colors.textLight,
                        },
                    }
                },
                UI.Panel {
                    flexDirection = "row", alignItems = "center", gap = 6,
                    children = {
                        (discovered and item.category ~= "tea" and state.starLevels and state.starLevels[itemId])
                            and Comp.StarRating(Data.getStarLevel(state.starLevels[itemId].served or 0).star, 5, 12)
                            or UI.Panel {},
                        UI.Label {
                            text = #statusParts > 0 and table.concat(statusParts, " ") or "🔒",
                            fontSize = Theme.fontSize.tiny,
                            fontColor = discovered and Theme.colors.success or Theme.colors.textLight,
                        },
                    }
                },
            }
        })

        if discovered then
            table.insert(cardChildren, UI.Label {
                text = item.desc,
                fontSize = Theme.fontSize.small,
                fontColor = Theme.colors.textBody,
            })
            if item.story then
                table.insert(cardChildren, UI.Label {
                    text = "\xe2\x80\x9c" .. item.story .. "\xe2\x80\x9d",
                    fontSize = Theme.fontSize.small,
                    fontColor = Theme.colors.primaryDark,
                    marginTop = 2,
                })
            end

            -- 属性行
            local infoChildren = {}
            table.insert(infoChildren, UI.Label {
                text = "💰 售价: ¥" .. item.price .. "  ⭐ 品质: " .. item.baseQuality,
                fontSize = Theme.fontSize.tiny,
                fontColor = Theme.colors.textBody,
            })

            -- 星级详情 + 进度条
            if item.category ~= "tea" and state.starLevels and state.starLevels[itemId] then
                local data = state.starLevels[itemId]
                local sl = Data.getStarLevel(data.served or 0)
                local nextStar = nil
                for _, s in ipairs(Data.starLevels) do
                    if s.star == sl.star + 1 then nextStar = s; break end
                end
                local served = data.served or 0
                local maxServed = nextStar and nextStar.minServed or served
                local progressVal = maxServed > 0 and served / maxServed or 1
                local rightText = nextStar
                    and (served .. "/" .. maxServed .. "份")
                    or (served .. "份 已满星")

                table.insert(infoChildren, Comp.ProgressBar({
                    label = "📊 售出进度" .. (sl.qualityBonus > 0 and (" 品质+" .. sl.qualityBonus) or ""),
                    value = progressVal,
                    text = rightText,
                    color = Theme.colors.primaryLight,
                    height = 6,
                }))
            end

            if item.category ~= "tea" then
                table.insert(infoChildren, UI.Label {
                    text = "📅 解锁: 第" .. item.unlockDay .. "天",
                    fontSize = Theme.fontSize.tiny,
                    fontColor = Theme.colors.textLight,
                })
            end
            if item.requireFacility then
                local facDef = Data.facilityDefs[item.requireFacility]
                if facDef then
                    table.insert(infoChildren, UI.Label {
                        text = "🔧 需要: " .. facDef.name,
                        fontSize = Theme.fontSize.tiny,
                        fontColor = Theme.colors.textLight,
                    })
                end
            end

            local recipe = Data.recipes[itemId]
            if recipe then
                local parts = {}
                for _, ing in ipairs(recipe) do
                    local ingDef = Data.ingredients[ing.id]
                    if ingDef then
                        table.insert(parts, ingDef.name .. "×" .. ing.qty)
                    end
                end
                table.insert(infoChildren, UI.Label {
                    text = "🧂 配方: " .. table.concat(parts, " "),
                    fontSize = Theme.fontSize.tiny,
                    fontColor = Theme.colors.textBody,
                })
            end

            table.insert(cardChildren, UI.Panel {
                marginTop = 4, gap = 2,
                children = infoChildren,
            })
        else
            table.insert(cardChildren, UI.Label {
                text = "尚未服务过这道菜品，服务一次即可解锁图鉴。",
                fontSize = Theme.fontSize.tiny,
                fontColor = Theme.colors.textLight,
            })
        end

        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = { 0, 16, 6, 16 },
            children = {
                UI.Panel {
                    width = "100%", padding = 14,
                    backgroundColor = discovered and Theme.colors.bgCard or Theme.colors.parchment,
                    borderRadius = Theme.radius.md,
                    borderWidth = 1,
                    borderColor = discovered and Theme.colors.border or Theme.colors.divider,
                    gap = 4,
                    children = cardChildren,
                },
            }
        })

        ::continue_item::
    end

    -- ============================================================
    -- 熟客档案 (修复: 使用 state.regulars)
    -- ============================================================
    table.insert(scrollContent, UI.Panel {
        width = "100%", padding = { 12, 16, 0, 16 },
        children = { Comp.SectionTitle("熟客档案", "👥") },
    })

    local customerIds = {
        "old_neighbor", "tourist", "family", "retiree_opera",
        "student", "office_worker", "business", "food_kol",
    }
    for _, custId in ipairs(customerIds) do
        local ct = Data.customerTypes[custId]
        if not ct then goto continue_cust end

        local unlocked = state.day >= ct.unlockDay

        -- 使用 state.regulars (修复之前的 state.regularCustomers bug)
        local totalVisits = 0
        local totalFriendship = 0
        if state.regulars and state.regulars[custId] then
            totalVisits = state.regulars[custId].visits or 0
            totalFriendship = state.regulars[custId].friendship or 0
        end

        local regLevel = Data.getRegularLevel(totalVisits, totalFriendship)

        local custChildren = {}

        table.insert(custChildren, UI.Panel {
            flexDirection = "row", justifyContent = "space-between", alignItems = "center",
            children = {
                UI.Label {
                    text = unlocked and (ct.emoji .. " " .. ct.name) or "❓ ???",
                    fontSize = Theme.fontSize.heading,
                    fontColor = unlocked and Theme.colors.textDark or Theme.colors.textLight,
                },
                UI.Label {
                    text = unlocked and ("🔓 第" .. ct.unlockDay .. "天解锁") or ("🔒 第" .. ct.unlockDay .. "天"),
                    fontSize = Theme.fontSize.tiny,
                    fontColor = unlocked and Theme.colors.success or Theme.colors.textLight,
                },
            }
        })

        if unlocked then
            table.insert(custChildren, UI.Label {
                text = ct.desc,
                fontSize = Theme.fontSize.small,
                fontColor = Theme.colors.textBody,
            })

            -- 偏好信息
            local prefItems = {}
            for _, pid in ipairs(ct.preferredItems) do
                local mi = Data.menuItems[pid]
                if mi then table.insert(prefItems, mi.emoji .. mi.name) end
            end
            local prefTea = Data.menuItems[ct.preferredTea]
            local teaStr = prefTea and (prefTea.emoji .. prefTea.name) or "?"

            table.insert(custChildren, UI.Panel {
                marginTop = 4, gap = 2,
                children = {
                    UI.Label {
                        text = "💰 消费力: " .. ct.spendingPower .. "  ⏳ 耐心: " .. ct.patience,
                        fontSize = Theme.fontSize.tiny,
                        fontColor = Theme.colors.textBody,
                    },
                    UI.Label {
                        text = "🍵 爱喝: " .. teaStr,
                        fontSize = Theme.fontSize.tiny,
                        fontColor = Theme.colors.textBody,
                    },
                    UI.Label {
                        text = "🥟 爱吃: " .. table.concat(prefItems, " "),
                        fontSize = Theme.fontSize.tiny,
                        fontColor = Theme.colors.textBody,
                    },
                }
            })

            -- 熟客统计
            if totalVisits > 0 then
                table.insert(custChildren, UI.Panel {
                    marginTop = 4,
                    padding = { 6, 8 },
                    backgroundColor = Theme.colors.parchment,
                    borderRadius = Theme.radius.sm,
                    gap = 6,
                    children = {
                        UI.Panel {
                            flexDirection = "row", gap = 8, alignItems = "center",
                            children = {
                                Comp.Badge(
                                    "🏅 " .. regLevel.name .. " Lv." .. regLevel.level,
                                    Theme.colors.primary
                                ),
                                Comp.Badge(
                                    "来访" .. totalVisits .. "次",
                                    Theme.colors.gold, Theme.colors.textWhite
                                ),
                                Comp.Badge(
                                    "好感" .. totalFriendship,
                                    Theme.colors.primaryLight, Theme.colors.textWhite
                                ),
                            }
                        },
                    }
                })
            end
        else
            table.insert(custChildren, UI.Label {
                text = "经营到第" .. ct.unlockDay .. "天解锁此顾客类型。",
                fontSize = Theme.fontSize.tiny,
                fontColor = Theme.colors.textLight,
            })
        end

        table.insert(scrollContent, UI.Panel {
            width = "100%", padding = { 0, 16, 6, 16 },
            children = {
                UI.Panel {
                    width = "100%", padding = 14,
                    backgroundColor = unlocked and Theme.colors.bgCard or Theme.colors.parchment,
                    borderRadius = Theme.radius.md,
                    borderWidth = 1,
                    borderColor = unlocked and Theme.colors.border or Theme.colors.divider,
                    gap = 4,
                    children = custChildren,
                },
            }
        })

        ::continue_cust::
    end

    -- 底部留白
    table.insert(scrollContent, UI.Panel { width = "100%", height = 24 })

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
            Comp.TitleBar("📖 茶楼图鉴", function() router.navigate("prepare") end),
            sv,
        }
    }
end

return Collection
