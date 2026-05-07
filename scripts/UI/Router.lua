-- ============================================================================
-- 简单屏幕路由器
-- 通过 UI.SetRoot() 重建整个 UI 树实现屏幕切换
-- 支持 refresh 时保留 ScrollView 滚动位置
-- ============================================================================

local UI = require("urhox-libs/UI")

local Router = {}

--- 已注册的屏幕构建函数: name -> function(gameState, router) -> uiRoot
Router.screens = {}

--- 当前屏幕名
Router.currentScreen = nil

--- 游戏状态引用
Router.gameState = nil

--- 当前主 ScrollView 引用(供 refresh 保存/恢复滚动位置)
Router.scrollView_ = nil

--- 每个屏幕保存的滚动位置
Router.savedScrollY_ = {}

--- 注册屏幕
---@param name string
---@param buildFn function(gameState, router) -> Widget
function Router.register(name, buildFn)
    Router.screens[name] = buildFn
end

--- 注册主 ScrollView 引用(屏幕 build 函数中调用)
---@param sv table ScrollView widget
function Router.setScrollView(sv)
    Router.scrollView_ = sv
end

--- 导航到指定屏幕
---@param name string
function Router.navigate(name)
    local buildFn = Router.screens[name]
    if not buildFn then
        print("[Router] ERROR: screen not found: " .. tostring(name))
        return
    end
    Router.scrollView_ = nil
    Router.currentScreen = name
    local root = buildFn(Router.gameState, Router)
    UI.SetRoot(root, true)

    -- 恢复滚动位置
    local savedY = Router.savedScrollY_[name]
    if savedY and savedY > 0 and Router.scrollView_ then
        Router.scrollView_:SetScroll(0, savedY)
    end

    print("[Router] navigate -> " .. name)
end

--- 刷新当前屏幕(重建UI，保留滚动位置)
function Router.refresh()
    if Router.currentScreen then
        -- 保存当前滚动位置
        if Router.scrollView_ and Router.scrollView_.GetScroll then
            local _, sy = Router.scrollView_:GetScroll()
            Router.savedScrollY_[Router.currentScreen] = sy
        end
        Router.navigate(Router.currentScreen)
    end
end

return Router
