-- ============================================================================
-- 游戏静态数据: 食材、菜品、配方、顾客、茶、员工、设施、事件
-- Phase 2: 完整 MVP 数据
-- ============================================================================

local Data = {}

-- ============================================================================
-- 食材 (14种)
-- ============================================================================
Data.ingredients = {
    shrimp       = { id = "shrimp",       name = "鲜虾仁",   category = "seafood",  cost = 12, emoji = "🦐", desc = "虾饺、鲜虾肠的核心食材。" },
    pork         = { id = "pork",         name = "猪肉",     category = "meat",     cost = 6,  emoji = "🥩", desc = "烧卖、肉丸、排骨类基础食材。" },
    char_siu     = { id = "char_siu",     name = "叉烧",     category = "roast",    cost = 9,  emoji = "🍖", desc = "叉烧包与叉烧肠核心食材。" },
    wheat_starch = { id = "wheat_starch", name = "澄面",     category = "grain",    cost = 3,  emoji = "🌾", desc = "虾饺皮常用基础材料。" },
    flour        = { id = "flour",        name = "面粉",     category = "grain",    cost = 2,  emoji = "🌾", desc = "包点、酥点基础材料。" },
    rice_milk    = { id = "rice_milk",    name = "米浆",     category = "grain",    cost = 3,  emoji = "🍚", desc = "肠粉类基础材料。" },
    egg          = { id = "egg",          name = "鸡蛋",     category = "dairy",    cost = 4,  emoji = "🥚", desc = "蛋挞、马拉糕等甜点常用。" },
    milk         = { id = "milk",         name = "牛奶",     category = "dairy",    cost = 5,  emoji = "🥛", desc = "蛋挞和奶黄包材料。" },
    tea_leaf_puer    = { id = "tea_leaf_puer",    name = "普洱茶叶", category = "tea", cost = 5, emoji = "🍵", desc = "传统茶位基础茶叶。" },
    tea_leaf_jasmine = { id = "tea_leaf_jasmine", name = "香片茶叶", category = "tea", cost = 4, emoji = "🌸", desc = "适合甜点与轻松客群。" },
    tea_leaf_tieguanyin = { id = "tea_leaf_tieguanyin", name = "铁观音茶叶", category = "tea", cost = 6, emoji = "🍃", desc = "半发酵乌龙茶，回甘持久。" },
    chicken_feet = { id = "chicken_feet", name = "凤爪",     category = "meat",     cost = 7,  emoji = "🐔", desc = "豉汁凤爪核心食材。" },
    spare_rib    = { id = "spare_rib",    name = "排骨",     category = "meat",     cost = 10, emoji = "🦴", desc = "蒸排骨核心食材。" },
    radish       = { id = "radish",       name = "萝卜",     category = "vegetable",cost = 3,  emoji = "🥕", desc = "萝卜糕核心食材。" },
    truffle      = { id = "truffle",      name = "黑松露",   category = "premium",  cost = 35, emoji = "🍄", desc = "创新高价点心材料。" },
    -- Phase 3.5 新增食材
    sugar        = { id = "sugar",        name = "冰糖",     category = "seasoning",cost = 2,  emoji = "🍬", desc = "马拉糕、糖水等甜品必备。" },
    salted_egg   = { id = "salted_egg",   name = "咸蛋黄",   category = "dairy",    cost = 8,  emoji = "🥚", desc = "流沙包的灵魂食材。" },
    butter       = { id = "butter",       name = "牛油",     category = "dairy",    cost = 6,  emoji = "🧈", desc = "流沙包、牡丹酥等酥点材料。" },
    beef         = { id = "beef",         name = "牛肉",     category = "meat",     cost = 14, emoji = "🥩", desc = "牛肉肠粉和牛肉丸食材。" },
    lotus_paste  = { id = "lotus_paste",  name = "莲蓉",     category = "filling",  cost = 10, emoji = "🪷", desc = "莲蓉糕和莲蓉包的馅料。" },
    mango        = { id = "mango",        name = "芒果",     category = "fruit",    cost = 8,  emoji = "🥭", desc = "芒果布丁的主要水果。" },
    glutinous_rice = { id = "glutinous_rice", name = "糯米", category = "grain",    cost = 3,  emoji = "🍚", desc = "糯米鸡的基础食材。" },
    dried_shrimp = { id = "dried_shrimp", name = "虾米",     category = "seafood",  cost = 5,  emoji = "🦐", desc = "咸水角和糯米鸡的配料。" },
    red_bean     = { id = "red_bean",     name = "红豆",     category = "filling",  cost = 3,  emoji = "🫘", desc = "陈皮红豆沙的主料。" },
    dried_tangerine = { id = "dried_tangerine", name = "陈皮", category = "seasoning", cost = 4, emoji = "🍊", desc = "提香调味，陈皮红豆沙必备。" },
    tofu_skin    = { id = "tofu_skin",    name = "腐皮",     category = "vegetable",cost = 4,  emoji = "🧾", desc = "豆腐卷的外皮。" },
    tea_leaf_chrysanthemum = { id = "tea_leaf_chrysanthemum", name = "菊花茶叶", category = "tea", cost = 4, emoji = "🌼", desc = "清热降火，适合夏天。" },
    tea_leaf_shoumei = { id = "tea_leaf_shoumei", name = "寿眉茶叶", category = "tea", cost = 7, emoji = "🍂", desc = "白茶系，甜润回甘。" },
    tea_leaf_longjing = { id = "tea_leaf_longjing", name = "龙井茶叶", category = "tea", cost = 9, emoji = "🌿", desc = "名茶之首，鲜爽清香。" },
}

-- 每个食材的独立图标映射
local ingredientIcons = {
    shrimp        = "image/ing_shrimp_20260506075721.png",
    pork          = "image/ing_pork_20260506073920.png",
    char_siu      = "image/ing_char_siu_20260506075109.png",
    wheat_starch  = "image/ing_wheat_starch_20260506074450.png",
    flour         = "image/ing_flour_20260506074519.png",
    rice_milk     = "image/ing_rice_milk_20260506075820.png",
    egg           = "image/ing_egg_20260506075643.png",
    milk          = "image/ing_milk_20260506075900.png",
    chicken_feet  = "image/ing_chicken_feet_20260506075920.png",
    spare_rib     = "image/ing_spare_rib_20260506075939.png",
    radish        = "image/ing_radish_20260506125600.png",
    truffle       = "image/ing_truffle_20260506125411.png",
    sugar         = "image/ing_rock_sugar_20260506080200.png",
    salted_egg    = "image/ing_salted_yolk_20260506125456.png",
    butter        = "image/ing_butter_20260506125628.png",
    beef          = "image/ing_beef_20260506125704.png",
    lotus_paste   = "image/ing_lotus_paste_20260506125737.png",
    mango         = "image/ing_mango_20260506125827.png",
    glutinous_rice = "image/ing_sticky_rice_20260506125909.png",
    dried_shrimp  = "image/ing_dried_shrimp_20260506130005.png",
    red_bean      = "image/ing_red_bean_20260506130643.png",
    dried_tangerine = "image/ing_dried_tangerine_20260506130531.png",
    tofu_skin     = "image/ing_tofu_skin_20260506130556.png",
    tea_leaf_puer        = "image/ing_tea_puer_20260506130727.png",
    tea_leaf_jasmine     = "image/ing_tea_jasmine_20260506130824.png",
    tea_leaf_tieguanyin  = "image/ing_tea_tieguanyin_20260506130857.png",
    tea_leaf_chrysanthemum = "image/ing_tea_chrysanthemum_20260506130944.png",
    tea_leaf_shoumei     = "image/ing_tea_shoumei_20260506131229.png",
    tea_leaf_longjing    = "image/ing_tea_longjing_20260506131255.png",
}
for id, path in pairs(ingredientIcons) do
    if Data.ingredients[id] then
        Data.ingredients[id].icon = path
    end
end

Data.ingredientOrder = {
    "shrimp", "pork", "char_siu", "chicken_feet", "spare_rib", "beef",
    "wheat_starch", "flour", "rice_milk", "glutinous_rice", "egg", "milk", "butter",
    "salted_egg", "radish", "tofu_skin", "lotus_paste", "mango", "red_bean",
    "sugar", "dried_shrimp", "dried_tangerine", "truffle",
    "tea_leaf_puer", "tea_leaf_jasmine", "tea_leaf_tieguanyin",
    "tea_leaf_chrysanthemum", "tea_leaf_shoumei", "tea_leaf_longjing",
}

-- ============================================================================
-- 菜品 (22道 = 20点心 + 6茶 - 4茶算点心外 → 20点心 + 6茶)
-- ============================================================================
Data.menuItems = {
    -- === 茶 (6种) ===
    tea_puer    = { id = "tea_puer",    name = "普洱茶位", category = "tea",     price = 8,  baseQuality = 55, emoji = "🍵", icon = "image/tea_puer_20260506053046.png", station = "tea_bar",   unlockDay = 1, desc = "最稳妥的传统茶位。",                   story = "茶色温润，适合慢慢叹。" },
    tea_jasmine = { id = "tea_jasmine", name = "香片茶位", category = "tea",     price = 8,  baseQuality = 50, emoji = "🌸", icon = "image/tea_jasmine_20260506053059.png", station = "tea_bar",   unlockDay = 1, desc = "适合甜点与轻松客群。",                   story = "香片清香，配甜点刚好。" },
    tea_tieguanyin = { id = "tea_tieguanyin", name = "铁观音茶位", category = "tea", price = 10, baseQuality = 58, emoji = "🍃", icon = "image/tea_tieguanyin_20260506053042.png", station = "tea_bar", unlockDay = 5, desc = "回甘持久，配煎炸点心绝佳。",          story = "铁观音入口微苦，回甘悠长，老茶客最爱。" },
    tea_chrysanthemum = { id = "tea_chrysanthemum", name = "菊花茶位", category = "tea", price = 8, baseQuality = 52, emoji = "🌼", icon = "image/tea_chrysanthemum_20260506053036.png", station = "tea_bar", unlockDay = 2, desc = "清热降火，夏天首选。",              story = "菊花在壶中缓缓绽放，茶色金黄。" },
    tea_shoumei = { id = "tea_shoumei", name = "寿眉茶位", category = "tea",     price = 12, baseQuality = 60, emoji = "🍂", icon = "image/tea_shoumei_20260506053045.png", station = "tea_bar",   unlockDay = 7, desc = "白茶甜润，适合搭配蒸点。",               story = "寿眉茶汤琥珀色，入口甘甜绵长。" },
    tea_longjing = { id = "tea_longjing", name = "龙井茶位", category = "tea",   price = 14, baseQuality = 65, emoji = "🌿", icon = "image/tea_longjing_20260506053044.png", station = "tea_bar",   unlockDay = 9, desc = "名茶之首，高端茶客首选。",               story = "龙井鲜爽，一杯入喉，满口清香。" },
    -- === 蒸点 (6种) ===
    har_gow     = { id = "har_gow",     name = "虾饺",     category = "steam",   price = 18, baseQuality = 62, emoji = "🥟", icon = "image/har_gow_20260506052000.png", station = "steamer",   unlockDay = 1, desc = "透明薄皮裹着鲜虾，是茶市招牌。",         story = "蒸笼一开，虾仁的粉红透过薄皮。" },
    siu_mai     = { id = "siu_mai",     name = "干蒸烧卖", category = "steam",   price = 16, baseQuality = 58, emoji = "🟡", icon = "image/siu_mai_20260506052009.png", station = "steamer",   unlockDay = 1, desc = "肉香饱满，适合高峰稳定出餐。",           story = "一笼烧卖上桌，街坊点头说够火候。" },
    phoenix_claw= { id = "phoenix_claw",name = "豉汁凤爪", category = "steam",   price = 15, baseQuality = 56, emoji = "🐓", icon = "image/phoenix_claw_20260506051956.png", station = "steamer",   unlockDay = 3, desc = "老街坊喜爱的传统蒸点。",                 story = "凤爪软糯入味，茶客慢慢啃得认真。" },
    steamed_rib = { id = "steamed_rib", name = "豉汁蒸排骨",category = "steam",  price = 17, baseQuality = 58, emoji = "🦴", icon = "image/steamed_rib_20260506051957.png", station = "steamer",   unlockDay = 3, desc = "客单价稳定，适合午前客群。",             story = "排骨带着豆豉香，热气腾腾。" },
    sticky_rice_chicken = { id = "sticky_rice_chicken", name = "糯米鸡", category = "steam", price = 18, baseQuality = 57, emoji = "🍙", icon = "image/sticky_rice_chicken_20260506051956.png", station = "steamer", unlockDay = 3, desc = "荷叶包裹，糯香四溢。", story = "打开荷叶那一刻，糯米的香气扑面而来。" },
    tofu_roll   = { id = "tofu_roll",   name = "鲜虾腐皮卷",category = "steam",  price = 16, baseQuality = 55, emoji = "🌮", icon = "image/tofu_roll_20260506052009.png", station = "steamer",   unlockDay = 5, desc = "外皮酥脆内馅鲜嫩。",                     story = "腐皮炸得金黄，一咬满口虾鲜。" },
    -- === 包点 (2种) ===
    char_siu_bao= { id = "char_siu_bao",name = "叉烧包",   category = "bun",     price = 14, baseQuality = 55, emoji = "🫓", icon = "image/char_siu_bao_20260506052014.png", station = "steamer",   unlockDay = 1, desc = "成本低、接受度高的新手主力。",           story = "白白胖胖的包子裂开笑口，叉烧香气冒出来。" },
    lava_bun    = { id = "lava_bun",    name = "流沙包",   category = "bun",     price = 16, baseQuality = 60, emoji = "🟠", icon = "image/lava_bun_20260506052008.png", station = "steamer",   unlockDay = 4, desc = "咬一口流出金沙，惊喜感十足。",           story = "掰开包子，金黄的咸蛋黄馅缓缓流出。" },
    -- === 甜点 (4种) ===
    egg_tart    = { id = "egg_tart",    name = "蛋挞",     category = "dessert", price = 12, baseQuality = 54, emoji = "🥧", icon = "image/egg_tart_20260506052011.png", station = "oven",      unlockDay = 4, desc = "外酥内嫩，适合家庭客和游客。",           story = "刚出炉的蛋挞边缘微微焦香。", requireFacility = "small_oven" },
    ma_lai_go   = { id = "ma_lai_go",   name = "马拉糕",   category = "dessert", price = 12, baseQuality = 52, emoji = "🍰", icon = "image/ma_lai_go_20260506052001.png", station = "steamer",   unlockDay = 2, desc = "松软香甜，老少咸宜。",                   story = "蒸熟的马拉糕像海绵一样弹，蛋香浓郁。" },
    mango_pudding = { id = "mango_pudding", name = "芒果布丁", category = "dessert", price = 14, baseQuality = 56, emoji = "🍮", icon = "image/mango_pudding_20260506052636.png", station = "stove", unlockDay = 7, desc = "清甜爽滑，夏日人气王。",               story = "琥珀色的布丁在碟上微微摇晃，芒果香扑鼻。" },
    lotus_cake  = { id = "lotus_cake",  name = "莲蓉糕",   category = "dessert", price = 15, baseQuality = 58, emoji = "🪷", icon = "image/lotus_cake_20260506052639.png", station = "steamer",   unlockDay = 9, desc = "传统粤式甜点，莲香悠长。",               story = "细腻的莲蓉入口即化，甜而不腻。" },
    -- === 肠粉 (2种) ===
    shrimp_rice_roll = { id = "shrimp_rice_roll", name = "鲜虾肠粉", category = "rice_roll", price = 20, baseQuality = 60, emoji = "🌯", icon = "image/shrimp_rice_roll_20260506052645.png", station = "rice_roll_stove", unlockDay = 5, desc = "出餐快，午市表现好。", story = "肠粉滑过碟面，酱油香气刚刚好。", requireFacility = "rice_roll_stove" },
    beef_rice_roll = { id = "beef_rice_roll", name = "牛肉肠粉", category = "rice_roll", price = 22, baseQuality = 62, emoji = "🌯", icon = "image/beef_rice_roll_20260506052657.png", station = "rice_roll_stove", unlockDay = 6, desc = "牛肉鲜嫩，肠粉滑爽。", story = "嫩滑的牛肉铺在洁白的肠粉上，淋上酱油。", requireFacility = "rice_roll_stove" },
    -- === 粥 ===
    boat_congee = { id = "boat_congee", name = "艇仔粥",   category = "congee",  price = 16, baseQuality = 55, emoji = "🥣", icon = "image/boat_congee_20260506052640.png", station = "stove",     unlockDay = 4, desc = "提高坐店时长，适合慢节奏客群。",         story = "粥面撒着葱花，热气在碗边打转。" },
    -- === 煎炸 (2种) ===
    radish_cake = { id = "radish_cake", name = "香煎萝卜糕",category = "pan_fry", price = 14, baseQuality = 56, emoji = "🟫", icon = "image/radish_cake_20260506052748.png", station = "pan",       unlockDay = 6, desc = "香气吸引排队客。",                       story = "萝卜糕煎到边角金黄。" },
    ham_sui_gok = { id = "ham_sui_gok", name = "咸水角",   category = "pan_fry", price = 13, baseQuality = 54, emoji = "🥟", icon = "image/ham_sui_gok_20260506052813.png", station = "pan",       unlockDay = 7, desc = "外脆内软，咸鲜可口。",                   story = "咬开金黄酥皮，猪肉虾米馅香气四溢。" },
    -- === 糖水 ===
    red_bean_soup = { id = "red_bean_soup", name = "陈皮红豆沙", category = "sweet_soup", price = 12, baseQuality = 53, emoji = "🫘", icon = "image/red_bean_soup_20260506052745.png", station = "stove", unlockDay = 5, desc = "经典粤式糖水，暖胃养心。",       story = "红豆煮得绵密，陈皮的清香点睛。" },
    -- === 创新 (2种) ===
    truffle_fun_gor = { id = "truffle_fun_gor", name = "黑松露素粉果", category = "innovation", price = 36, baseQuality = 68, emoji = "💎", icon = "image/truffle_fun_gor_20260506052750.png", station = "steamer", unlockDay = 10, desc = "高端创新点心，适合商圈与探店。", story = "黑松露香气一出，隔壁桌都望了过来。" },
    crystal_har_gow = { id = "crystal_har_gow", name = "水晶虾饺皇", category = "innovation", price = 32, baseQuality = 66, emoji = "✨", icon = "image/crystal_har_gow_20260506052745.png", station = "steamer", unlockDay = 12, desc = "传统虾饺的升级版，卖相惊艳。", story = "晶莹剔透的皮裹着整只大虾，灯光下闪着光。" },
}

Data.menuOrder = {
    "har_gow", "siu_mai", "phoenix_claw", "steamed_rib", "sticky_rice_chicken", "tofu_roll",
    "char_siu_bao", "lava_bun",
    "egg_tart", "ma_lai_go", "mango_pudding", "lotus_cake",
    "shrimp_rice_roll", "beef_rice_roll",
    "boat_congee",
    "radish_cake", "ham_sui_gok",
    "red_bean_soup",
    "truffle_fun_gor", "crystal_har_gow",
    "tea_puer", "tea_jasmine", "tea_chrysanthemum", "tea_tieguanyin", "tea_shoumei", "tea_longjing",
}

-- ============================================================================
-- 配方
-- ============================================================================
Data.recipes = {
    -- 茶
    tea_puer          = { { id = "tea_leaf_puer", qty = 1 } },
    tea_jasmine       = { { id = "tea_leaf_jasmine", qty = 1 } },
    tea_tieguanyin    = { { id = "tea_leaf_tieguanyin", qty = 1 } },
    tea_chrysanthemum = { { id = "tea_leaf_chrysanthemum", qty = 1 } },
    tea_shoumei       = { { id = "tea_leaf_shoumei", qty = 1 } },
    tea_longjing      = { { id = "tea_leaf_longjing", qty = 1 } },
    -- 蒸点
    har_gow           = { { id = "shrimp", qty = 2 }, { id = "wheat_starch", qty = 1 } },
    siu_mai           = { { id = "pork", qty = 2 }, { id = "shrimp", qty = 1 } },
    phoenix_claw      = { { id = "chicken_feet", qty = 2 } },
    steamed_rib       = { { id = "spare_rib", qty = 2 } },
    sticky_rice_chicken = { { id = "glutinous_rice", qty = 2 }, { id = "chicken_feet", qty = 1 }, { id = "dried_shrimp", qty = 1 } },
    tofu_roll         = { { id = "tofu_skin", qty = 1 }, { id = "shrimp", qty = 2 } },
    -- 包点
    char_siu_bao      = { { id = "char_siu", qty = 1 }, { id = "flour", qty = 2 } },
    lava_bun          = { { id = "salted_egg", qty = 2 }, { id = "butter", qty = 1 }, { id = "flour", qty = 1 } },
    -- 甜点
    egg_tart          = { { id = "egg", qty = 1 }, { id = "milk", qty = 1 }, { id = "flour", qty = 1 } },
    ma_lai_go         = { { id = "egg", qty = 2 }, { id = "sugar", qty = 1 }, { id = "flour", qty = 1 } },
    mango_pudding     = { { id = "mango", qty = 2 }, { id = "milk", qty = 1 }, { id = "sugar", qty = 1 } },
    lotus_cake        = { { id = "lotus_paste", qty = 2 }, { id = "flour", qty = 1 } },
    -- 肠粉
    shrimp_rice_roll  = { { id = "shrimp", qty = 2 }, { id = "rice_milk", qty = 1 } },
    beef_rice_roll    = { { id = "beef", qty = 2 }, { id = "rice_milk", qty = 1 } },
    -- 粥
    boat_congee       = { { id = "rice_milk", qty = 2 } },
    -- 煎炸
    radish_cake       = { { id = "radish", qty = 2 }, { id = "flour", qty = 1 } },
    ham_sui_gok       = { { id = "pork", qty = 1 }, { id = "dried_shrimp", qty = 1 }, { id = "glutinous_rice", qty = 1 } },
    -- 糖水
    red_bean_soup     = { { id = "red_bean", qty = 2 }, { id = "dried_tangerine", qty = 1 }, { id = "sugar", qty = 1 } },
    -- 创新
    truffle_fun_gor   = { { id = "truffle", qty = 1 }, { id = "wheat_starch", qty = 1 } },
    crystal_har_gow   = { { id = "shrimp", qty = 3 }, { id = "wheat_starch", qty = 2 } },
}

-- ============================================================================
-- 茶配加成 (tea_id -> 匹配的点心category -> 满意度加成)
-- ============================================================================
Data.teaPairings = {
    tea_puer       = { steam = 5, bun = 3,  congee = 2 },
    tea_jasmine    = { dessert = 5, bun = 4, pan_fry = 2 },
    tea_tieguanyin = { pan_fry = 6, steam = 3, innovation = 4 },
    tea_chrysanthemum = { dessert = 4, sweet_soup = 6, pan_fry = 3 },
    tea_shoumei    = { steam = 6, bun = 4, rice_roll = 3 },
    tea_longjing   = { innovation = 6, steam = 4, rice_roll = 5 },
}

-- ============================================================================
-- 顾客类型 (8种)
-- ============================================================================
Data.customerTypes = {
    old_neighbor = {
        id = "old_neighbor", name = "老街坊", emoji = "👴",
        spendingPower = 60, patience = 85,
        preferredItems = { "har_gow", "siu_mai", "phoenix_claw", "char_siu_bao", "sticky_rice_chicken", "steamed_rib" },
        preferredTea = "tea_puer",
        desc = "熟悉茶楼礼数，重视稳定味道。",
        feedbackGood = { "皮薄馅靓，有旧时味。", "今日虾饺够火候！", "茶都饮多杯，正！", "凤爪够软，茶客都中意。", "老字号就系要有呢个味！" },
        feedbackBad = { "唔够旧时味道……", "等太耐喇。", "今日差咗少少火候。" },
        orderQuotes = { "麦太放下手袋：照旧，一盅普洱两件先。", "坤伯推门就坐老位：都唔使睇餐牌喇。", "芬姨同隔壁桌倾偈：呢间虾饺系最正嘅。" },
        unlockDay = 1,
        waitWeight = 0.8, qualityWeight = 1.1, comfortWeight = 1.0,
        specialMechanic = "regular_growth_bonus",
    },
    retiree_opera = {
        id = "retiree_opera", name = "粤剧迷阿伯", emoji = "🎭",
        spendingPower = 65, patience = 90,
        preferredItems = { "phoenix_claw", "boat_congee", "steamed_rib", "sticky_rice_chicken", "red_bean_soup" },
        preferredTea = "tea_shoumei",
        desc = "喜欢慢慢坐，环境越舒服越满意。",
        feedbackGood = { "慢慢叹，舒服！", "有茶有戏，人生乐事。", "粥够绵，正！", "环境清静，正合我意。" },
        feedbackBad = { "太嘈喇，听唔到戏。", "茶都唔够热。", "等到我都想走。" },
        orderQuotes = { "华叔哼住粤曲坐低：来壶靓普洱，凤爪照旧。", "根叔打开收音机：唔急，慢慢叹。", "昌伯摆好雀笼：有粥就加碗粥先。" },
        unlockDay = 3,
        waitWeight = 0.7, qualityWeight = 1.0, comfortWeight = 1.3,
        specialMechanic = "opera_event",
    },
    office_worker = {
        id = "office_worker", name = "白领", emoji = "💼",
        spendingPower = 80, patience = 45,
        preferredItems = { "shrimp_rice_roll", "siu_mai", "char_siu_bao", "beef_rice_roll", "lava_bun" },
        preferredTea = "tea_chrysanthemum",
        desc = "时间紧，愿意为效率付费。",
        feedbackGood = { "快，滑，够饱。", "午休食这个刚刚好。", "效率高，下次还来。", "出餐快，好评！" },
        feedbackBad = { "太慢了，下次不来了。", "等到午休都没了。", "速度跟不上需求。" },
        orderQuotes = { "Lisa看了眼手表：肠粉加烧卖，快点出。", "阿Mark放下公文包：一份叉烧包带走得唔得？", "Jenny打开笔记本：先来杯香片，食完要赶回去开会。" },
        unlockDay = 5,
        waitWeight = 1.6, qualityWeight = 0.9, comfortWeight = 0.8,
        specialMechanic = "rush_order",
    },
    tourist = {
        id = "tourist", name = "外地游客", emoji = "📸",
        spendingPower = 90, patience = 65,
        preferredItems = { "har_gow", "egg_tart", "char_siu_bao", "truffle_fun_gor", "mango_pudding", "crystal_har_gow" },
        preferredTea = "tea_jasmine",
        desc = "喜欢招牌菜和有故事的点心。",
        feedbackGood = { "这个一定要拍照！", "广州早茶名不虚传～", "好好吃！下次还来！", "刚出炉很好吃。", "发朋友圈了！" },
        feedbackBad = { "跟想象中不太一样……", "等了好久啊。", "没什么特色。" },
        orderQuotes = { "小王举起手机：老板推荐什么？要出片的那种！", "外地夫妇翻着大众点评：虾饺和蛋挞来一份。", "背包客放下行李：听说广州早茶必须试，随便来几样招牌。" },
        unlockDay = 1,
        waitWeight = 1.0, qualityWeight = 1.2, comfortWeight = 1.0,
        specialMechanic = "share_bonus",
    },
    family = {
        id = "family", name = "家庭客", emoji = "👨‍👩‍👧",
        spendingPower = 85, patience = 70,
        preferredItems = { "char_siu_bao", "egg_tart", "siu_mai", "boat_congee", "ma_lai_go", "lava_bun", "mango_pudding" },
        preferredTea = "tea_chrysanthemum",
        desc = "点单多，适合圆桌和甜点。",
        feedbackGood = { "小朋友食得好开心！", "一家人饮茶，舒服。", "叉烧包好大个！", "小朋友最喜欢蛋挞。" },
        feedbackBad = { "等到小朋友都饿了。", "品种少了点……", "小朋友闹了。" },
        orderQuotes = { "妈妈抱住小朋友：先来蛋挞同叉烧包，小朋友肚饿喇。", "爷爷拉开椅子：坐呢度，叫多碗粥。", "爸爸数人头：六个人，要张大圆桌。" },
        unlockDay = 2,
        waitWeight = 1.0, qualityWeight = 1.0, comfortWeight = 1.2,
        specialMechanic = "large_order",
    },
    business = {
        id = "business", name = "商务茶客", emoji = "🤵",
        spendingPower = 130, patience = 60,
        preferredItems = { "truffle_fun_gor", "har_gow", "steamed_rib", "crystal_har_gow", "lotus_cake", "tofu_roll" },
        preferredTea = "tea_longjing",
        desc = "客单价高，差评影响也大。",
        feedbackGood = { "有新意，适合招待客人。", "环境和出品都不错。", "上次带客户来过，很满意。" },
        feedbackBad = { "服务不够档次。", "等太久，影响谈事。", "这品质不值这个价。" },
        orderQuotes = { "陈总挂断电话：来壶好茶，松露粉果有没有？", "林生翻开菜牌：招牌蒸点来两轮，包间有冇？", "黄董带着客人进来：安排最好的，唔好失礼。" },
        unlockDay = 8,
        waitWeight = 1.1, qualityWeight = 1.4, comfortWeight = 1.4,
        specialMechanic = "high_review_impact",
    },
    food_kol = {
        id = "food_kol", name = "食评KOL", emoji = "📱",
        spendingPower = 120, patience = 60,
        preferredItems = { "truffle_fun_gor", "har_gow", "shrimp_rice_roll", "crystal_har_gow", "mango_pudding", "lava_bun" },
        preferredTea = "tea_longjing",
        desc = "探店可能带来流量，也可能放大问题。",
        feedbackGood = { "有记忆点，值得出片。", "这个虾饺必须推荐！", "环境不错，出片率高。" },
        feedbackBad = { "这出品不值得写。", "名不副实，差评预警。", "失望，不会推荐。" },
        orderQuotes = { "博主架好三脚架：老板，出品摆盘讲究点，我要拍。", "美食号小编推推眼镜：听说你们虾饺有故事？", "探店达人打开补光灯：每道菜都来一份，我全部试。" },
        unlockDay = 10,
        waitWeight = 1.2, qualityWeight = 1.6, comfortWeight = 1.0,
        specialMechanic = "traffic_or_bad_review",
    },
    student = {
        id = "student", name = "学生", emoji = "🎒",
        spendingPower = 45, patience = 65,
        preferredItems = { "char_siu_bao", "egg_tart", "radish_cake", "ma_lai_go", "ham_sui_gok", "red_bean_soup" },
        preferredTea = "tea_chrysanthemum",
        desc = "价格敏感，喜欢活动和甜点。",
        feedbackGood = { "便宜又顶肚。", "同学说这里蛋挞好吃！", "性价比高～", "下课就来！" },
        feedbackBad = { "有点贵……", "量少了点。", "不如隔壁便宜。" },
        orderQuotes = { "几个同学挤一张桌：萝卜糕同蛋挞，AA啦！", "小妹妹数零钱：叉烧包够唔够钱？", "戴耳机的男生：随便，有蛋挞就得。" },
        unlockDay = 4,
        waitWeight = 1.0, qualityWeight = 0.8, comfortWeight = 0.7,
        specialMechanic = "event_participation",
    },
}

--- 根据天数获取可出现的顾客权重列表
---@param day number
---@return table
function Data.getCustomerWeights(day)
    local weights = {}
    local defs = {
        { id = "old_neighbor",   weight = 40 },
        { id = "retiree_opera",  weight = 15 },
        { id = "office_worker",  weight = 15 },
        { id = "tourist",        weight = 20 },
        { id = "family",         weight = 20 },
        { id = "business",       weight = 10 },
        { id = "food_kol",       weight = 8 },
        { id = "student",        weight = 18 },
    }
    for _, d in ipairs(defs) do
        local ct = Data.customerTypes[d.id]
        if ct and day >= ct.unlockDay then
            table.insert(weights, d)
        end
    end
    return weights
end

--- 根据天数获取已解锁的菜品列表
---@param day number
---@param facilities table|nil 已拥有设施 id 集合
---@return table itemIds
function Data.getUnlockedMenuItems(day, facilities)
    local items = {}
    for _, itemId in ipairs(Data.menuOrder) do
        local item = Data.menuItems[itemId]
        if item and day >= item.unlockDay then
            -- 检查设施需求
            if item.requireFacility then
                if facilities and facilities[item.requireFacility] then
                    table.insert(items, itemId)
                end
            else
                table.insert(items, itemId)
            end
        end
    end
    return items
end

-- ============================================================================
-- 员工
-- ============================================================================
Data.staffDefs = {
    staff_kun_uncle = {
        id = "staff_kun_uncle", name = "坤叔", role = "chef", rarity = 4,
        emoji = "👨‍🍳", hireCost = 8000,
        stats = { skill = 85, speed = 55, stamina = 70, charm = 50, creativity = 75, reliability = 90 },
        skills = { { id = "thin_wrapper_13", name = "薄皮十三褶", desc = "虾饺品质+12", effect = { itemBonus = { har_gow = 12 } } } },
        desc = "老师傅，擅长传统蒸点。",
    },
    staff_fang_auntie = {
        id = "staff_fang_auntie", name = "芳姨", role = "tea_server", rarity = 3,
        emoji = "👩", hireCost = 5000,
        stats = { skill = 70, speed = 65, stamina = 80, charm = 85, creativity = 40, reliability = 88 },
        skills = { { id = "watchful_tea", name = "眼观六路", desc = "茶服务满意度+8", effect = { teaBonus = 8 } } },
        desc = "熟悉街坊，续水快准。",
    },
    staff_ajun = {
        id = "staff_ajun", name = "阿俊", role = "runner", rarity = 2,
        emoji = "🏃", hireCost = 2500,
        stats = { skill = 45, speed = 85, stamina = 75, charm = 70, creativity = 35, reliability = 65 },
        skills = { { id = "fast_runner", name = "快脚七", desc = "等待惩罚-8%", effect = { waitReduce = 0.08 } } },
        desc = "年轻跑堂，腿脚快。",
    },
    staff_ho_buyer = {
        id = "staff_ho_buyer", name = "何叔", role = "buyer", rarity = 3,
        emoji = "🧑‍🌾", hireCost = 4500,
        stats = { skill = 65, speed = 50, stamina = 70, charm = 60, creativity = 45, reliability = 80 },
        skills = { { id = "familiar_price", name = "熟人价", desc = "食材采购-5%", effect = { costReduce = 0.05 } } },
        desc = "认识不少市场档主。",
    },
    staff_clean_ming = {
        id = "staff_clean_ming", name = "明姐", role = "cleaner", rarity = 2,
        emoji = "🧹", hireCost = 2200,
        stats = { skill = 55, speed = 60, stamina = 85, charm = 50, creativity = 30, reliability = 90 },
        skills = { { id = "shine_clean", name = "光洁如新", desc = "每日卫生+15", effect = { hygieneBonus = 15 } } },
        desc = "做事细心，店里总是亮堂。",
    },
}

Data.staffOrder = { "staff_kun_uncle", "staff_fang_auntie", "staff_ajun", "staff_ho_buyer", "staff_clean_ming" }

Data.roleNames = {
    chef = "点心师傅", tea_server = "茶水阿姐", runner = "跑堂",
    buyer = "采购", cleaner = "清洁", cashier = "收银",
}

Data.rarityNames  = { "普通", "熟练", "精通", "传承", "宗师" }
Data.rarityColors = {
    { 160, 160, 160, 255 },  -- 1 灰
    { 80, 140, 220, 255 },   -- 2 蓝
    { 160, 80, 200, 255 },   -- 3 紫
    { 220, 150, 30, 255 },   -- 4 橙
    { 220, 40, 40, 255 },    -- 5 红
}

-- ============================================================================
-- 设施
-- ============================================================================
Data.facilityDefs = {
    old_steamer     = { id = "old_steamer",     name = "旧式蒸柜",   type = "kitchen", emoji = "♨️",  maxLevel = 5, baseCost = 1000, desc = "初始蒸点设备。",           effect = "蒸点品质+5/级" },
    small_oven      = { id = "small_oven",      name = "小烤炉",     type = "kitchen", emoji = "🔥",  maxLevel = 5, baseCost = 2000, desc = "解锁蛋挞等烘烤点心。",     effect = "解锁甜点，品质+5/级" },
    rice_roll_stove = { id = "rice_roll_stove", name = "肠粉炉",     type = "kitchen", emoji = "🍳",  maxLevel = 5, baseCost = 2500, desc = "解锁肠粉类点心。",         effect = "解锁肠粉，速度+20" },
    tea_counter     = { id = "tea_counter",     name = "茶水台",     type = "service", emoji = "🫖",  maxLevel = 5, baseCost = 1200, desc = "提高茶位满意度。",         effect = "茶服务+5/级" },
    round_table     = { id = "round_table",     name = "圆桌",       type = "seat",    emoji = "🪑",  maxLevel = 10,baseCost = 800,  desc = "增加座位，适合家庭客。",   effect = "座位+4，舒适+3/级" },
    cold_storage    = { id = "cold_storage",    name = "后厨冷柜",   type = "storage", emoji = "❄️",   maxLevel = 5, baseCost = 2500, desc = "降低食材损耗。",           effect = "损耗-20%/级" },
    signboard       = { id = "signboard",       name = "老字号招牌", type = "brand",   emoji = "🪧",  maxLevel = 5, baseCost = 5000, desc = "提高品牌和游客客流。",     effect = "口碑+30，游客+10%" },
    booth_seat      = { id = "booth_seat",      name = "卡座",       type = "seat",    emoji = "🛋️",  maxLevel = 5, baseCost = 3000, desc = "提升白领满意度。",         effect = "舒适+18，白领+5" },
    private_room    = { id = "private_room",    name = "小包间",     type = "seat",    emoji = "🚪",  maxLevel = 3, baseCost = 8000, desc = "高端商务客需要。",         effect = "解锁商务客，舒适+25" },
    opera_teahouse  = { id = "opera_teahouse",  name = "粤剧茶座",   type = "culture", emoji = "🎵",  maxLevel = 3, baseCost = 10000,desc = "增强文化氛围。",           effect = "粤剧迷+20%，舒适+20" },
}

Data.facilityOrder = {
    "old_steamer", "tea_counter", "round_table", "cold_storage",
    "small_oven", "rice_roll_stove", "signboard",
    "booth_seat", "private_room", "opera_teahouse",
}

--- 设施升级费用
function Data.facilityUpgradeCost(facilityId, currentLevel)
    local f = Data.facilityDefs[facilityId]
    if not f then return 99999 end
    return math.floor(f.baseCost * (1 + currentLevel * 0.6))
end

-- ============================================================================
-- 随机事件
-- ============================================================================
Data.events = {
    {
        id = "event_open_lid_refill", name = "茶壶开盖", phase = "business", weight = 120, minDay = 1,
        text = "一桌老街坊把茶壶盖掀开半边，继续聊着街口新开的糖水铺。芳姨向你递了个眼神：这是要续水。",
        emoji = "🫖",
        choices = {
            { id = "refill_now",  text = "立刻续水",     effect = { satisfaction = 8, cash = 0 },      feedback = "芳姨麻利地提壶续水，老街坊满意地点头。" },
            { id = "after_food",  text = "先出餐再续",   effect = { satisfaction = 2, cash = 0 },      feedback = "出餐要紧，续水稍后。街坊嘀咕了两句但也理解。" },
            { id = "trainee_try", text = "让新人练手",   effect = { satisfaction = -3, staffExp = 10 }, feedback = "新人手抖了一下，洒了几滴，但总算完成了——下次会更好。" },
        },
    },
    {
        id = "event_shrimp_price_up", name = "鲜虾涨价", phase = "prepare", weight = 100, minDay = 2,
        text = "采购阿叔皱着眉头说：“今日靓虾少，价钱硬咗少少。”",
        emoji = "💰",
        choices = {
            { id = "buy_good", text = "照买靓虾（虾+5，多花¥30）", effect = { addIngredient = { id = "shrimp", qty = 5 }, cash = -30, satisfaction = 5 }, feedback = "贵是贵了点，但虾饺的品质不能妥协。" },
            { id = "push_bao", text = "改推叉烧包",               effect = { satisfaction = 0, reputation = 2 },                                        feedback = "灵活变通，叉烧包照样受欢迎。" },
            { id = "cut_menu", text = "今日虾饺暂停",              effect = { satisfaction = -5, cash = 0 },                                              feedback = "有些街坊失望地叹了口气。" },
        },
    },
    {
        id = "event_kol_visit", name = "KOL探店", phase = "business", weight = 60, minDay = 5,
        text = "一个举着手机稳定器的年轻人走进店里，镜头扫过蒸笼和招牌。他问：“老板，第一次来应该点什么？”",
        emoji = "📱",
        choices = {
            { id = "recommend_sig", text = "推荐招牌虾饺",   effect = { reputation = 10, satisfaction = 5 },  feedback = "KOL尝了一口，竖起大拇指：「这个必须推荐！」" },
            { id = "recommend_set", text = "推荐套餐",       effect = { cash = 30, reputation = 5 },          feedback = "套餐组合不错，视频点赞量可观。" },
            { id = "tell_story",    text = "讲阿公的故事",   effect = { reputation = 15, satisfaction = 0 },  feedback = "KOL被故事打动了，写了一篇走心长文。" },
        },
    },
    {
        id = "event_peak_queue", name = "门口排长龙", phase = "business", weight = 100, minDay = 3,
        text = "门口排起长龙，阿俊一边擦汗一边问：“老板，要不要加桌？”",
        emoji = "🧑‍🤝‍🧑",
        choices = {
            { id = "normal_queue", text = "按顺序来",       effect = { satisfaction = 0, reputation = 3 },    feedback = "秩序井然，虽然慢了点但口碑稳住了。" },
            { id = "rush_service", text = "加快出餐",       effect = { satisfaction = -5, cash = 20 },        feedback = "速度是快了，但有几笼点心火候差了。" },
            { id = "add_table",    text = "搬出折叠桌",     effect = { satisfaction = 3, cash = 0 },          feedback = "虽然挤了点，但街坊都能坐下，开心！" },
        },
    },
    {
        id = "event_rainy_morning", name = "小雨早晨", phase = "prepare", weight = 80, minDay = 1,
        text = "小雨打在骑楼檐边，街坊来得慢些，但愿意坐久一点。",
        emoji = "🌧️",
        choices = {
            { id = "warm_congee", text = "主推热粥",         effect = { satisfaction = 5, reputation = 3 },    feedback = "热粥配雨天，街坊暖到心里。" },
            { id = "hot_tea",     text = "茶水备足",         effect = { satisfaction = 3, cash = -5 },         feedback = "多备了茶叶，续水不断，气氛温馨。" },
        },
    },
    {
        id = "event_steamer_broken", name = "蒸柜故障", phase = "business", weight = 70, minDay = 4,
        text = "蒸柜突然冒出一阵白烟，坤叔皱起了眉头：“火力不稳，要调。”",
        emoji = "💨",
        choices = {
            { id = "fix_now",    text = "立刻修理（花¥50）",   effect = { cash = -50, satisfaction = 0 },       feedback = "坤叔三下五除二修好了，没耽误太久。" },
            { id = "cook_slow",  text = "减慢出餐速度",        effect = { satisfaction = -8, cash = 0 },        feedback = "出餐变慢了，几桌客人等得不耐烦。" },
        },
    },
    {
        id = "event_regular_birthday", name = "熟客生日", phase = "business", weight = 50, minDay = 5,
        text = "麦太今天生日，她像往常一样坐在靠窗的位置，等着“照旧”。",
        emoji = "🎂",
        choices = {
            { id = "free_dessert", text = "送一份蛋挞庆生",     effect = { cash = -12, reputation = 10, satisfaction = 15 }, feedback = "麦太眼眶微红：「多谢你记得！」全场街坊鼓掌。" },
            { id = "normal",       text = "正常服务",           effect = { satisfaction = 0, reputation = 0 },                feedback = "麦太没说什么，默默饮完茶就走了。" },
        },
    },
    {
        id = "event_health_check", name = "卫生检查", phase = "prepare", weight = 60, minDay = 6,
        text = "有人通知：今天可能有卫生部门来检查。",
        emoji = "🧼",
        choices = {
            { id = "deep_clean", text = "全面大扫除（花¥80）",   effect = { cash = -80, reputation = 8, satisfaction = 3 },  feedback = "检查顺利通过，还获得了卫生优秀评价！" },
            { id = "normal_clean", text = "按平时标准",          effect = { reputation = -5, satisfaction = 0 },              feedback = "勉强过关，但被提了几个整改意见。" },
        },
    },
    {
        id = "event_tourist_group", name = "旅行团到访", phase = "business", weight = 55, minDay = 4,
        text = "一辆旅游巴停在门口，导游带着十几个游客走进来：“听说这里的虾饺很正宗？”",
        emoji = "🚌",
        choices = {
            { id = "welcome",    text = "热情接待（压力大）",   effect = { cash = 60, satisfaction = -3 },      feedback = "游客们吃得开心，但后厨忙翻了。" },
            { id = "limit",      text = "告知需排队等位",       effect = { reputation = 5, cash = 20 },         feedback = "游客们理解地排队，秩序不乱。" },
        },
    },
    {
        id = "event_neighbor_gossip", name = "街坊八卦", phase = "business", weight = 90, minDay = 2,
        text = "几个街坊在聊天：“听讲隔壁街新开咗间茶楼，装修好靓。”",
        emoji = "💬",
        choices = {
            { id = "confidence", text = "我们味道取胜",          effect = { satisfaction = 3, reputation = 5 },   feedback = "你笑着说：「茶楼靠味道，唔靠装修。」街坊们纷纷点头。" },
            { id = "worry",      text = "得抓紧提升了",          effect = { satisfaction = 0, reputation = 0 },   feedback = "你暗下决心要把出品做得更好。" },
        },
    },
    -- ========== 新增 5 个事件 ==========
    {
        id = "event_wedding_order", name = "喜宴订单", phase = "prepare", weight = 45, minDay = 7,
        text = "有人打电话来：\xe2\x80\x9c老板，下个月我女嫁，想订二十围茶点，得唔得？\xe2\x80\x9d",
        emoji = "💒",
        choices = {
            { id = "accept_order",  text = "接下喜宴订单（+¥200，口碑+15）", effect = { cash = 200, reputation = 15 }, feedback = "大喜之日，茶点出品格外用心，街坊都在夸。" },
            { id = "decline_order", text = "婉拒（精力有限）",                effect = { reputation = -3 },             feedback = "对方有点失望，但也理解小店的难处。" },
        },
    },
    {
        id = "event_power_outage", name = "临时停电", phase = "business", weight = 50, minDay = 5,
        text = "啪——灯灭了。后厨一片漆黑，蒸柜也停了。街坊面面相觑。",
        emoji = "🔌",
        choices = {
            { id = "candle_mood",   text = "点蜡烛营造氛围",       effect = { satisfaction = 5, reputation = 5 },   feedback = "烛光摇曳，反而多了几分怀旧气氛，街坊觉得有意思。" },
            { id = "close_early",   text = "提前收市",             effect = { satisfaction = -10, cash = -30 },      feedback = "无奈提前关门，今天的营业额受了不少影响。" },
        },
    },
    {
        id = "event_old_recipe", name = "阿公旧菜谱", phase = "prepare", weight = 40, minDay = 8,
        text = "整理储物间时发现一本泛黄的手写菜谱，上面记着阿公当年的独门配方。",
        emoji = "📜",
        choices = {
            { id = "study_recipe",  text = "仔细研读（灵感+20）",  effect = { inspiration = 20 },                   feedback = "字迹虽淡，配方的精妙之处让你心领神会。" },
            { id = "frame_it",      text = "裱起来挂墙上",         effect = { reputation = 8 },                     feedback = "菜谱挂在店内，街坊都说有历史味道。" },
        },
    },
    {
        id = "event_ingredient_surplus", name = "市场尾货", phase = "prepare", weight = 70, minDay = 3,
        text = "市场收市前，档主拉住你：\xe2\x80\x9c最后呢批排骨同萝卜，平卖你啦！\xe2\x80\x9d",
        emoji = "🏷️",
        choices = {
            { id = "buy_surplus",   text = "低价扫货（排骨+3，萝卜+5，花¥25）", effect = { addIngredients = { { id = "spare_rib", qty = 3 }, { id = "radish", qty = 5 } }, cash = -25 }, feedback = "捡到便宜了！不过要趁新鲜赶紧用。" },
            { id = "pass",          text = "算了，今日够用",                      effect = { satisfaction = 0 },                                         feedback = "宁缺勿滥，食材品质才是关键。" },
        },
    },
    {
        id = "event_kid_crying", name = "小朋友闹脾气", phase = "business", weight = 65, minDay = 2,
        text = "一个小朋友在店里哭闹不止，旁边的家长手足无措，其他客人面有不悦。",
        emoji = "😭",
        choices = {
            { id = "give_treat",    text = "送一份小甜点安抚",    effect = { cash = -8, satisfaction = 8, reputation = 5 },  feedback = "小朋友拿到蛋挞立刻破涕为笑，家长连声道谢。" },
            { id = "do_nothing",    text = "让家长自己处理",      effect = { satisfaction = -5 },                             feedback = "哭声持续了一阵，几桌客人皱了皱眉。" },
        },
    },
}

-- ============================================================================
-- 章节
-- ============================================================================
Data.chapters = {
    { id = "chapter_01", name = "街口第一笼", order = 1, unlockRep = 0,   intro = "阿公茶档重新开门，第一笼虾饺要稳。",           reward = { cash = 1000 } },
    { id = "chapter_02", name = "西关熟客",   order = 2, unlockRep = 100, intro = "熟客开始回来了，茶水和礼数都要跟上。",           reward = { cash = 2000, reputation = 20 } },
    { id = "chapter_03", name = "星期美点",   order = 3, unlockRep = 300, intro = "茶楼要有新意，坤叔提起了当年的星期美点。",       reward = { cash = 3000 } },
    { id = "chapter_04", name = "茶楼高峰",   order = 4, unlockRep = 600, intro = "人多起来，真正考验翻台和后厨。",                 reward = { cash = 5000 } },
    { id = "chapter_05", name = "探店风波",   order = 5, unlockRep = 1000,intro = "镜头来了，好评和差评都会被放大。",               reward = { cash = 8000, reputation = 50 } },
}

-- ============================================================================
-- 每日任务
-- ============================================================================
Data.dailyQuests = {
    { id = "quest_serve_5",   name = "今日第一笼",     target = "serve",     targetCount = 5,  reward = { cash = 300 },          desc = "服务5桌客人" },
    { id = "quest_no_bad",    name = "零差评日",       target = "no_bad",    targetCount = 0,  reward = { reputation = 10 },     desc = "今日无差评" },
    { id = "quest_earn_200",  name = "营收达标",       target = "income",    targetCount = 200,reward = { cash = 150 },          desc = "今日营收≥200" },
    { id = "quest_full_serve",name = "全员服务",       target = "full_serve",targetCount = 0,  reward = { cash = 500, reputation = 5 }, desc = "服务所有顾客" },
}

-- ============================================================================
-- 研发配方: 灵感 + 食材 → 解锁新菜
-- ============================================================================
Data.researchRecipes = {
    {
        id = "research_egg_tart",
        name = "蛋挞研发",
        desc = "尝试用牛奶和鸡蛋做出酥脆蛋挞。",
        resultItem = "egg_tart",
        inspirationCost = 30,
        ingredients = { { id = "egg", qty = 2 }, { id = "milk", qty = 2 }, { id = "flour", qty = 1 } },
        requireDay = 3,
    },
    {
        id = "research_rice_roll",
        name = "鲜虾肠粉研发",
        desc = "尝试用米浆和鲜虾做出滑嫩肠粉。",
        resultItem = "shrimp_rice_roll",
        inspirationCost = 40,
        ingredients = { { id = "shrimp", qty = 3 }, { id = "rice_milk", qty = 2 } },
        requireDay = 4,
    },
    {
        id = "research_radish_cake",
        name = "萝卜糕研发",
        desc = "用新鲜萝卜研制香煎萝卜糕。",
        resultItem = "radish_cake",
        inspirationCost = 25,
        ingredients = { { id = "radish", qty = 3 }, { id = "flour", qty = 2 } },
        requireDay = 5,
    },
    {
        id = "research_truffle",
        name = "黑松露素粉果研发",
        desc = "大胆创新，用黑松露提升传统粉果。",
        resultItem = "truffle_fun_gor",
        inspirationCost = 60,
        ingredients = { { id = "truffle", qty = 2 }, { id = "wheat_starch", qty = 2 } },
        requireDay = 8,
    },
    -- Phase 3.5 新增研发
    {
        id = "research_ma_lai_go",
        name = "马拉糕研发",
        desc = "用鸡蛋和冰糖蒸出松软马拉糕。",
        resultItem = "ma_lai_go",
        inspirationCost = 15,
        ingredients = { { id = "egg", qty = 3 }, { id = "sugar", qty = 2 }, { id = "flour", qty = 1 } },
        requireDay = 1,
    },
    {
        id = "research_sticky_rice_chicken",
        name = "糯米鸡研发",
        desc = "荷叶包裹糯米和鸡肉，蒸出传统风味。",
        resultItem = "sticky_rice_chicken",
        inspirationCost = 20,
        ingredients = { { id = "glutinous_rice", qty = 3 }, { id = "chicken_feet", qty = 2 }, { id = "dried_shrimp", qty = 1 } },
        requireDay = 2,
    },
    {
        id = "research_lava_bun",
        name = "流沙包研发",
        desc = "咸蛋黄牛油馅，咬一口金沙流出。",
        resultItem = "lava_bun",
        inspirationCost = 35,
        ingredients = { { id = "salted_egg", qty = 3 }, { id = "butter", qty = 2 }, { id = "flour", qty = 1 } },
        requireDay = 3,
    },
    {
        id = "research_tofu_roll",
        name = "鲜虾腐皮卷研发",
        desc = "腐皮包裹鲜虾，外酥里嫩。",
        resultItem = "tofu_roll",
        inspirationCost = 30,
        ingredients = { { id = "tofu_skin", qty = 2 }, { id = "shrimp", qty = 3 } },
        requireDay = 4,
    },
    {
        id = "research_beef_rice_roll",
        name = "牛肉肠粉研发",
        desc = "嫩滑牛肉配薄肠粉，酱油提味。",
        resultItem = "beef_rice_roll",
        inspirationCost = 35,
        ingredients = { { id = "beef", qty = 3 }, { id = "rice_milk", qty = 2 } },
        requireDay = 5,
    },
    {
        id = "research_red_bean_soup",
        name = "陈皮红豆沙研发",
        desc = "经典粤式糖水，陈皮提香红豆绵密。",
        resultItem = "red_bean_soup",
        inspirationCost = 25,
        ingredients = { { id = "red_bean", qty = 3 }, { id = "dried_tangerine", qty = 2 }, { id = "sugar", qty = 1 } },
        requireDay = 4,
    },
    {
        id = "research_ham_sui_gok",
        name = "咸水角研发",
        desc = "炸至金黄的咸水角，外脆内软。",
        resultItem = "ham_sui_gok",
        inspirationCost = 30,
        ingredients = { { id = "pork", qty = 2 }, { id = "dried_shrimp", qty = 2 }, { id = "glutinous_rice", qty = 2 } },
        requireDay = 6,
    },
    {
        id = "research_mango_pudding",
        name = "芒果布丁研发",
        desc = "新鲜芒果制成清甜布丁。",
        resultItem = "mango_pudding",
        inspirationCost = 35,
        ingredients = { { id = "mango", qty = 3 }, { id = "milk", qty = 2 }, { id = "sugar", qty = 1 } },
        requireDay = 6,
    },
    {
        id = "research_lotus_cake",
        name = "莲蓉糕研发",
        desc = "传统莲蓉配方，甜而不腻。",
        resultItem = "lotus_cake",
        inspirationCost = 45,
        ingredients = { { id = "lotus_paste", qty = 3 }, { id = "flour", qty = 2 } },
        requireDay = 8,
    },
    {
        id = "research_crystal_har_gow",
        name = "水晶虾饺皇研发",
        desc = "升级版虾饺，晶莹剔透卖相惊艳。",
        resultItem = "crystal_har_gow",
        inspirationCost = 70,
        ingredients = { { id = "shrimp", qty = 4 }, { id = "wheat_starch", qty = 3 } },
        requireDay = 10,
    },
}

-- ============================================================================
-- 熟客等级定义 (5级)
-- ============================================================================
Data.regularLevels = {
    { level = 1, name = "初识",   minVisits = 1,  minFriendship = 0,  bonus = 0,   desc = "刚来过几次的新面孔。" },
    { level = 2, name = "街坊",   minVisits = 3,  minFriendship = 2,  bonus = 3,   desc = "开始记得名字了。" },
    { level = 3, name = "常客",   minVisits = 8,  minFriendship = 5,  bonus = 6,   desc = "每次来都坐同一个位。" },
    { level = 4, name = "老友记", minVisits = 15, minFriendship = 10, bonus = 10,  desc = "一进门就喊：'照旧！'" },
    { level = 5, name = "自己人", minVisits = 25, minFriendship = 18, bonus = 15,  desc = "不是家人，胜似家人。" },
}

--- 获取熟客等级
---@param visits number
---@param friendship number
---@return table levelDef
function Data.getRegularLevel(visits, friendship)
    local result = Data.regularLevels[1]
    for _, lv in ipairs(Data.regularLevels) do
        if visits >= lv.minVisits and friendship >= lv.minFriendship then
            result = lv
        end
    end
    return result
end

-- ============================================================================
-- 舒适度计算: 设施 → 舒适度分
-- ============================================================================
Data.facilityComfortBonus = {
    round_table    = 3,   -- 每级+3
    booth_seat     = 5,   -- 每级+5 (卡座)
    private_room   = 8,   -- 每级+8 (包间)
    opera_teahouse = 7,   -- 每级+7 (粤剧)
    tea_counter    = 2,   -- 每级+2
}

--- 计算总舒适度
---@param facilities table { facilityId = level }
---@return number comfort score
function Data.calcComfort(facilities)
    local comfort = 10  -- 基础舒适度
    for facId, level in pairs(facilities) do
        local bonus = Data.facilityComfortBonus[facId] or 0
        comfort = comfort + bonus * level
    end
    return comfort
end

--- 食材损耗率(基于冷柜等级)
---@param facilities table
---@return number spoilRate 0~1
function Data.getSpoilRate(facilities)
    local base = 0.20  -- 20% 基础损耗
    local coldLevel = facilities["cold_storage"] or 0
    -- 每级冷柜减少 20% 的基础损耗
    local reduction = coldLevel * 0.20
    return math.max(0.02, base - base * reduction)
end

-- ============================================================================
-- 辅助函数
-- ============================================================================

-- ============================================================================
-- 成就 (6个)
-- ============================================================================
Data.achievements = {
    {
        id = "ach_one_pot_two_pieces", name = "一盅两件", emoji = "🍵",
        desc = "首次完成一笔含茶+2道点心的订单",
        reward = { cash = 500 },
        check = function(state)
            return state.stats and state.stats.fullOrderCount and state.stats.fullOrderCount >= 1
        end,
    },
    {
        id = "ach_refill_master", name = "开盖识做", emoji = "🫖",
        desc = "首次成功处理续水事件",
        reward = { reputation = 10 },
        check = function(state)
            return state.stats and state.stats.refillEventDone
        end,
    },
    {
        id = "ach_hargow_star3", name = "虾饺出笼", emoji = "🥟",
        desc = "虾饺达到三星品质",
        reward = { inspiration = 30 },
        check = function(state)
            return state.starLevels and state.starLevels["har_gow"] and state.starLevels["har_gow"].star >= 3
        end,
    },
    {
        id = "ach_yum_cha_30", name = "得闲饮茶", emoji = "☀️",
        desc = "经营满30天",
        reward = { reputation = 30 },
        check = function(state)
            return state.day >= 30
        end,
    },
    {
        id = "ach_old_friend", name = "老友记", emoji = "🤝",
        desc = "任意熟客达到五级「自己人」",
        reward = { cash = 1000 },
        check = function(state)
            if not state.regulars then return false end
            for _, reg in pairs(state.regulars) do
                local lv = Data.getRegularLevel(reg.visits, reg.friendship)
                if lv.level >= 5 then return true end
            end
            return false
        end,
    },
    {
        id = "ach_peak_clean", name = "爆场都稳", emoji = "💪",
        desc = "累计20次满服务（全部顾客）且无差评的营业日",
        reward = { cash = 800 },
        check = function(state)
            return state.stats and state.stats.perfectDays and state.stats.perfectDays >= 20
        end,
    },
}

-- ============================================================================
-- 每周任务 (2个)
-- ============================================================================
Data.weeklyQuests = {
    {
        id = "weekly_special_dim_sum", name = "星期美点", emoji = "✨",
        target = "research_or_sell_new", targetCount = 1,
        reward = { inspiration = 80 },
        desc = "本周研发或首次售出一道新菜品",
    },
    {
        id = "weekly_regular_story", name = "茶楼人情", emoji = "💕",
        target = "regular_events", targetCount = 5,
        reward = { reputation = 50 },
        desc = "本周处理5次随机事件",
    },
}

-- ============================================================================
-- 点心星级系统
-- ============================================================================
Data.starLevels = {
    { star = 1, name = "普通",   minServed = 0,   qualityBonus = 0  },
    { star = 2, name = "熟练",   minServed = 10,  qualityBonus = 3  },
    { star = 3, name = "精制",   minServed = 30,  qualityBonus = 6  },
    { star = 4, name = "上品",   minServed = 60,  qualityBonus = 10 },
    { star = 5, name = "极品",   minServed = 100, qualityBonus = 15 },
}

--- 获取菜品星级
---@param servedCount number 累计售出数
---@return table starDef
function Data.getStarLevel(servedCount)
    local result = Data.starLevels[1]
    for _, sl in ipairs(Data.starLevels) do
        if servedCount >= sl.minServed then
            result = sl
        end
    end
    return result
end

-- ============================================================================
-- 天气系统
-- ============================================================================
Data.weatherTypes = {
    { id = "sunny",  name = "晴天",   emoji = "☀️",  flowMult = 1.0, patienceMod = 0,  desc = "好天气，街坊出来饮茶。" },
    { id = "cloudy", name = "多云",   emoji = "⛅",  flowMult = 0.9, patienceMod = 5,  desc = "天色灰灰，但不影响饮茶的心情。" },
    { id = "rainy",  name = "小雨",   emoji = "🌧️",  flowMult = 0.7, patienceMod = 10, desc = "下雨天，来的人少但坐得久。" },
    { id = "hot",    name = "大热天", emoji = "🌡️",  flowMult = 1.1, patienceMod = -8, desc = "暑热难耐，茶水消耗快。" },
    { id = "cold",   name = "寒冷",   emoji = "🥶",  flowMult = 0.8, patienceMod = 5,  desc = "冷风嗖嗖，热粥最受欢迎。" },
}

--- 随机一个天气
---@return table weatherDef
function Data.rollWeather()
    local weights = { 40, 25, 15, 12, 8 }  -- sunny偏多
    local total = 0
    for _, w in ipairs(weights) do total = total + w end
    local roll = math.random(1, total)
    local acc = 0
    for i, w in ipairs(weights) do
        acc = acc + w
        if roll <= acc then return Data.weatherTypes[i] end
    end
    return Data.weatherTypes[1]
end

-- ============================================================================
-- 收入乘数(按满意度区间)
-- ============================================================================
--- 根据满意度获取收入乘数
---@param satisfaction number
---@return number
function Data.getIncomeMultiplier(satisfaction)
    if satisfaction >= 90 then return 1.15
    elseif satisfaction >= 75 then return 1.00
    elseif satisfaction >= 60 then return 0.95
    elseif satisfaction >= 40 then return 0.85
    else return 0.70
    end
end

-- ============================================================================
-- 辅助函数
-- ============================================================================

--- 查找替代品: 同类别中可制作的菜品（排除原菜品）
---@param itemId string 缺货的菜品ID
---@param inventory table 当前库存
---@return table|nil substitute { itemId, name, emoji, qualityPenalty }
function Data.findSubstitute(itemId, inventory)
    local item = Data.menuItems[itemId]
    if not item then return nil end

    -- 同类别中找可做的
    local candidates = {}
    for _, candidateId in ipairs(Data.menuOrder) do
        if candidateId ~= itemId then
            local candidate = Data.menuItems[candidateId]
            if candidate and candidate.category == item.category and Data.canMake(candidateId, inventory) then
                table.insert(candidates, candidateId)
            end
        end
    end

    if #candidates == 0 then return nil end

    local chosen = candidates[math.random(1, #candidates)]
    local chosenItem = Data.menuItems[chosen]
    return {
        itemId = chosen,
        name = chosenItem.name,
        emoji = chosenItem.emoji,
        qualityPenalty = -12,  -- 替代品品质扣分
    }
end

function Data.getRecipe(itemId) return Data.recipes[itemId] end

function Data.canMake(itemId, inventory)
    local recipe = Data.recipes[itemId]
    if not recipe then return false end
    for _, ing in ipairs(recipe) do
        if (inventory[ing.id] or 0) < ing.qty then return false end
    end
    return true
end

function Data.consumeIngredients(itemId, inventory)
    if not Data.canMake(itemId, inventory) then return false end
    local recipe = Data.recipes[itemId]
    for _, ing in ipairs(recipe) do
        inventory[ing.id] = inventory[ing.id] - ing.qty
    end
    return true
end

--- 计算茶配加成
function Data.getTeaPairingBonus(teaId, dimSumCategory)
    local pairings = Data.teaPairings[teaId]
    if pairings and pairings[dimSumCategory] then
        return pairings[dimSumCategory]
    end
    return 0
end

return Data
