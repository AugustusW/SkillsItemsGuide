-- 物品 tooltip：平常一行「專業（數量）」，按住 Shift 列有學專業的配方（最多 8 條）
local _, ns = ...
local L = ns.L

local Tooltip = {}
ns.Tooltip = Tooltip

local GREY = { 0.8, 0.8, 0.8 }
local LEARNED = { 0.25, 1, 0.25 }
local UNLEARNED = { 0.6, 0.6, 0.6 }
local HINT = { 0.5, 0.5, 0.5 }

local function isBagButton(owner)
  return type(owner) == "table" and owner.GetBagID ~= nil
end

function Tooltip.add(tooltip, itemId)
  if not itemId then return end
  local line = ns.Format.countsLine(itemId, ns.Names)
  if not line then return end
  tooltip:AddLine(line, GREY[1], GREY[2], GREY[3], true)
  if IsShiftKeyDown and IsShiftKeyDown() then
    local sl = ns.Format.shiftLines(itemId, SkillsItemsGuideCharDB or {}, ns.Names)
    for _, l in ipairs(sl.lines) do
      local c = l.learned and LEARNED or UNLEARNED
      tooltip:AddLine(l.text, c[1], c[2], c[3], true)
    end
    if sl.more > 0 then tooltip:AddLine(string.format(L.SHIFT_MORE, sl.more), HINT[1], HINT[2], HINT[3]) end
    if sl.empty then tooltip:AddLine(sl.empty, HINT[1], HINT[2], HINT[3]) end
    if sl.notOpened then tooltip:AddLine(sl.notOpened, HINT[1], HINT[2], HINT[3]) end
    if isBagButton(tooltip:GetOwner()) then tooltip:AddLine(L.OPEN_HINT, HINT[1], HINT[2], HINT[3]) end
  end
end

-- GameTooltip 目前的內容是不是插件會加行的東西（物品，或自家拆解樹的法術）。
-- 2026-12-02：游標停在玩家／NPC 上按 Shift，插件照樣叫 RefreshData 重建單位 tooltip，
-- 這個呼叫從插件發出（tainted），Blizzard 在裡面讀到單位的 secret value 就報錯
-- （GameTooltip_UnitColor → UnitPlayerControlled）。單位、光環、一般法術這類 tooltip
-- 插件本來就沒有加任何行，不該由插件觸發重建。
-- 每次 tooltip 換內容都會觸發 OnTooltipCleared（先清標記），之後物品 post-call 才把標記設回來。
-- 掛不上 OnTooltipCleared 的 client 無法得知內容何時換掉，保守起見永遠不設標記（Shift 不重畫）
local refreshable, canTrack = false, false
local function markRefreshable(tooltip)
  if canTrack and tooltip == GameTooltip then refreshable = true end
end

-- 游標停在物品上按／放 Shift 時重新產生 tooltip
local function refresh()
  local tt = GameTooltip
  if not (tt and tt:IsShown()) then return end
  if ns.Window and ns.Window.refreshTree and ns.Window.refreshTree(tt) then return end
  if not refreshable then return end
  if tt.RefreshData then
    tt:RefreshData()
  else
    local owner = tt:GetOwner()
    local onEnter = owner and owner.GetScript and owner:GetScript("OnEnter")
    if onEnter then onEnter(owner) end
  end
end

ns.onLoad = ns.onLoad or {}
table.insert(ns.onLoad, function()
  if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
      -- 並排的配方書 tooltip 只顯示遊戲原本的內容，不加數量行與拆解樹
      if ns.SourceTip and ns.SourceTip.isSourceTip(tooltip) then return end
      markRefreshable(tooltip)
      -- 物品等級先插（改名稱下一行），再由 Tooltip.add 在最下面加專業數量
      if ns.ItemLevel then ns.ItemLevel.add(tooltip, data and data.id) end
      Tooltip.add(tooltip, data and data.id)
      if ns.Window and ns.Window.addTreeIfOwned then ns.Window.addTreeIfOwned(tooltip) end
    end)
    if Enum.TooltipDataType.Spell then
      TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Spell, function(tooltip)
        if ns.SourceTip and ns.SourceTip.isSourceTip(tooltip) then return end
        -- 只有自家拆解樹的法術 tooltip 需要 Shift 重畫；一般法術（技能列等）不碰
        if ns.Window and ns.Window.ownsTooltip and ns.Window.ownsTooltip(tooltip) then markRefreshable(tooltip) end
        if ns.Window and ns.Window.addTreeIfOwned then ns.Window.addTreeIfOwned(tooltip) end
      end)
    end
  end
  if GameTooltip and GameTooltip.HookScript then
    GameTooltip:HookScript("OnTooltipCleared", function() refreshable = false end)
    canTrack = true
  end
  local f = CreateFrame("Frame")
  f:RegisterEvent("MODIFIER_STATE_CHANGED")
  f:SetScript("OnEvent", function(_, _, key)
    if key == "LSHIFT" or key == "RSHIFT" then refresh() end
  end)
end)
