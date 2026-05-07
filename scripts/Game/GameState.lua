-- ============================================================================
-- 游戏状态管理: 创建初始状态、存档、读档
-- Phase 3: 成就/每周任务/星级/天气/加权满意度
-- ============================================================================

local GameState = {}

--- 创建全新的游戏状态
---@return table
function GameState.createNew()
    return {
        -- 基础资源
        day = 1,
        cash = 500,
        reputation = 0,

        -- 库存: ingredient_id -> quantity
        inventory = {},

        -- 员工: 已雇佣的 staffId 列表
        hiredStaff = {},

        -- 设施: { facilityId = level } (不存在=未购买, 1+=已拥有)
        facilities = {},

        -- 灵感值(用于研发系统)
        inspiration = 0,

        -- 已研发解锁的菜品 { itemId = true }
        researchedItems = {},

        -- 图鉴: 记录曾做出的菜品 { itemId = true }
        discoveredItems = {},

        -- 章节进度
        currentChapter = 1,
        chapterRewardsClaimed = {},  -- { chapterId = true }

        -- 熟客: { customerTypeId = { visits=N, friendship=N } }
        regulars = {},

        -- 成就: { achievementId = true } 已解锁的成就
        achievementsUnlocked = {},

        -- 星级: { itemId = { served=N, star=1 } } 每道菜的累计数据
        starLevels = {},

        -- 统计数据(永久累计)
        stats = {
            fullOrderCount = 0,    -- 完成的含茶+2点心的完整订单数
            refillEventDone = false, -- 是否处理过续水事件
            perfectDays = 0,        -- 满服务无差评的天数
            totalEventsResolved = 0, -- 累计处理的事件数
        },

        -- 每周任务进度
        weeklyProgress = {},       -- { questId = currentValue }
        weeklyClaimed = {},        -- { questId = true }
        weekStartDay = 1,          -- 本周起始天数(每7天重置)

        -- 天气
        todayWeather = nil,        -- 今日天气数据

        -- 章节引导(是否已看过当前章节引导)
        chapterIntroShown = {},    -- { chapterOrder = true }

        -- 当日营业数据(每天重置)
        todayCustomers = {},
        currentCustomerIdx = 0,
        todayIncome = 0,
        todayExpense = 0,
        todayServed = 0,
        todayBadReviews = 0,
        todayGoodReviews = 0,
        todayFeedbacks = {},

        -- 事件系统
        eventRolled = false,
        todayEvent = nil,          -- 今日事件数据(从Data.events复制)
        eventResolved = false,
        eventFeedback = nil,
        todayEventSatBonus = 0,    -- 事件带来的满意度全局加成

        -- 每日任务
        questProgress = {},        -- { questId = currentValue }
        questsClaimed = {},        -- { questId = true }

        -- 损耗记录(开店时计算)
        todaySpoilage = {},        -- { ingId = qty spoiled }
        todaySpoilTotal = 0,       -- 损耗总价值

        -- 灵感获得追踪
        todayInspirationEarned = 0,

        -- 热门菜追踪 { itemId = count }
        todayItemServed = {},

        -- 营业倒计时(秒)
        businessDuration = 60,
        businessTimeLeft = 0,
        businessRunning = false,

        -- 游戏阶段
        phase = "mainMenu",
    }
end

--- 重置每日数据(新的一天开始)
---@param state table
function GameState.resetDay(state)
    state.todayCustomers = {}
    state.currentCustomerIdx = 0
    state.todayIncome = 0
    state.todayExpense = 0
    state.todayServed = 0
    state.todayBadReviews = 0
    state.todayGoodReviews = 0
    state.todayFeedbacks = {}

    -- 事件重置
    state.eventRolled = false
    state.todayEvent = nil
    state.eventResolved = false
    state.eventFeedback = nil
    state.todayEventSatBonus = 0

    -- 任务重置
    state.questProgress = {}
    state.questsClaimed = {}

    -- 损耗/灵感/热门重置
    state.todaySpoilage = {}
    state.todaySpoilTotal = 0
    state.todayInspirationEarned = 0
    state.todayItemServed = {}

    -- 营业时长: 60s基础 + 每天+5s, 上限120s
    state.businessDuration = math.min(60 + (state.day - 1) * 5, 120)
    state.businessTimeLeft = 0
    state.businessRunning = false

    -- 天气重置(每天新天气)
    state.todayWeather = nil

    -- 每周任务重置(每7天)
    if (state.day - state.weekStartDay) >= 7 then
        state.weeklyProgress = {}
        state.weeklyClaimed = {}
        state.weekStartDay = state.day
    end

    -- 今日新菜品追踪(用于每周任务)
    state.todayNewItems = {}
end

--- 保存游戏(持久化字段)
---@param state table
function GameState.save(state)
    local saveData = {
        day = state.day,
        cash = state.cash,
        reputation = state.reputation,
        inventory = state.inventory,
        hiredStaff = state.hiredStaff,
        facilities = state.facilities,
        inspiration = state.inspiration,
        researchedItems = state.researchedItems,
        discoveredItems = state.discoveredItems,
        currentChapter = state.currentChapter,
        chapterRewardsClaimed = state.chapterRewardsClaimed,
        regulars = state.regulars,
        -- Phase 3 新增
        achievementsUnlocked = state.achievementsUnlocked,
        starLevels = state.starLevels,
        stats = state.stats,
        weeklyProgress = state.weeklyProgress,
        weeklyClaimed = state.weeklyClaimed,
        weekStartDay = state.weekStartDay,
        chapterIntroShown = state.chapterIntroShown,
    }
    local file = File("save.json", FILE_WRITE)
    if file:IsOpen() then
        file:WriteString(cjson.encode(saveData))
        file:Close()
        print("[GameState] saved: day=" .. state.day .. " cash=" .. state.cash)
    end
end

--- 读取存档
---@return table|nil
function GameState.load()
    if not fileSystem:FileExists("save.json") then return nil end
    local file = File("save.json", FILE_READ)
    if not file:IsOpen() then return nil end
    local content = file:ReadString()
    file:Close()
    local ok, saveData = pcall(cjson.decode, content)
    if not ok then
        print("[GameState] load failed: invalid JSON")
        return nil
    end
    local state = GameState.createNew()
    state.day = saveData.day or 1
    state.cash = saveData.cash or 500
    state.reputation = saveData.reputation or 0
    state.inventory = saveData.inventory or {}
    state.hiredStaff = saveData.hiredStaff or {}
    state.facilities = saveData.facilities or {}
    state.inspiration = saveData.inspiration or 0
    state.researchedItems = saveData.researchedItems or {}
    state.discoveredItems = saveData.discoveredItems or {}
    state.currentChapter = saveData.currentChapter or 1
    state.chapterRewardsClaimed = saveData.chapterRewardsClaimed or {}
    state.regulars = saveData.regulars or {}
    -- Phase 3 新增
    state.achievementsUnlocked = saveData.achievementsUnlocked or {}
    state.starLevels = saveData.starLevels or {}
    state.stats = saveData.stats or { fullOrderCount = 0, refillEventDone = false, perfectDays = 0, totalEventsResolved = 0 }
    state.weeklyProgress = saveData.weeklyProgress or {}
    state.weeklyClaimed = saveData.weeklyClaimed or {}
    state.weekStartDay = saveData.weekStartDay or 1
    state.chapterIntroShown = saveData.chapterIntroShown or {}
    print("[GameState] loaded: day=" .. state.day .. " cash=" .. state.cash)
    return state
end

return GameState
