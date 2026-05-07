-- ============================================================================
-- 营业日模拟: 生成顾客、计算满意度、结算、事件、任务
-- Phase 3: 加权满意度 / 星级 / 天气 / 成就 / 特殊机制
-- ============================================================================

local Data = require("Data.DimSumData")

local DaySim = {}

-- ============================================================================
-- 食材隔日损耗
-- ============================================================================

--- 计算并应用食材损耗(在每天备料前调用)
---@param state table gameState
function DaySim.applySpoilage(state)
    if state.day <= 1 then return end  -- 第一天无损耗

    local spoilRate = Data.getSpoilRate(state.facilities)
    local spoilage = {}
    local totalLoss = 0

    for ingId, qty in pairs(state.inventory) do
        if qty > 0 then
            local ing = Data.ingredients[ingId]
            if ing and ing.category ~= "tea" then  -- 茶叶不损耗
                local lost = math.floor(qty * spoilRate)
                if lost > 0 then
                    state.inventory[ingId] = qty - lost
                    spoilage[ingId] = lost
                    totalLoss = totalLoss + lost * ing.cost
                end
            end
        end
    end

    state.todaySpoilage = spoilage
    state.todaySpoilTotal = totalLoss
end

-- ============================================================================
-- 舒适度
-- ============================================================================

--- 计算舒适度得分(0~100)
---@param state table
---@return number
function DaySim.getComfortScore(state)
    local comfort = Data.calcComfort(state.facilities)
    -- 映射到 0-100: 基础10 + 设施加成, 上限100
    return math.min(comfort, 100)
end

-- ============================================================================
-- 顾客生成
-- ============================================================================

--- 按权重随机选择顾客类型
---@param day number
---@return string customer type id
local function rollCustomerType(day)
    local weights = Data.getCustomerWeights(day)
    if #weights == 0 then return "old_neighbor" end
    local totalWeight = 0
    for _, w in ipairs(weights) do
        totalWeight = totalWeight + w.weight
    end
    local roll = math.random(1, totalWeight)
    local acc = 0
    for _, w in ipairs(weights) do
        acc = acc + w.weight
        if roll <= acc then return w.id end
    end
    return weights[1].id
end

--- 为顾客生成订单(考虑解锁状态和特殊机制)
---@param customerType table
---@param day number
---@param facilities table
---@return table order
local function generateOrder(customerType, day, facilities)
    local order = {
        tea = customerType.preferredTea,
        items = {},
    }

    -- 获取已解锁的菜品集合
    local unlockedSet = {}
    local unlocked = Data.getUnlockedMenuItems(day, facilities)
    for _, id in ipairs(unlocked) do
        unlockedSet[id] = true
    end

    -- 从偏好列表中筛选已解锁的非茶点心
    local available = {}
    for _, itemId in ipairs(customerType.preferredItems) do
        local item = Data.menuItems[itemId]
        if item and item.category ~= "tea" and unlockedSet[itemId] then
            table.insert(available, itemId)
        end
    end

    -- 如果偏好列表中没有解锁的，从所有已解锁中随机
    if #available == 0 then
        for _, itemId in ipairs(unlocked) do
            local item = Data.menuItems[itemId]
            if item and item.category ~= "tea" then
                table.insert(available, itemId)
            end
        end
    end

    -- 打乱
    for i = #available, 2, -1 do
        local j = math.random(1, i)
        available[i], available[j] = available[j], available[i]
    end

    -- 取点心数量: 默认1-2, 家庭客2-3(大单机制)
    local minCount, maxCount = 1, 2
    if customerType.specialMechanic == "large_order" then
        minCount, maxCount = 2, 3
    end
    local count = math.min(math.random(minCount, maxCount), #available)
    for i = 1, count do
        table.insert(order.items, { itemId = available[i], qty = 1 })
    end

    return order
end

--- 生成今日顾客列表(受天气影响)
---@param state table gameState
---@return table customers
function DaySim.generateCustomers(state)
    -- 基础顾客数: 3起步，每2天+1，上限8
    local baseCount = math.min(3 + math.floor(state.day / 2), 8)

    -- 天气影响客流
    local weather = state.todayWeather
    local flowMult = 1.0
    local patienceMod = 0
    if weather then
        flowMult = weather.flowMult or 1.0
        patienceMod = weather.patienceMod or 0
    end

    local count = math.max(2, math.floor(baseCount * flowMult))
    local customers = {}

    for i = 1, count do
        local typeId = rollCustomerType(state.day)
        local cType = Data.customerTypes[typeId]
        local order = generateOrder(cType, state.day, state.facilities)

        -- 基础耐心 + 天气修正
        local patience = (cType.patience or 70) + patienceMod

        table.insert(customers, {
            index = i,
            typeId = typeId,
            name = cType.name,
            emoji = cType.emoji,
            order = order,
            served = false,
            satisfaction = 0,
            income = 0,
            feedback = "",
            canServe = true,
            patience = patience,  -- 实际耐心值(含天气修正)
        })
    end

    return customers
end

-- ============================================================================
-- 服务顾客 (Phase 3: 加权满意度公式)
-- ============================================================================

--- 计算员工被动加成
---@param state table
---@param customer table
---@return number staffBonus, number waitReduce
local function calcStaffBonus(state, customer)
    local bonus = 0
    local waitReduce = 0
    if not state.hiredStaff then return 0, 0 end
    for _, staffId in ipairs(state.hiredStaff) do
        local staffDef = Data.staffDefs[staffId]
        if staffDef then
            for _, skill in ipairs(staffDef.skills) do
                local eff = skill.effect
                if eff.teaBonus then
                    bonus = bonus + eff.teaBonus
                end
                if eff.itemBonus then
                    for _, orderItem in ipairs(customer.order.items) do
                        if eff.itemBonus[orderItem.itemId] then
                            bonus = bonus + eff.itemBonus[orderItem.itemId]
                        end
                    end
                end
                if eff.waitReduce then
                    waitReduce = waitReduce + eff.waitReduce
                end
            end
        end
    end
    return bonus, math.min(waitReduce, 0.5)
end

--- 计算采购折扣(员工技能)
---@param state table
---@return number discount (0~1)
function DaySim.getPurchaseDiscount(state)
    local discount = 0
    if not state.hiredStaff then return 0 end
    for _, staffId in ipairs(state.hiredStaff) do
        local staffDef = Data.staffDefs[staffId]
        if staffDef then
            for _, skill in ipairs(staffDef.skills) do
                if skill.effect.costReduce then
                    discount = discount + skill.effect.costReduce
                end
            end
        end
    end
    return math.min(discount, 0.3)  -- 上限30%
end

--- 服务单个顾客，返回满意度/收入/反馈
--- Phase 3.5: 六维加权满意度 + 策略系统
--- strategy: "normal" | "rush" | "substitute" | "gift_tea"
---@param customer table
---@param inventory table
---@param state table gameState
---@param strategy string|nil 服务策略，默认 "normal"
---@return number satisfaction
---@return number income
---@return string feedback
---@return boolean allServed
function DaySim.serveCustomer(customer, inventory, state, strategy)
    strategy = strategy or "normal"
    local cType = Data.customerTypes[customer.typeId]
    local totalQuality = 0
    local itemCount = 0
    local totalPrice = 0
    local allServed = true
    local teaPairingBonus = 0
    local dimSumCount = 0  -- 非茶点心数量

    -- 赠茶策略: 消耗茶叶
    local giftTeaSuccess = false
    if strategy == "gift_tea" then
        -- 尝试消耗1份当前茶叶
        local teaId = customer.order.tea
        if teaId and Data.canMake(teaId, inventory) then
            Data.consumeIngredients(teaId, inventory)
            giftTeaSuccess = true
        end
    end

    -- 茶
    local teaItem = Data.menuItems[customer.order.tea]
    if teaItem and Data.canMake(customer.order.tea, inventory) then
        Data.consumeIngredients(customer.order.tea, inventory)
        totalQuality = totalQuality + teaItem.baseQuality
        itemCount = itemCount + 1
        totalPrice = totalPrice + teaItem.price
    else
        allServed = false
    end

    -- 替代品策略标记
    local substitutedAny = false

    -- 点心
    for _, orderItem in ipairs(customer.order.items) do
        local actualItemId = orderItem.itemId
        local isSubstitute = false

        -- 替代策略: 缺货时尝试替代
        if strategy == "substitute" and not Data.canMake(orderItem.itemId, inventory) then
            local sub = Data.findSubstitute(orderItem.itemId, inventory)
            if sub then
                actualItemId = sub.itemId
                isSubstitute = true
                substitutedAny = true
            end
        end

        local menuItem = Data.menuItems[actualItemId]
        if menuItem and Data.canMake(actualItemId, inventory) then
            Data.consumeIngredients(actualItemId, inventory)

            -- 星级品质加成
            local starBonus = 0
            if state.starLevels and state.starLevels[orderItem.itemId] then
                local sl = Data.getStarLevel(state.starLevels[orderItem.itemId].served or 0)
                starBonus = sl.qualityBonus
            end

            totalQuality = totalQuality + menuItem.baseQuality + starBonus
            itemCount = itemCount + 1
            dimSumCount = dimSumCount + 1
            totalPrice = totalPrice + menuItem.price * orderItem.qty

            -- 茶配加成
            if customer.order.tea then
                teaPairingBonus = teaPairingBonus + Data.getTeaPairingBonus(
                    customer.order.tea, menuItem.category)
            end

            -- 更新星级售出计数
            if not state.starLevels then state.starLevels = {} end
            if not state.starLevels[orderItem.itemId] then
                state.starLevels[orderItem.itemId] = { served = 0, star = 1 }
            end
            state.starLevels[orderItem.itemId].served =
                state.starLevels[orderItem.itemId].served + orderItem.qty

            -- 更新星级等级
            local newStar = Data.getStarLevel(state.starLevels[orderItem.itemId].served)
            state.starLevels[orderItem.itemId].star = newStar.star
        else
            allServed = false
        end
    end

    -- 统计"一盅两件"完整订单
    if allServed and teaItem and dimSumCount >= 2 then
        if state.stats then
            state.stats.fullOrderCount = (state.stats.fullOrderCount or 0) + 1
        end
    end

    -- 员工加成
    local staffBonus, waitReduce = calcStaffBonus(state, customer)

    -- ================================================================
    -- 六维加权满意度计算
    -- satisfaction = quality*0.35 + wait*0.25 + comfort*0.15
    --             + tea*0.10 + preference*0.10 + event*0.05
    -- ================================================================

    local satisfaction = 0
    if itemCount > 0 then
        -- (1) 品质维度 (0~100): 平均品质 + 员工加成 + 全服务奖
        local avgQuality = totalQuality / itemCount
        local qualityScore = avgQuality + staffBonus + (allServed and 10 or -15)
        -- 策略修正: 加急出餐扣品质，替代品扣品质
        if strategy == "rush" then
            qualityScore = qualityScore - 8
        end
        if substitutedAny then
            qualityScore = qualityScore - 5
        end
        qualityScore = math.max(0, math.min(100, qualityScore))

        -- (2) 等待维度 (0~100): 越前面越好
        local basePatience = customer.patience or (cType.patience or 70)
        local queuePenalty = math.max(0, (customer.index - 1) * 8)
        queuePenalty = math.floor(queuePenalty * (1 - waitReduce))
        local waitScore = math.max(0, math.min(100, basePatience - queuePenalty))
        -- 策略修正: 加急出餐加等待分，赠茶加等待分
        if strategy == "rush" then
            waitScore = math.min(100, waitScore + 15)
        end
        if giftTeaSuccess then
            waitScore = math.min(100, waitScore + 10)
        end

        -- (3) 舒适度维度 (0~100)
        local comfortScore = DaySim.getComfortScore(state)

        -- (4) 茶服务维度 (0~100): 茶配加成 + 熟客等级加成
        local regularBonus = 0
        if state.regulars and state.regulars[customer.typeId] then
            local reg = state.regulars[customer.typeId]
            local lv = Data.getRegularLevel(reg.visits, reg.friendship)
            regularBonus = lv.bonus
        end
        local teaScore = 50 + teaPairingBonus * 3 + regularBonus
        -- 策略修正: 赠茶大幅提升茶服务维度
        if giftTeaSuccess then
            teaScore = teaScore + 15
        end
        teaScore = math.max(0, math.min(100, teaScore))

        -- (5) 偏好匹配维度 (0~100): 是否点了偏好菜品
        local matchCount = 0
        for _, orderItem in ipairs(customer.order.items) do
            for _, prefId in ipairs(cType.preferredItems) do
                if orderItem.itemId == prefId then matchCount = matchCount + 1; break end
            end
        end
        local prefScore = 50
        if #customer.order.items > 0 then
            prefScore = 50 + (matchCount / #customer.order.items) * 50
        end

        -- (6) 事件加成维度 (0~100)
        local eventBonus = state.todayEventSatBonus or 0
        local eventScore = 50 + eventBonus * 2
        eventScore = math.max(0, math.min(100, eventScore))

        -- 应用顾客类型权重
        local qW = cType.qualityWeight or 1.0
        local wW = cType.waitWeight or 1.0
        local cW = cType.comfortWeight or 1.0

        -- 加权求和
        local rawSat = (qualityScore * qW) * 0.35
                     + (waitScore * wW)    * 0.25
                     + (comfortScore * cW) * 0.15
                     + teaScore            * 0.10
                     + prefScore           * 0.10
                     + eventScore          * 0.05

        satisfaction = math.floor(math.max(0, math.min(100, rawSat)))
    end

    -- 反馈文本
    local feedback
    if satisfaction >= 60 then
        local goods = cType.feedbackGood
        feedback = goods[math.random(1, #goods)]
    else
        local bads = cType.feedbackBad
        feedback = bads[math.random(1, #bads)]
    end

    -- 收入: 使用阶梯式乘数
    local incomeMultiplier = Data.getIncomeMultiplier(satisfaction)
    local income = math.floor(totalPrice * incomeMultiplier)

    -- 特殊机制收入修正
    if cType.specialMechanic == "share_bonus" and satisfaction >= 80 then
        -- 游客分享加成: 好评时+¥10
        income = income + 10
    elseif cType.specialMechanic == "high_review_impact" then
        -- 商务客: 高满意度额外收入, 低满意度额外扣口碑(在结算处理)
        if satisfaction >= 80 then
            income = income + 20
        end
    elseif cType.specialMechanic == "traffic_or_bad_review" and satisfaction >= 75 then
        -- KOL: 高满意度带来额外口碑(在结算处理)
        income = income + 15
    end

    -- 记录熟客
    if state.regulars then
        if not state.regulars[customer.typeId] then
            state.regulars[customer.typeId] = { visits = 0, friendship = 0 }
        end
        local reg = state.regulars[customer.typeId]
        reg.visits = reg.visits + 1
        if satisfaction >= 70 then
            reg.friendship = reg.friendship + 1
        end

        -- 特殊机制: 老街坊熟客成长加速
        if cType.specialMechanic == "regular_growth_bonus" and satisfaction >= 60 then
            reg.friendship = reg.friendship + 1  -- 额外+1友情
        end
    end

    -- 记录图鉴(已做出的菜品)
    if state.discoveredItems then
        if customer.order.tea then
            state.discoveredItems[customer.order.tea] = true
        end
        for _, orderItem in ipairs(customer.order.items) do
            if not state.discoveredItems[orderItem.itemId] then
                state.discoveredItems[orderItem.itemId] = true
                -- 标记今日新菜品(每周任务用)
                if state.todayNewItems then
                    table.insert(state.todayNewItems, orderItem.itemId)
                end
            end
        end
    end

    -- 追踪热门菜
    if state.todayItemServed then
        for _, orderItem in ipairs(customer.order.items) do
            state.todayItemServed[orderItem.itemId] = (state.todayItemServed[orderItem.itemId] or 0) + 1
        end
    end

    -- 灵感获取: 好评+3灵感, 差评也+1(从失败中学习)
    local inspirationGain = 0
    if satisfaction >= 70 then
        inspirationGain = 3
    elseif satisfaction >= 40 then
        inspirationGain = 1
    end
    state.inspiration = (state.inspiration or 0) + inspirationGain
    state.todayInspirationEarned = (state.todayInspirationEarned or 0) + inspirationGain

    return satisfaction, income, feedback, allServed
end

-- ============================================================================
-- 事件系统
-- ============================================================================

--- 为今日滚动一个随机事件(任意阶段)
---@param state table gameState
---@return table|nil event
function DaySim.rollTodayEvent(state)
    local candidates = {}
    for _, evt in ipairs(Data.events) do
        if state.day >= evt.minDay then
            table.insert(candidates, evt)
        end
    end
    if #candidates == 0 then return nil end

    -- 60% 概率触发事件
    if math.random() > 0.6 then return nil end

    local totalWeight = 0
    for _, e in ipairs(candidates) do
        totalWeight = totalWeight + e.weight
    end
    local roll = math.random(1, totalWeight)
    local acc = 0
    for _, e in ipairs(candidates) do
        acc = acc + e.weight
        if roll <= acc then return e end
    end
    return candidates[1]
end

--- 应用事件选择效果
---@param state table gameState
---@param choice table 选择项
function DaySim.applyEventChoice(state, choice)
    local eff = choice.effect
    if eff.cash then
        state.cash = state.cash + eff.cash
    end
    if eff.reputation then
        state.reputation = math.max(0, state.reputation + eff.reputation)
    end
    if eff.satisfaction then
        state.todayEventSatBonus = (state.todayEventSatBonus or 0) + eff.satisfaction
    end
    if eff.addIngredient then
        local id = eff.addIngredient.id
        state.inventory[id] = (state.inventory[id] or 0) + eff.addIngredient.qty
    end
    if eff.addIngredients then
        for _, item in ipairs(eff.addIngredients) do
            state.inventory[item.id] = (state.inventory[item.id] or 0) + item.qty
        end
    end
    if eff.inspiration then
        state.inspiration = (state.inspiration or 0) + eff.inspiration
        state.todayInspirationEarned = (state.todayInspirationEarned or 0) + eff.inspiration
    end
    state.eventResolved = true
    state.eventFeedback = choice.feedback

    -- 统计: 累计事件处理数
    if state.stats then
        state.stats.totalEventsResolved = (state.stats.totalEventsResolved or 0) + 1
    end

    -- 特殊成就追踪: 续水事件
    if state.todayEvent and state.todayEvent.id == "event_open_lid_refill" then
        if choice.id == "refill_now" and state.stats then
            state.stats.refillEventDone = true
        end
    end

    -- 每周任务: 事件处理数
    if state.weeklyProgress then
        state.weeklyProgress["regular_events"] =
            (state.weeklyProgress["regular_events"] or 0) + 1
    end
end

-- ============================================================================
-- 任务系统
-- ============================================================================

--- 更新每日任务进度
---@param state table gameState
function DaySim.updateQuestProgress(state)
    local p = state.questProgress or {}
    p["quest_serve_5"] = state.todayServed
    p["quest_no_bad"] = state.todayBadReviews  -- 0 = 完成
    p["quest_earn_200"] = state.todayIncome
    -- 全员服务: 检查是否所有顾客都已服务
    local allServed = true
    for _, c in ipairs(state.todayCustomers) do
        if not c.served then allServed = false; break end
    end
    p["quest_full_serve"] = allServed and 1 or 0
    state.questProgress = p
end

--- 检查任务是否完成
---@param questDef table
---@param progress table
---@return boolean
function DaySim.isQuestComplete(questDef, progress)
    local val = progress[questDef.id] or 0
    if questDef.target == "serve" then
        return val >= questDef.targetCount
    elseif questDef.target == "no_bad" then
        return val == 0
    elseif questDef.target == "income" then
        return val >= questDef.targetCount
    elseif questDef.target == "full_serve" then
        return val == 1
    end
    return false
end

--- 检查每周任务完成状态
---@param questDef table
---@param weeklyProgress table
---@return boolean
function DaySim.isWeeklyQuestComplete(questDef, weeklyProgress)
    if questDef.target == "research_or_sell_new" then
        return (weeklyProgress["research_or_sell_new"] or 0) >= questDef.targetCount
    elseif questDef.target == "regular_events" then
        return (weeklyProgress["regular_events"] or 0) >= questDef.targetCount
    end
    return false
end

-- ============================================================================
-- 成就检测
-- ============================================================================

--- 检查所有成就，返回新解锁的列表
---@param state table gameState
---@return table newlyUnlocked { achievement def, ... }
function DaySim.checkAchievements(state)
    local newly = {}
    if not state.achievementsUnlocked then state.achievementsUnlocked = {} end

    for _, ach in ipairs(Data.achievements) do
        if not state.achievementsUnlocked[ach.id] then
            if ach.check(state) then
                state.achievementsUnlocked[ach.id] = true
                -- 发放奖励
                if ach.reward then
                    if ach.reward.cash then
                        state.cash = state.cash + ach.reward.cash
                    end
                    if ach.reward.reputation then
                        state.reputation = state.reputation + ach.reward.reputation
                    end
                    if ach.reward.inspiration then
                        state.inspiration = (state.inspiration or 0) + ach.reward.inspiration
                    end
                end
                table.insert(newly, ach)
            end
        end
    end
    return newly
end

-- ============================================================================
-- 结算
-- ============================================================================

--- 计算今日结算数据
---@param state table gameState
---@return table summary
function DaySim.calcSettlement(state)
    local totalIncome = 0
    local served = 0
    local goodReviews = 0
    local badReviews = 0
    local avgSat = 0

    for _, c in ipairs(state.todayCustomers) do
        if c.served then
            totalIncome = totalIncome + c.income
            served = served + 1
            avgSat = avgSat + c.satisfaction
            if c.satisfaction >= 70 then
                goodReviews = goodReviews + 1
            elseif c.satisfaction < 40 then
                badReviews = badReviews + 1
            end
        end
    end

    if served > 0 then
        avgSat = math.floor(avgSat / served)
    end

    -- 特殊机制: 商务客差评双倍口碑惩罚, KOL好评额外口碑
    local specialRepDelta = 0
    for _, c in ipairs(state.todayCustomers) do
        if c.served then
            local ct = Data.customerTypes[c.typeId]
            if ct then
                if ct.specialMechanic == "high_review_impact" and c.satisfaction < 40 then
                    specialRepDelta = specialRepDelta - 5  -- 额外扣5
                end
                if ct.specialMechanic == "traffic_or_bad_review" then
                    if c.satisfaction >= 75 then
                        specialRepDelta = specialRepDelta + 10  -- KOL好评+10口碑
                    elseif c.satisfaction < 40 then
                        specialRepDelta = specialRepDelta - 10  -- KOL差评-10口碑
                    end
                end
            end
        end
    end

    local repDelta = goodReviews * 5 - badReviews * 8 + specialRepDelta

    -- 热门菜(按点单量排序)
    local popularItems = {}
    for itemId, count in pairs(state.todayItemServed or {}) do
        table.insert(popularItems, { itemId = itemId, count = count })
    end
    table.sort(popularItems, function(a, b) return a.count > b.count end)

    -- 更新任务进度
    DaySim.updateQuestProgress(state)

    -- 统计: 满服务无差评的天数
    local allServedToday = true
    for _, c in ipairs(state.todayCustomers) do
        if not c.served then allServedToday = false; break end
    end
    if allServedToday and badReviews == 0 and served > 0 then
        if state.stats then
            state.stats.perfectDays = (state.stats.perfectDays or 0) + 1
        end
    end

    -- 每周任务: 新菜品售出
    if state.todayNewItems and #state.todayNewItems > 0 then
        if state.weeklyProgress then
            state.weeklyProgress["research_or_sell_new"] =
                (state.weeklyProgress["research_or_sell_new"] or 0) + #state.todayNewItems
        end
    end

    -- 检查成就
    local newAchievements = DaySim.checkAchievements(state)

    -- 检查星级升级
    local starUpgrades = {}
    if state.starLevels then
        for itemId, data in pairs(state.starLevels) do
            local newStar = Data.getStarLevel(data.served or 0)
            if newStar.star > (data.prevStar or 1) then
                local menuItem = Data.menuItems[itemId]
                if menuItem then
                    table.insert(starUpgrades, {
                        itemId = itemId,
                        name = menuItem.name,
                        emoji = menuItem.emoji,
                        oldStar = data.prevStar or 1,
                        newStar = newStar.star,
                        starName = newStar.name,
                    })
                end
                data.prevStar = newStar.star
            end
        end
    end

    return {
        totalIncome = totalIncome,
        totalExpense = state.todayExpense,
        profit = totalIncome - state.todayExpense,
        served = served,
        totalCustomers = #state.todayCustomers,
        goodReviews = goodReviews,
        badReviews = badReviews,
        avgSatisfaction = avgSat,
        repDelta = repDelta,
        -- 扩展数据
        popularItems = popularItems,
        spoilTotal = state.todaySpoilTotal or 0,
        spoilage = state.todaySpoilage or {},
        inspirationEarned = state.todayInspirationEarned or 0,
        totalInspiration = state.inspiration or 0,
        -- Phase 3 新增
        weather = state.todayWeather,
        newAchievements = newAchievements,
        starUpgrades = starUpgrades,
    }
end

return DaySim
