local FILES = { "Locale.lua", "Flavor.lua", "Data/Forever/Professions.lua", "Data/Forever/ClassSkills.lua", "Data/Forever/Cache.lua", "Index.lua", "Breakdown.lua",
  "Format.lua", "Names.lua", "Core.lua", "Tooltip.lua" }

local shift, alt = false, false
local postCall, spellPostCall
local function newTooltip(owner)
  local tt = { lines = {}, owner = owner, shown = true, refreshed = 0 }
  function tt:AddLine(text, r, g, b) self.lines[#self.lines + 1] = { text = text, r = r, g = g, b = b } end
  function tt:GetOwner() return self.owner end
  function tt:IsShown() return self.shown end
  function tt:Show() end
  tt.hooks = {}
  function tt:HookScript(name, fn) self.hooks[name] = self.hooks[name] or {}; table.insert(self.hooks[name], fn) end
  function tt:runHooks(name) for _, fn in ipairs(self.hooks[name] or {}) do fn(self) end end
  return tt
end
local NAMES = { [2589] = "亞麻布", [2996] = "亞麻布卷", [1251] = "亞麻繃帶", [2581] = "厚亞麻繃帶" }
local function boot(char)
  shift, alt = false, false
  H.reset({ locale = "zhTW", extra = {
    TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn)
      if kind == "ITEM" then postCall = fn elseif kind == "SPELL" then spellPostCall = fn end
    end },
    Enum = { TooltipDataType = { Item = "ITEM", Spell = "SPELL" } },
    IsShiftKeyDown = function() return shift end,
    IsAltKeyDown = function() return alt end,
    C_Item = { GetItemNameByID = function(id) return NAMES[id] end, RequestLoadItemDataByID = function() end },
    C_Spell = { GetSpellName = function() return nil end },
    GameTooltip = newTooltip(nil),
    hooksecurefunc = function() end,
  } })
  local ns = H.load(FILES)
  SkillsItemsGuideCharDB = char
  H.fire("ADDON_LOADED", "SkillsItemsGuide")
  H.fire("PLAYER_LOGIN")
  return ns
end

local function texts(tt) local t = {} for i, l in ipairs(tt.lines) do t[i] = l.text end return table.concat(t, "\n") end

local char = { professions = { ["197"] = true, ["129"] = true }, known = { ["2963"] = true }, opened = { ["197"] = true, ["129"] = true } }
local ns = boot(char)
H.check(type(postCall) == "function", "掛上 Item 類 tooltip 的 PostCall")

local bagButton = { GetBagID = function() return 0 end }
local tt = newTooltip(bagButton)
postCall(tt, { id = 2589 })
H.check(texts(tt):find("工程學（6）、鍛造（3）、急救（2）、裁縫（1）", 1, true), "平常加一行專業（數量）")
H.check(not texts(tt):find("亞麻布卷 亞麻布（2）", 1, true), "沒按 Shift 不列配方")
H.check(texts(tt):find("Alt+左鍵", 1, true) == nil, "沒按 Shift 時不出現開啟提示")

shift = true
tt = newTooltip(bagButton)
postCall(tt, { id = 2589 })
H.check(texts(tt):find("裁縫：亞麻布卷 亞麻布（2）", 1, true), "按 Shift 列有學專業的配方")
H.check(texts(tt):find("Alt+左鍵：開啟完整視窗", 1, true), "背包物品按 Shift 時有開啟提示")

local chatLink = {}
tt = newTooltip(chatLink)
postCall(tt, { id = 2589 })
H.check(texts(tt):find("Alt+左鍵", 1, true) == nil, "不是背包物品時沒有開啟提示")

tt = newTooltip(bagButton)
postCall(tt, { id = 999999 })
H.eq(#tt.lines, 0, "沒有用途的物品不加任何行")

-- 游標停在物品上按／放 Shift：重新產生 tooltip
-- 沿用 boot 時的 GameTooltip 物件：OnTooltipCleared 的 hook 掛在它身上
shift = false
local refreshed = 0
GameTooltip.owner = bagButton
GameTooltip.RefreshData = function() refreshed = refreshed + 1 end
GameTooltip:runHooks("OnTooltipCleared")
postCall(GameTooltip, { id = 2589 })
H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 1)
H.eq(refreshed, 1, "按下 Shift 時刷新顯示中的物品 tooltip")
H.fire("MODIFIER_STATE_CHANGED", "LALT", 1)
H.eq(refreshed, 1, "按 Alt 不刷新")

-- 2026-12-02 使用者回報：游標停在玩家／NPC 上按 Shift，插件叫 RefreshData 重建單位 tooltip，
-- 在 tainted 狀態下 Blizzard 讀到 secret value（UnitPlayerControlled）報錯。
-- 單位 tooltip 會清空內容、但不會經過物品 post-call → 不得刷新
GameTooltip:runHooks("OnTooltipCleared")
H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 0)
H.eq(refreshed, 1, "tooltip 換成非物品內容（單位等）後按 Shift 不刷新")

-- 別的 tooltip（例如聊天連結的 ItemRefTooltip）填物品，不算 GameTooltip 是物品
postCall(newTooltip(chatLink), { id = 2589 })
H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 1)
H.eq(refreshed, 1, "其他 tooltip 是物品時，GameTooltip 仍不刷新")

-- 再回到物品：恢復刷新
postCall(GameTooltip, { id = 2589 })
H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 1)
H.eq(refreshed, 2, "GameTooltip 重新填入物品後，按 Shift 恢復刷新")

GameTooltip.shown = false
H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 0)
H.eq(refreshed, 2, "tooltip 沒顯示時不刷新")
GameTooltip.shown = true

-- 法術 tooltip：一般法術（技能列等）不刷新；自家配方圖示（拆解樹）的法術 tooltip 照舊刷新
H.check(type(spellPostCall) == "function", "掛上 Spell 類 tooltip 的 PostCall")
ns.Window = {
  refreshTree = function() return false end,
  addTreeIfOwned = function() end,
  ownsTooltip = function(t) return t.ownedByTree == true end,
}
GameTooltip:runHooks("OnTooltipCleared")
spellPostCall(GameTooltip, {})
H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 1)
H.eq(refreshed, 2, "一般法術 tooltip 按 Shift 不刷新")
GameTooltip.ownedByTree = true
GameTooltip:runHooks("OnTooltipCleared")
spellPostCall(GameTooltip, {})
H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 1)
H.eq(refreshed, 3, "自家拆解樹的法術 tooltip 按 Shift 照舊刷新")
GameTooltip.ownedByTree = nil
ns.Window = nil

-- GameTooltip 沒有 HookScript（無法追蹤內容何時換掉）：載入不報錯，Shift 保守地不重畫
do
  local noHook = newTooltip(bagButton)
  noHook.HookScript = nil
  local n2 = 0
  noHook.RefreshData = function() n2 = n2 + 1 end
  H.reset({ locale = "zhTW", extra = {
    TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn) if kind == "ITEM" then postCall = fn end end },
    Enum = { TooltipDataType = { Item = "ITEM" } },
    IsShiftKeyDown = function() return false end, IsAltKeyDown = function() return false end,
    C_Item = { GetItemNameByID = function(id) return NAMES[id] end, RequestLoadItemDataByID = function() end },
    C_Spell = { GetSpellName = function() return nil end },
    GameTooltip = noHook, hooksecurefunc = function() end,
  } })
  local ok, err = pcall(function()
    H.load(FILES)
    H.fire("ADDON_LOADED", "SkillsItemsGuide"); H.fire("PLAYER_LOGIN")
  end)
  H.check(ok, "沒有 HookScript 時載入不報錯：" .. tostring(err))
  postCall(noHook, { id = 2589 })
  H.fire("MODIFIER_STATE_CHANGED", "LSHIFT", 1)
  H.eq(n2, 0, "沒有 HookScript 時 Shift 不重畫")
end

-- Alt+左鍵（不按 Shift／Ctrl）在背包物品上：開完整視窗並進入材料反查
local hooked
H.reset({ locale = "zhTW", extra = {
  ContainerFrameItemButtonMixin = { OnModifiedClick = function() end },
  hooksecurefunc = function(t, name, fn) if t == ContainerFrameItemButtonMixin and name == "OnModifiedClick" then hooked = fn end end,
  IsAltKeyDown = function() return alt end, IsShiftKeyDown = function() return shift end,
  C_Container = { GetContainerItemInfo = function(bag, slot) return { itemID = 2589 } end },
} })
ns = H.load(FILES)
local opened
ns.Window = { open = function(o) opened = o end }
H.fire("ADDON_LOADED", "SkillsItemsGuide")
H.check(type(hooked) == "function", "hook 背包按鈕的 OnModifiedClick")
local btn = { GetBagID = function() return 0 end, GetID = function() return 3 end }
alt, shift = true, false
hooked(btn, "LeftButton")
H.check(opened and opened.material == 2589, "Alt+左鍵開視窗並帶入材料")
opened = nil
alt, shift = true, true
hooked(btn, "LeftButton")
H.eq(opened, nil, "Shift+Alt 不開（那是拆堆疊）")
alt, shift = true, false
hooked(btn, "RightButton")
H.eq(opened, nil, "Alt+右鍵不開")

-- /sigcheck：已學配方對得上資料的比例
H.reset({ locale = "zhTW" })
ns = H.load(FILES)
H.fire("ADDON_LOADED", "SkillsItemsGuide")
SkillsItemsGuideCharDB.known = { ["2963"] = true, ["18560"] = true, ["99999999"] = true }
local r = ns.checkKnown()
H.eq(r.total, 3, "已學配方 3 個")
H.eq(r.matched, 2, "其中 2 個對得上資料")
H.eq(r.unmatched[1], 99999999, "列出對不上的 id")
H.check(type(SlashCmdList.SIGCHECK) == "function", "/sigcheck 已註冊")
