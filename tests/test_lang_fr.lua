-- 法文（spec 2026-11-29）：法文客戶端跟隨遊戲顯示法文；任何客戶端可在設定切成 Français
-- 哨兵：遊戲回 "G"..id；打包法術名稱用 Z／E／F 開頭；物品與類別用真資料
local files = H.tocFiles("SkillsItemsGuide_Forever.toc")
local LINEN, THUNDER = 2589, 19019
local FR_LINEN, FR_THUNDER = "Etoffe de lin", "Lame-tonnerre, épée bénie du Cherchevent"

local function boot(client, setting)
  H.reset({ locale = client, extra = {
    C_Item = {
      GetItemNameByID = function(id) return "G" .. id end,
      RequestLoadItemDataByID = function() end,
      GetItemClassInfo = function(c) return "G" .. c end,
      GetItemSubClassInfo = function(c, s) return "G" .. c .. "." .. s end,
    },
    C_Spell = { GetSpellName = function(id) return "G" .. id end, GetSpellTexture = function() return 1 end,
      GetSpellSubtext = function() return "Rank 5" end },
    C_Timer = { After = function() end },
    SecondsToTime = function() return "GAME" end,
    UnitClass = function() return "Mage", "MAGE", 8 end, UnitLevel = function() return 18 end,
    IsSpellKnown = function() return false end,
    hooksecurefunc = function() end,
    GameTooltip = { SetOwner = function() end, ClearLines = function() end, AddLine = function() end, Show = function() end,
      Hide = function() end, IsShown = function() return false end },
  } })
  SkillsItemsGuideDB = setting and { lang = setting } or nil
  local ns = H.load(files)
  H.fire("ADDON_LOADED", "SkillsItemsGuide")
  ns.Data.spellNames = { n = 2, ids = "a\n1\n", zhTW = "Z10\nZ11\n", enUS = "E10\nE11\n", frFR = "F10\n\n" } -- 11 沒有法文
  ns.Names._resetSpellCache()
  return ns
end

-- 語言解析：{ 客戶端, 設定, lang, useBundled, nameLang }
local CASES = {
  { "frFR", nil, "frFR", false, "frFR" }, { "frFR", "frFR", "frFR", false, "frFR" },
  { "frFR", "zhTW", "zhTW", true, "zhTW" }, { "frFR", "enUS", "enUS", true, "enUS" },
  { "enUS", "frFR", "frFR", true, "frFR" }, { "zhTW", "frFR", "frFR", true, "frFR" }, { "deDE", "frFR", "frFR", true, "frFR" },
}
for _, c in ipairs(CASES) do
  local ns = boot(c[1], c[2])
  local tag = c[1] .. "＋" .. tostring(c[2]) .. " "
  H.eq(ns.lang(), c[3], tag .. "lang")
  H.eq(ns.useBundled(), c[4], tag .. "useBundled")
  H.eq(ns.nameLang(), c[5], tag .. "nameLang")
end
H.eq(boot("frFR", nil).clientLang(), "frFR", "法文客戶端有對應語言")

-- 名稱來源：{ 客戶端, 設定, 法術 10, 物品亞麻布, 類別 4 }
local CASES2 = {
  { "frFR", nil,    "G10", "G2589", "G4" },             -- 跟隨遊戲：遊戲名稱優先（與英文客戶端相同）
  { "frFR", "enUS", "E10", "Linen Cloth", "encls" },
  { "enUS", "frFR", "F10", FR_LINEN, "frcls" },
  { "zhTW", "frFR", "F10", FR_LINEN, "frcls" },
  { "deDE", "frFR", "F10", FR_LINEN, "frcls" },
}
for _, c in ipairs(CASES2) do
  local ns = boot(c[1], c[2])
  local tag = c[1] .. "＋" .. tostring(c[2]) .. " "
  H.eq(ns.Names.spell(10), c[3], tag .. "法術名稱來源")
  H.eq(ns.Names.item(LINEN), c[4], tag .. "物品名稱來源")
  local want = ({ encls = ns.Data.itemClassesEn[4].name, frcls = ns.Data.itemClassesFr[4].name })[c[5]] or c[5]
  H.eq(ns.DbIndex.className(4), want, tag .. "物品類別名稱來源")
end
H.eq(boot("enUS", "frFR").DbIndex.className(4), "Armure", "法文類別是真資料")
H.eq(boot("enUS", "frFR").Names.spell(11), "G11", "打包法文缺 → 用遊戲名稱")

-- 搜尋
local function hit(n, q, id)
  for _, x in ipairs(n.DbIndex.items({ kind = "all" }, q).list) do if x == id then return true end end
  return false
end
local ns = boot("enUS", "frFR")
H.check(hit(ns, FR_THUNDER, THUNDER), "英文客戶端切法文：法文名稱搜得到非專業物品")
H.check(not hit(ns, "Thunderfury", THUNDER), "英文客戶端切法文：英文名稱搜不到")
ns = boot("frFR", nil)
H.check(hit(ns, FR_THUNDER, THUNDER), "法文客戶端跟隨遊戲：用打包法文名稱搜全部物品")
H.eq(ns.DbIndex.clientName(LINEN), FR_LINEN, "法文客戶端 clientName（物品等級比對 tooltip）是法文")

-- 沒選法文、也不是法文客戶端：不解法文名稱
ns = boot("enUS", nil)
hit(ns, "Linen", LINEN)
ns.Names.item(THUNDER)
H.eq(ns.DbIndex.allItems()[THUNDER].fr, nil, "英文跟隨遊戲時法文名稱不解碼")

-- 介面字串與職業、專業名稱
ns = boot("frFR", nil)
H.eq(ns.L.TAB_PROF, ns.LOCALES.frFR.TAB_PROF, "法文客戶端介面用法文")
H.check(ns.L.TAB_PROF ~= ns.LOCALES.enUS.TAB_PROF, "法文與英文不同")
H.eq(ns.L.class(8), "Mage", "職業名稱")
H.eq(ns.L.prof(171), "Alchimie", "專業名稱")

-- 立即切換
ns = boot("enUS", nil)
ns.setLang("frFR")
H.eq(ns.Names.spell(10), "F10", "setLang(frFR) 後立即用打包法文")
H.eq(ns.Names.item(LINEN), FR_LINEN, "物品也立即換")
H.eq(SkillsItemsGuideDB.lang, "frFR", "寫入存檔")
H.eq(ns.Names.spellSub(10), string.format(ns.LOCALES.frFR.RANK_FMT, 5), "子標題用法文格式重組")
ns.setLang(nil)
H.eq(ns.Names.item(LINEN), "G" .. LINEN, "切回跟隨遊戲")
