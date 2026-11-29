-- 語系完整性：zhTW／frFR 缺 key 時會靜默退回英文，所以每份 key 集合必須與 enUS 一致；英文、法文字串不得含 CJK
H.reset({ locale = "enUS" })
local ns = H.load({ "Locale.lua" })
local en = ns.LOCALES.enUS
H.check(type(en) == "table" and type(ns.LOCALES.zhTW) == "table" and type(ns.LOCALES.frFR) == "table",
  "ns.LOCALES 有 enUS、zhTW、frFR")
local function keys(t) local r = {} for k in pairs(t) do r[#r + 1] = k end table.sort(r) return r end
local function placeholders(s)
  local r = {}
  for spec in s:gsub("%%%%", ""):gmatch("%%[%d%.%-]*%a") do r[#r + 1] = spec end
  return table.concat(r, ",")
end

for _, loc in ipairs({ "zhTW", "frFR" }) do
  local zh = ns.LOCALES[loc]

  for _, k in ipairs(keys(en)) do H.check(zh[k] ~= nil, loc .. " 缺 key：" .. k) end
  for _, k in ipairs(keys(zh)) do H.check(en[k] ~= nil, "enUS 缺 key（" .. loc .. " 有）：" .. k) end

  -- 同一個 key 兩邊型別一致；表格（REP_RANKS）長度一致，格式字串的 % 佔位符數量一致
  for _, k in ipairs(keys(en)) do
    local a, b = en[k], zh[k]
    if b ~= nil then
      H.eq(type(b), type(a), loc .. " 型別一致：" .. k)
      if type(a) == "table" then
        H.eq(#b, #a, loc .. " 表格長度一致：" .. k)
      elseif type(a) == "string" and type(b) == "string" then
        H.eq(placeholders(b), placeholders(a), loc .. " 格式佔位符順序一致：" .. k)
      end
    end
  end
end

-- 來源功能新增的字串兩邊都要有
local NEW = { "SRC_TITLE", "SRC_AUTO", "SRC_TRAINER", "SRC_TRAINER_COST_FMT", "SRC_TRAINER_GUESS", "SRC_TRAINER_GUESS_HINT", "SRC_TRAINER_GUESS_HINT_FMT",
  "SRC_BOOK_FMT", "SRC_SIDE_A", "SRC_SIDE_H", "SRC_QUEST_FMT", "SRC_QUEST_AREA_FMT", "SRC_QUEST_AREA_ONLY_FMT",
  "SRC_MORE_FMT", "SRC_REQ_SKILL_FMT", "SRC_REQ_LEVEL_FMT", "SRC_BIND_1", "SRC_BIND_2", "SRC_REP_FMT",
  "SRC_RANGE_TITLE", "SRC_TAG_AUTO", "SRC_TAG_BOOK", "SRC_TAG_TRAINER", "REP_RANKS", "TRAINER_HINT" }
for _, k in ipairs(NEW) do
  H.check(en[k] ~= nil, "enUS 有來源字串：" .. k)
  H.check(ns.LOCALES.zhTW[k] ~= nil, "zhTW 有來源字串：" .. k)
  H.check(ns.LOCALES.frFR[k] ~= nil, "frFR 有來源字串：" .. k)
end
H.eq(#en.REP_RANKS, 8, "聲望等級 8 個")

-- 英文字串不含 CJK（UTF-8 CJK 與全形標點的首位元組 >= 0xE3）
local function hasCJK(s) for i = 1, #s do if s:byte(i) >= 0xE3 then return true end end return false end
for _, loc in ipairs({ "enUS", "frFR" }) do
  local t = ns.LOCALES[loc]
  for _, k in ipairs(keys(t)) do
    local v = t[k]
    if type(v) == "string" then
      H.check(not hasCJK(v), loc .. " 不含中文：" .. k)
    elseif type(v) == "table" then
      for i, s in ipairs(v) do H.check(not hasCJK(s), loc .. " 不含中文：" .. k .. "[" .. i .. "]") end
    end
  end
end
-- 反向對照：zhTW 的來源標籤確實是中文（確認 hasCJK 判得出來）
H.check(hasCJK(ns.LOCALES.zhTW.SRC_TAG_AUTO), "hasCJK 能判出中文")

-- 職業、專業名稱：每種語言的 id 集合與 enUS 相同（缺項會靜默退回英文，而法文名稱可能本來就跟英文一樣，不能用「不同」判斷）
for _, pair in ipairs({ { "CLASS_NAMES", 9 }, { "PROF_NAMES", 14 } }) do
  local t = ns[pair[1]]
  local en = t.enUS
  local n = 0 for _ in pairs(en) do n = n + 1 end
  H.eq(n, pair[2], pair[1] .. " enUS 數量")
  for _, loc in ipairs({ "zhTW", "frFR" }) do
    for id in pairs(en) do H.check(t[loc][id] ~= nil, pair[1] .. " " .. loc .. " 缺 " .. id) end
    for id in pairs(t[loc]) do H.check(en[id] ~= nil, pair[1] .. " " .. loc .. " 多出 " .. id) end
  end
end
