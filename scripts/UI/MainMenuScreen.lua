-- ============================================================================
-- 主菜单屏幕（古典茶楼风）
-- ============================================================================

local UI = require("urhox-libs/UI")
local Theme = require("UI.Theme")
local Comp = require("UI.Components")
local Data = require("Data.DimSumData")
local GameState = require("Game.GameState")

local MainMenu = {}

--- 构建主菜单 UI 树
---@param state table gameState
---@param router table Router
---@return Widget
function MainMenu.build(state, router)
    local hasSave = fileSystem:FileExists("save.json")

    local menuChildren = {
        -- 茶壶图标
        UI.Label { text = "🍵", fontSize = 52, textAlign = "center" },
        -- 标题（金色 + 竹绿）
        UI.Label {
            text = "一盅两件",
            fontSize = 30, fontColor = Theme.colors.gold, textAlign = "center",
        },
        UI.Label {
            text = "广州早茶店",
            fontSize = 20, fontColor = Theme.colors.primary, textAlign = "center",
        },
        -- 古典装饰分隔线
        Comp.Divider("gold"),
        UI.Label {
            text = "从西关街口的小茶档开始",
            fontSize = Theme.fontSize.body,
            fontColor = Theme.colors.textLight, textAlign = "center",
        },
        UI.Label {
            text = "把一盅两件做成城市名片",
            fontSize = Theme.fontSize.body,
            fontColor = Theme.colors.textLight, textAlign = "center",
            marginBottom = 16,
        },
        -- 新游戏（金边按钮）
        UI.Button {
            text = "🏪 新游戏",
            variant = "primary", width = 220, height = 48,
            fontSize = Theme.fontSize.heading,
            onClick = function(self)
                local newState = GameState.createNew()
                for k in pairs(router.gameState) do router.gameState[k] = nil end
                for k, v in pairs(newState) do router.gameState[k] = v end
                router.gameState.phase = "prepare"
                router.navigate("prepare")
            end,
        },
    }

    -- 继续游戏 + 存档预览
    if hasSave then
        local save = GameState.load()
        table.insert(menuChildren, UI.Button {
            text = "📖 继续游戏",
            variant = "outline", width = 220, height = 48,
            fontSize = Theme.fontSize.heading,
            onClick = function(self)
                if save then
                    for k in pairs(router.gameState) do router.gameState[k] = nil end
                    for k, v in pairs(save) do router.gameState[k] = v end
                    router.gameState.phase = "prepare"
                    router.navigate("prepare")
                end
            end,
        })

        -- 存档进度预览
        if save then
            -- 图鉴完成度
            local totalItems = 0
            local discoveredCount = 0
            for _ in pairs(Data.menuItems) do totalItems = totalItems + 1 end
            if save.discoveredItems then
                for _ in pairs(save.discoveredItems) do discoveredCount = discoveredCount + 1 end
            end
            -- 章节信息
            local chapterName = "第1章"
            for _, ch in ipairs(Data.chapters) do
                if ch.order == (save.currentChapter or 1) then
                    chapterName = ch.name
                    break
                end
            end

            table.insert(menuChildren, UI.Panel {
                width = "100%", padding = { 10, 14 },
                backgroundColor = Theme.colors.parchment,
                borderRadius = Theme.radius.sm,
                borderWidth = 1, borderColor = Theme.colors.border,
                gap = 6,
                children = {
                    -- 存档概要
                    UI.Panel {
                        width = "100%", flexDirection = "row",
                        justifyContent = "space-between", alignItems = "center",
                        children = {
                            UI.Label {
                                text = "📅 第" .. (save.day or 1) .. "天",
                                fontSize = Theme.fontSize.small,
                                fontColor = Theme.colors.textBody,
                            },
                            UI.Label {
                                text = "💰" .. (save.cash or 0) .. "  ⭐" .. (save.reputation or 0),
                                fontSize = Theme.fontSize.small,
                                fontColor = Theme.colors.gold,
                            },
                        }
                    },
                    -- 章节标签
                    UI.Panel {
                        flexDirection = "row", gap = 6, alignItems = "center",
                        children = {
                            Comp.Badge("📖 " .. chapterName, Theme.colors.primary, nil, "sm"),
                            Comp.Badge("🍽️ " .. discoveredCount .. "/" .. totalItems, Theme.colors.goldDark, nil, "sm"),
                        }
                    },
                    -- 图鉴进度条
                    Comp.ProgressBar({
                        label = "图鉴收集",
                        value = totalItems > 0 and discoveredCount / totalItems or 0,
                        text = discoveredCount .. "/" .. totalItems,
                        color = Theme.colors.primary,
                        height = 8,
                    }),
                }
            })
        end
    end

    return UI.Panel {
        width = "100%", height = "100%",
        backgroundColor = Theme.colors.bgMain,
        justifyContent = "center", alignItems = "center",
        children = {
            -- 主卡片（卷轴风：金色边框 + 米白底）
            UI.Panel {
                width = "90%", maxWidth = 400,
                padding = 40, gap = 14,
                backgroundColor = Theme.colors.bgCard,
                borderRadius = Theme.radius.lg,
                borderWidth = 2, borderColor = Theme.colors.borderGold,
                alignItems = "center", overflow = "hidden",
                children = menuChildren,
            },
            UI.Label {
                text = "v0.3 · Phase 3",
                fontSize = Theme.fontSize.tiny,
                fontColor = Theme.colors.textLight, marginTop = 20,
            },
        }
    }
end

return MainMenu
