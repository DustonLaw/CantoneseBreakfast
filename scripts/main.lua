-- ============================================================================
-- 《一盅两件：广州早茶店》 - 入口文件
-- IAA 文字经营游戏 · Phase 3
-- ============================================================================

local UI = require("urhox-libs/UI")
local Router = require("UI.Router")
local GameState = require("Game.GameState")

-- 屏幕模块
local MainMenuScreen = require("UI.MainMenuScreen")
local PrepareScreen = require("UI.PrepareScreen")
local BusinessScreen = require("UI.BusinessScreen")
local SettlementScreen = require("UI.SettlementScreen")
local StaffScreen = require("UI.StaffScreen")
local FacilityScreen = require("UI.FacilityScreen")
local ResearchScreen = require("UI.ResearchScreen")
local CollectionScreen = require("UI.CollectionScreen")

-- ============================================================================
-- 生命周期
-- ============================================================================

function Start()
    graphics.windowTitle = "一盅两件：广州早茶店"
    math.randomseed(os.time())

    UI.Init({
        fonts = {
            { family = "sans", weights = {
                normal = "Fonts/MiSans-Regular.ttf",
            } }
        },
        scale = UI.Scale.DEFAULT,
    })

    Router.gameState = GameState.createNew()

    -- 注册所有屏幕
    Router.register("mainMenu", MainMenuScreen.build)
    Router.register("prepare", PrepareScreen.build)
    Router.register("business", BusinessScreen.build)
    Router.register("settlement", SettlementScreen.build)
    Router.register("staff", StaffScreen.build)
    Router.register("facility", FacilityScreen.build)
    Router.register("research", ResearchScreen.build)
    Router.register("collection", CollectionScreen.build)

    Router.navigate("mainMenu")

    SubscribeToEvent("Update", "HandleUpdate")

    print("=== 一盅两件：广州早茶店 · Phase 3 ===")
end

function Stop()
    UI.Shutdown()
end

-- ============================================================================
-- 更新循环: 营业倒计时
-- ============================================================================

local lastDisplayedSecond = -1

---@param eventType string
---@param eventData UpdateEventData
function HandleUpdate(eventType, eventData)
    local state = Router.gameState
    if not state or not state.businessRunning then return end

    local dt = eventData["TimeStep"]:GetFloat()
    state.businessTimeLeft = state.businessTimeLeft - dt

    -- 按整数秒局部更新计时器文字（避免重建整棵 UI 树导致闪烁）
    local curSecond = math.ceil(math.max(0, state.businessTimeLeft))
    if curSecond ~= lastDisplayedSecond then
        lastDisplayedSecond = curSecond
        if Router.currentScreen == "business" then
            BusinessScreen.updateTimer(state.businessTimeLeft)
        end
    end

    -- 时间到 → 自动结束
    if state.businessTimeLeft <= 0 then
        state.businessTimeLeft = 0
        state.businessRunning = false
        state.currentCustomerIdx = #state.todayCustomers + 1
        state.phase = "settlement"
        lastDisplayedSecond = -1
        Router.navigate("settlement")
    end
end
