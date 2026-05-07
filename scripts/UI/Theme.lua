-- ============================================================================
-- 茶楼主题色彩与常量（古典茶楼风 · 竹绿 / 暖金 / 中国红 / 米白）
-- 设计参考：传统广式茶楼 UI 风格指南
-- ============================================================================

local Theme = {}

-- 古典茶楼调色板
Theme.colors = {
    -- 背景
    bgMain      = { 245, 238, 214, 255 },   -- 温润米白主背景 #F5EED6
    bgCard      = { 252, 248, 235, 255 },   -- 卡片暖白 #FCF8EB
    bgDark      = { 45, 90, 61, 255 },      -- 深竹绿(标题栏/面板头) #2D5A3D
    bgOverlay   = { 0, 0, 0, 140 },         -- 遮罩层

    -- 主色：竹绿系
    primary     = { 58, 112, 78, 255 },     -- 竹绿 #3A704E
    primaryLight= { 142, 185, 130, 255 },   -- 浅竹绿 #8EB982
    primaryDark = { 35, 72, 48, 255 },      -- 深竹绿 #234830

    -- 强调色：中国红
    accent      = { 194, 60, 45, 255 },     -- 中国红 #C23C2D
    accentLight = { 225, 120, 108, 255 },   -- 浅红 #E1786C

    -- 暖金色系
    gold        = { 201, 160, 78, 255 },    -- 暖金 #C9A04E
    goldLight   = { 232, 210, 150, 255 },   -- 浅金 #E8D296
    goldDark    = { 160, 120, 45, 255 },    -- 深金 #A0782D

    -- 文本
    textDark    = { 58, 42, 24, 255 },      -- 深褐正文 #3A2A18
    textBody    = { 88, 68, 45, 255 },      -- 正文 #58442D
    textLight   = { 140, 120, 95, 255 },    -- 次要文本 #8C785F
    textWhite   = { 255, 250, 240, 255 },   -- 暖白文本 #FFFAF0

    -- 功能色
    success     = { 76, 140, 56, 255 },     -- 成功/盈利 竹叶绿
    danger      = { 194, 60, 45, 255 },     -- 危险/亏损 中国红
    warning     = { 210, 155, 45, 255 },    -- 警告 琥珀黄

    -- 边框与分隔
    border      = { 210, 192, 155, 255 },   -- 暖金边框 #D2C09B
    borderGold  = { 201, 160, 78, 255 },    -- 金色装饰边框
    divider     = { 225, 215, 190, 255 },   -- 分隔线 #E1D7BE

    -- 满意度颜色
    satHigh     = { 76, 140, 56, 255 },     -- 高满意度 竹叶绿
    satMid      = { 210, 155, 45, 255 },    -- 中满意度 琥珀黄
    satLow      = { 194, 60, 45, 255 },     -- 低满意度 中国红

    -- 特殊用途
    bamboo      = { 180, 160, 110, 255 },   -- 竹色装饰
    parchment   = { 240, 230, 200, 255 },   -- 卷轴/羊皮纸底
    teaSmoke    = { 200, 190, 165, 120 },   -- 茶烟色（半透明）
}

-- 字体大小
Theme.fontSize = {
    title   = 22,
    heading = 18,
    body    = 15,
    small   = 13,
    tiny    = 11,
}

-- 间距
Theme.spacing = {
    xs = 4,
    sm = 8,
    md = 12,
    lg = 16,
    xl = 24,
    xxl = 32,
}

-- 圆角
Theme.radius = {
    sm = 6,
    md = 10,
    lg = 16,
    xl = 20,
}

--- 根据满意度返回对应颜色
---@param satisfaction number 0-100
---@return table rgba
function Theme.satColor(satisfaction)
    if satisfaction >= 70 then
        return Theme.colors.satHigh
    elseif satisfaction >= 40 then
        return Theme.colors.satMid
    else
        return Theme.colors.satLow
    end
end

return Theme
