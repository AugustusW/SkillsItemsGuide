-- 介面文字與標點：依顯示語言（ns.lang()）。zhTW 用中文與全形標點，frFR 用法文，其他一律英文。
-- 顯示語言＝設定（SkillsItemsGuideDB.lang，永恆的設定頁）或客戶端語系。語系判斷只在這個檔（spec 2026-11-27 語言切換）。
local _, ns = ...

local LOCALES = {}
LOCALES.enUS = {
  ERRORS_TITLE = "SkillsItemsGuide: Error log", ERRORS_HINT = "Click the text, press Ctrl+A then Ctrl+C to copy, and paste it when reporting a problem.",
  ERRORS_EMPTY = "No errors recorded.", ERRORS_SELECT_ALL = "Select all", ERRORS_CLEAR = "Clear log",
  ERRORS_CLEAR_CONFIRM = "Clear all error records?\nThis cannot be undone. Copy the log first if a problem needs reporting.", ERRORS_CLEAR_OK = "Clear", ERRORS_CANCEL = "Cancel",
  OPEN = " (", CLOSE = ")", SEP = ", ", COLON = ": ",
  WITH_OLD_FMT = "%d, %d older", OLD_ONLY_FMT = "%d older",
  PROBE_TITLE = "SkillsItemsGuide probe",
  PROBE_HINT = "Click the text, Ctrl+A then Ctrl+C to copy, paste it back. Esc closes. Then follow the click test steps below.",
  PROBE_CLICK_STEPS = "Click test: use a stack of grey junk. Alt+left-click it in your bag (1) with the chat box closed, (2) with the chat box open, (3) with a vendor open. Then type /sigprobe again.",
  SLASH_TAKEN = "SkillsItemsGuide: %s is used by another addon, not registered.",
  TIMES = "x", SKILL = "skill", MATERIALS = "Materials", COOLDOWN = "Cooldown",
  COOLDOWN_FMT = "%s %d times (%s each)", MORE = "...%d more", ALTERNATIVES = "%d other ways to make this",
  ITEM_PLACEHOLDER = "Item #%d", RECIPE_PLACEHOLDER = "Recipe #%d",
  SHIFT_EMPTY = "None of your professions use this", SHIFT_MORE = "...%d more",
  OPEN_HINT = "Alt+left-click: open full window",
  COMPARTMENT_HINT = "Click to open or close the full window. Also /sig, or Alt+left-click an item in your bags.",
  USED_BY_FMT = "used by %d recipes", ALL_PROFESSIONS = "All professions", NAMES_LOADING = "Names loading...",
  SEARCH_EMPTY = "No results", PROF_EMPTY = "No recipe data", ADDON_TITLE = "SkillsItemsGuide",
  RECIPE_FMT = "Recipe: %s", BACK = "< Back", DOT = ", ",
  DB_MAT_FMT = "Reagent, used in %d recipes (%s)", DB_PRODUCT_FMT = "Craftable, %s",
  DB_CLASS_FMT = "Class skill, %s level %d", DB_COST_FMT = "Cost %s", DB_SUP_FMT = "Replaces %s",
  DB_RECIPE_FMT = "Recipe, %s", DB_YIELD_FMT = "Makes %s",
  TAB_ITEM = "Items", TAB_SPELL = "Spells", DB_ALL = "All", DB_MAT = "Reagents", DB_PRODUCT = "Craftable",
  DB_RECIPE = "Recipes", DB_CLASS = "Class skills", DB_ALL_ITEMS = "All items", DB_ALL_SPELLS = "All spells",
  DB_SEARCH_ITEM = "Search item names", DB_SEARCH_SPELL = "Search spell names",
  DB_ITEM_HINT = "Hover a row for the game tooltip; click a recipe-related item for details; Shift+click links it; Ctrl+click to try on",
  DB_SPELL_HINT = "Hover a row for the game tooltip; click to jump to it in its tab",
  DB_BACK_LIST = "< List", DB_MADE_BY_FMT = "Made by these recipes (%d)", DB_USED_BY_FMT = "Used in these recipes (%d)",
  SET_TITLE = "Language", SET_DESC = "Language for this addon's interface and names. The game's own tooltips and chat links stay in the game language.",
  SET_FOLLOW_FMT = "Follow game (now: %s)",
  TT_ILVL_FMT = "Item Level %d", RANK_FMT = "Rank %d", DUR_D_FMT = "%d Day", DUR_H_FMT = "%d Hr", DUR_M_FMT = "%d Min",
  DB_ILVL_FMT = "item level %d", DB_OVERFLOW_FMT = "...%d more, use search or a filter on the left", DB_MORE_FMT = "Show more (%d left)",
  TO_PROF = "Professions >", TO_SKILL = "Class skills >",
  DB_SOURCE_FMT = "Data: Blizzard API (%s, exported %s)",
  DB_SPELL_SOURCE_FMT = "Data: game client tables (%s), Blizzard API (%s)",
  DB_ALL_CLASSES = "All types", DB_ALL_QUALITY = "All qualities",
  QUALITY_NAMES = { [0] = "Poor", [1] = "Common", [2] = "Uncommon", [3] = "Rare", [4] = "Epic", [5] = "Legendary",
    [6] = "Artifact", [7] = "Heirloom" },
  TAB_PROF = "Professions", TAB_SKILL = "Class skills", CLEAR = "Clear", QUANTITY = "Qty",
  LIST_HINT = "Hover an icon for the breakdown, click + to expand", NOT_OPENED_FMT = "Open the %s window once to mark learned recipes",
  DATA_VERSION = "Data %s", FOOTER_FMT = "v%s · %s · %s  |  Data: Blizzard API %s", OVERFLOW_FMT = "...%d more, use search or pick a profession",
  CLASS_LABEL = "Class", SEARCH_SKILL = "Search skills", SHOW_LEARNED = "Learned", SHOW_AVAILABLE = "Can learn",
  SHOW_TOOLOW = "Level too low", LV_FMT = "Level %d", LV_CURRENT = " (current)", LV_NEXT = " (next)",
  YOU_FMT = "You: %s level %d", BROWSE_FMT = "Browsing: %s (learning state not checked)",
  NOT_TRAINER = "not from trainer", TRAINER_HINT = "Open your class trainer window once to show costs and verify levels",
  SOURCE_VERIFIED = "Verified (%s, %s)", SOURCE_CLIENT = "Client data (%s beta)", NO_SKILLS = "No skill data",
  CHECK_FMT = "SkillsItemsGuide: client reports %d learned recipes, %d match the bundled data",
  SRC_TITLE = "How to learn", SRC_AUTO = "Learned automatically with the profession", SRC_TRAINER = "Trainer",
  SRC_TRAINER_COST_FMT = "Trainer, cost %s", SRC_TRAINER_GUESS = "Trainer (inferred)",
  SRC_TRAINER_GUESS_HINT = "Open the profession trainer once to confirm and show the cost",
  SRC_TRAINER_GUESS_HINT_FMT = "Open a %s trainer once to confirm and show the cost",
  TRAINER_NOT_OPENED_FMT = "Open the %s trainer once to confirm recipe sources",
  SRC_BOOK_FMT = "Recipe: %s", SRC_SIDE_A = "[Alliance]", SRC_SIDE_H = "[Horde]",
  SRC_QUEST_FMT = "Quest reward: %s", SRC_QUEST_AREA_FMT = "%s (%s)", SRC_QUEST_AREA_ONLY_FMT = "Quest reward, area: %s",
  SRC_MORE_FMT = "%d more", SRC_REQ_SKILL_FMT = "Requires skill %d", SRC_REQ_LEVEL_FMT = "Level %d",
  SRC_BIND_1 = "Binds when picked up", SRC_BIND_2 = "Binds when equipped", SRC_REP_FMT = "%s: %s",
  SRC_RANGE_TITLE = "Skill points",
  SRC_TAG_AUTO = "Auto", SRC_TAG_BOOK = "Recipe", SRC_TAG_TRAINER = "Trainer",
  REP_RANKS = { "Hated", "Hostile", "Unfriendly", "Neutral", "Friendly", "Honored", "Revered", "Exalted" },
}
LOCALES.zhTW = {
  ERRORS_TITLE = "技能物品指南：錯誤紀錄", ERRORS_HINT = "點一下文字，按 Ctrl+A 再按 Ctrl+C 複製，回報問題時貼上。",
  ERRORS_EMPTY = "目前沒有錯誤紀錄。", ERRORS_SELECT_ALL = "全選", ERRORS_CLEAR = "清除紀錄",
  ERRORS_CLEAR_CONFIRM = "確定要清除全部錯誤紀錄嗎？\n清除後無法復原，回報問題前請先複製。", ERRORS_CLEAR_OK = "清除", ERRORS_CANCEL = "取消",
  OPEN = "（", CLOSE = "）", SEP = "、", COLON = "：",
  WITH_OLD_FMT = "%d，舊資料片 %d", OLD_ONLY_FMT = "舊資料片 %d",
  PROBE_TITLE = "SkillsItemsGuide 探測",
  PROBE_HINT = "點一下文字，按 Ctrl+A 再按 Ctrl+C 複製，貼回 Telegram。按 Esc 關閉。接著照下面的點擊測試做。",
  PROBE_CLICK_STEPS = "點擊測試：請用一疊灰色垃圾，在背包對它 Alt+左鍵：(1) 聊天框關著、(2) 聊天輸入框開著、(3) 商人視窗開著，各一次。做完再打一次 /sigprobe。",
  SLASH_TAKEN = "SkillsItemsGuide：%s 已被其他插件使用，不註冊。",
  TIMES = "×", SKILL = "技能", MATERIALS = "原料", COOLDOWN = "冷卻",
  COOLDOWN_FMT = "%s 共 %d 次（每次 %s）", MORE = "…還有 %d 項", ALTERNATIVES = "另有 %d 種做法",
  ITEM_PLACEHOLDER = "物品 #%d", RECIPE_PLACEHOLDER = "配方 #%d",
  SHIFT_EMPTY = "沒有學會的專業用到它", SHIFT_MORE = "…還有 %d 條",
  OPEN_HINT = "Alt+左鍵：開啟完整視窗",
  COMPARTMENT_HINT = "點擊開關完整視窗。也可以輸入 /sig，或在背包物品上 Alt+左鍵。",
  USED_BY_FMT = "被 %d 條配方使用", ALL_PROFESSIONS = "全部專業", NAMES_LOADING = "名稱載入中…",
  SEARCH_EMPTY = "沒有符合的結果", PROF_EMPTY = "這個專業沒有配方資料", ADDON_TITLE = "技能物品指南",
  RECIPE_FMT = "配方：%s", BACK = "← 返回", DOT = "，",
  DB_MAT_FMT = "配方材料，用於 %d 條配方（%s）", DB_PRODUCT_FMT = "可製作，%s",
  DB_CLASS_FMT = "職業技能，%s %d 級", DB_COST_FMT = "學費 %s", DB_SUP_FMT = "取代 %s",
  DB_RECIPE_FMT = "專業配方，%s", DB_YIELD_FMT = "產出 %s",
  TAB_ITEM = "物品", TAB_SPELL = "法術", DB_ALL = "全部", DB_MAT = "配方材料", DB_PRODUCT = "可製作",
  DB_RECIPE = "專業配方", DB_CLASS = "職業技能", DB_ALL_ITEMS = "全部物品", DB_ALL_SPELLS = "全部法術",
  DB_SEARCH_ITEM = "搜尋物品名稱", DB_SEARCH_SPELL = "搜尋法術名稱",
  DB_ITEM_HINT = "滑鼠移到列上看遊戲 tooltip；有「>」的點一下看配方；Shift+點貼連結；Ctrl+點試穿",
  DB_SPELL_HINT = "滑鼠移上去看遊戲 tooltip；點一下跳到對應分頁的那一列",
  DB_BACK_LIST = "← 清單", DB_MADE_BY_FMT = "由這些配方製作（%d）", DB_USED_BY_FMT = "用於這些配方（%d）",
  SET_TITLE = "語言", SET_DESC = "切換技能物品指南的介面與名稱語言。遊戲本身的提示框與聊天連結仍是遊戲語言。",
  SET_FOLLOW_FMT = "跟隨遊戲（目前：%s）",
  TT_ILVL_FMT = "物品等級 %d", RANK_FMT = "等級 %d", DUR_D_FMT = "%d 天", DUR_H_FMT = "%d 小時", DUR_M_FMT = "%d 分鐘",
  DB_ILVL_FMT = "物品等級 %d", DB_OVERFLOW_FMT = "…還有 %d 筆，請用搜尋或左側篩選縮小範圍", DB_MORE_FMT = "顯示更多（還有 %d 筆）",
  TO_PROF = "到專業分頁 >", TO_SKILL = "到職業技能 >",
  DB_SOURCE_FMT = "資料來源：Blizzard API（%s，%s 匯出）",
  DB_SPELL_SOURCE_FMT = "資料來源：遊戲客戶端資料表（%s）、Blizzard API（%s）",
  DB_ALL_CLASSES = "全部類別", DB_ALL_QUALITY = "全部品質",
  QUALITY_NAMES = { [0] = "粗糙", [1] = "普通", [2] = "優秀", [3] = "精良", [4] = "史詩", [5] = "傳說",
    [6] = "神器", [7] = "傳家寶" },
  TAB_PROF = "專業", TAB_SKILL = "職業技能", CLEAR = "清除", QUANTITY = "數量",
  LIST_HINT = "滑鼠移到圖示看拆解，點 + 展開", NOT_OPENED_FMT = "開一次%s視窗即可標示已學",
  DATA_VERSION = "資料版本 %s", FOOTER_FMT = "v%s · %s · 問題回報 %s  |  資料來源：Blizzard API %s", OVERFLOW_FMT = "…還有 %d 條，請用搜尋或選專業縮小範圍",
  CLASS_LABEL = "職業", SEARCH_SKILL = "搜尋技能", SHOW_LEARNED = "已學會", SHOW_AVAILABLE = "可以學但還沒學",
  SHOW_TOOLOW = "等級還不到", LV_FMT = "%d 級", LV_CURRENT = "（目前）", LV_NEXT = "（下一級）",
  YOU_FMT = "你：%s %d 級", BROWSE_FMT = "瀏覽：%s（不判斷學習狀態）",
  NOT_TRAINER = "非訓練師", TRAINER_HINT = "到職業訓練師打開一次視窗，就能顯示學費並校正等級",
  SOURCE_VERIFIED = "已校正（%s，%s）", SOURCE_CLIENT = "客戶端資料（%s beta）", NO_SKILLS = "沒有技能資料",
  CHECK_FMT = "技能物品指南：客戶端回報 %d 個已學配方，其中 %d 個對得上資料",
  SRC_TITLE = "學會方式", SRC_AUTO = "學會專業時自動學會", SRC_TRAINER = "訓練師",
  SRC_TRAINER_COST_FMT = "訓練師，學費 %s", SRC_TRAINER_GUESS = "訓練師（推定）",
  SRC_TRAINER_GUESS_HINT = "到訓練師打開一次即可確認，並顯示學費",
  SRC_TRAINER_GUESS_HINT_FMT = "到%s訓練師打開一次即可確認，並顯示學費",
  TRAINER_NOT_OPENED_FMT = "%s的訓練師還沒打開過，打開一次即可確認配方來源",
  SRC_BOOK_FMT = "配方：%s", SRC_SIDE_A = "[聯盟]", SRC_SIDE_H = "[部落]",
  SRC_QUEST_FMT = "任務獎勵：%s", SRC_QUEST_AREA_FMT = "%s（%s）", SRC_QUEST_AREA_ONLY_FMT = "任務獎勵，地區：%s",
  SRC_MORE_FMT = "另有 %d 個", SRC_REQ_SKILL_FMT = "需要技能 %d", SRC_REQ_LEVEL_FMT = "等級 %d",
  SRC_BIND_1 = "拾取後綁定", SRC_BIND_2 = "裝備後綁定", SRC_REP_FMT = "%s：%s",
  SRC_RANGE_TITLE = "技能點數",
  SRC_TAG_AUTO = "自動學會", SRC_TAG_BOOK = "配方", SRC_TAG_TRAINER = "訓練師",
  REP_RANKS = { "仇恨", "敵對", "冷漠", "中立", "友好", "尊敬", "崇敬", "崇拜" },
}
-- 法文（spec 2026-11-29）：沒有母語者校對，玩家回報後再修。固定寬度的按鈕用短標籤
LOCALES.frFR = {
  ERRORS_TITLE = "SkillsItemsGuide : journal d'erreurs", ERRORS_HINT = "Cliquez sur le texte, appuyez sur Ctrl+A puis Ctrl+C pour copier, et collez-le pour signaler un problème.",
  ERRORS_EMPTY = "Aucune erreur enregistrée.", ERRORS_SELECT_ALL = "Tout sélectionner", ERRORS_CLEAR = "Effacer",
  ERRORS_CLEAR_CONFIRM = "Effacer toutes les erreurs ?\nCette action est irréversible. Copiez le journal avant si un problème doit être signalé.", ERRORS_CLEAR_OK = "Effacer", ERRORS_CANCEL = "Annuler",
  OPEN = " (", CLOSE = ")", SEP = ", ", COLON = " : ",
  WITH_OLD_FMT = "%d, %d anciennes", OLD_ONLY_FMT = "%d anciennes",
  PROBE_TITLE = "Sonde SkillsItemsGuide",
  PROBE_HINT = "Cliquez sur le texte, Ctrl+A puis Ctrl+C pour copier, puis collez-le. Échap pour fermer. Suivez ensuite le test de clic ci-dessous.",
  PROBE_CLICK_STEPS = "Test de clic : prenez une pile d'objets gris. Alt+clic gauche dessus dans votre sac (1) chat fermé, (2) chat ouvert, (3) marchand ouvert. Puis tapez à nouveau /sigprobe.",
  SLASH_TAKEN = "SkillsItemsGuide : %s est utilisé par un autre addon, non enregistré.",
  TIMES = "x", SKILL = "compétence", MATERIALS = "Composants", COOLDOWN = "Recharge",
  COOLDOWN_FMT = "%s %d fois (%s chacune)", MORE = "...%d de plus", ALTERNATIVES = "%d autres façons de le fabriquer",
  ITEM_PLACEHOLDER = "Objet n°%d", RECIPE_PLACEHOLDER = "Recette n°%d",
  SHIFT_EMPTY = "Aucun de vos métiers ne l'utilise", SHIFT_MORE = "...%d de plus",
  OPEN_HINT = "Alt+clic gauche : ouvrir la fenêtre complète",
  COMPARTMENT_HINT = "Cliquez pour ouvrir ou fermer la fenêtre complète. Aussi /sig, ou Alt+clic gauche sur un objet de vos sacs.",
  USED_BY_FMT = "utilisé par %d recettes", ALL_PROFESSIONS = "Tous les métiers", NAMES_LOADING = "Chargement des noms...",
  SEARCH_EMPTY = "Aucun résultat", PROF_EMPTY = "Aucune recette", ADDON_TITLE = "SkillsItemsGuide",
  RECIPE_FMT = "Recette : %s", BACK = "< Retour", DOT = ", ",
  DB_MAT_FMT = "Composant, utilisé dans %d recettes (%s)", DB_PRODUCT_FMT = "Fabricable, %s",
  DB_CLASS_FMT = "Sort de classe, %s niveau %d", DB_COST_FMT = "Coût %s", DB_SUP_FMT = "Remplace %s",
  DB_RECIPE_FMT = "Recette, %s", DB_YIELD_FMT = "Produit %s",
  TAB_ITEM = "Objets", TAB_SPELL = "Sorts", DB_ALL = "Tout", DB_MAT = "Composants", DB_PRODUCT = "Fabricables",
  DB_RECIPE = "Recettes", DB_CLASS = "Sorts de classe", DB_ALL_ITEMS = "Tous les objets", DB_ALL_SPELLS = "Tous les sorts",
  DB_SEARCH_ITEM = "Chercher un objet", DB_SEARCH_SPELL = "Chercher un sort",
  DB_ITEM_HINT = "Survolez une ligne pour l'infobulle du jeu ; cliquez sur un objet lié à une recette pour les détails ; Maj+clic pour le lier ; Ctrl+clic pour l'essayer",
  DB_SPELL_HINT = "Survolez une ligne pour l'infobulle du jeu ; cliquez pour l'afficher dans son onglet",
  DB_BACK_LIST = "< Liste", DB_MADE_BY_FMT = "Fabriqué par ces recettes (%d)", DB_USED_BY_FMT = "Utilisé dans ces recettes (%d)",
  SET_TITLE = "Langue", SET_DESC = "Langue de l'interface et des noms de cet addon. Les infobulles et les liens de discussion du jeu restent dans la langue du jeu.",
  SET_FOLLOW_FMT = "Suivre le jeu (actuellement : %s)",
  TT_ILVL_FMT = "Niveau d'objet %d", RANK_FMT = "Rang %d", DUR_D_FMT = "%d j", DUR_H_FMT = "%d h", DUR_M_FMT = "%d min",
  DB_ILVL_FMT = "niveau d'objet %d", DB_OVERFLOW_FMT = "...%d de plus, utilisez la recherche ou un filtre à gauche", DB_MORE_FMT = "Afficher plus (%d restants)",
  TO_PROF = "Métiers >", TO_SKILL = "Sorts de classe >",
  DB_SOURCE_FMT = "Données : API Blizzard (%s, exportées le %s)",
  DB_SPELL_SOURCE_FMT = "Données : tables du client (%s), API Blizzard (%s)",
  DB_ALL_CLASSES = "Tous les types", DB_ALL_QUALITY = "Toutes les qualités",
  QUALITY_NAMES = { [0] = "Médiocre", [1] = "Classique", [2] = "Inhabituel", [3] = "Rare", [4] = "Épique", [5] = "Légendaire",
    [6] = "Artefact", [7] = "Héritage" },
  TAB_PROF = "Métiers", TAB_SKILL = "Classe", CLEAR = "Effacer", QUANTITY = "Qté",
  LIST_HINT = "Survolez une icône pour le détail, cliquez sur + pour déplier", NOT_OPENED_FMT = "Ouvrez une fois la fenêtre %s pour marquer les recettes apprises",
  DATA_VERSION = "Données %s", FOOTER_FMT = "v%s · %s · %s  |  Données : API Blizzard %s", OVERFLOW_FMT = "...%d de plus, utilisez la recherche ou choisissez un métier",
  CLASS_LABEL = "Classe", SEARCH_SKILL = "Chercher un sort", SHOW_LEARNED = "Appris", SHOW_AVAILABLE = "Disponibles",
  SHOW_TOOLOW = "Niveau trop bas", LV_FMT = "Niveau %d", LV_CURRENT = " (actuel)", LV_NEXT = " (suivant)",
  YOU_FMT = "Vous : %s niveau %d", BROWSE_FMT = "Consultation : %s (sorts appris non vérifiés)",
  NOT_TRAINER = "pas chez un maître", TRAINER_HINT = "Ouvrez une fois la fenêtre de votre maître de classe pour afficher les coûts et vérifier les niveaux",
  SOURCE_VERIFIED = "Vérifié (%s, %s)", SOURCE_CLIENT = "Données du client (bêta %s)", NO_SKILLS = "Aucune donnée de sorts",
  CHECK_FMT = "SkillsItemsGuide : le client indique %d recettes apprises, dont %d correspondent aux données incluses",
  SRC_TITLE = "Comment l'apprendre", SRC_AUTO = "Appris automatiquement avec le métier", SRC_TRAINER = "Maître",
  SRC_TRAINER_COST_FMT = "Maître, coût %s", SRC_TRAINER_GUESS = "Maître (déduit)",
  SRC_TRAINER_GUESS_HINT = "Ouvrez une fois la fenêtre du maître de métier pour confirmer et afficher le coût",
  SRC_TRAINER_GUESS_HINT_FMT = "Ouvrez une fois un maître %s pour confirmer et afficher le coût",
  TRAINER_NOT_OPENED_FMT = "Ouvrez une fois le maître %s pour confirmer la provenance des recettes",
  SRC_BOOK_FMT = "Recette : %s", SRC_SIDE_A = "[Alliance]", SRC_SIDE_H = "[Horde]",
  SRC_QUEST_FMT = "Récompense de quête : %s", SRC_QUEST_AREA_FMT = "%s (%s)", SRC_QUEST_AREA_ONLY_FMT = "Récompense de quête, zone : %s",
  SRC_MORE_FMT = "%d de plus", SRC_REQ_SKILL_FMT = "Compétence %d requise", SRC_REQ_LEVEL_FMT = "Niveau %d",
  SRC_BIND_1 = "Lié quand ramassé", SRC_BIND_2 = "Lié quand équipé", SRC_REP_FMT = "%s : %s",
  SRC_RANGE_TITLE = "Points de compétence",
  SRC_TAG_AUTO = "Auto", SRC_TAG_BOOK = "Recette", SRC_TAG_TRAINER = "Maître",
  REP_RANKS = { "Détesté", "Hostile", "Inamical", "Neutre", "Amical", "Honoré", "Révéré", "Exalté" },
}
-- 職業（ChrClasses id → 名稱、RAID_CLASS_COLORS 的鍵）
local CLASS_TOKEN = { [1] = "WARRIOR", [2] = "PALADIN", [3] = "HUNTER", [4] = "ROGUE", [5] = "PRIEST", [7] = "SHAMAN",
  [8] = "MAGE", [9] = "WARLOCK", [11] = "DRUID" }
local CLASS = {
  enUS = { [1] = "Warrior", [2] = "Paladin", [3] = "Hunter", [4] = "Rogue", [5] = "Priest", [7] = "Shaman", [8] = "Mage",
    [9] = "Warlock", [11] = "Druid" },
  zhTW = { [1] = "戰士", [2] = "聖騎士", [3] = "獵人", [4] = "盜賊", [5] = "牧師", [7] = "薩滿", [8] = "法師",
    [9] = "術士", [11] = "德魯伊" },
  frFR = { [1] = "Guerrier", [2] = "Paladin", [3] = "Chasseur", [4] = "Voleur", [5] = "Prêtre", [7] = "Chaman", [8] = "Mage",
    [9] = "Démoniste", [11] = "Druide" },
}
ns.CLASS_TOKEN = CLASS_TOKEN

-- 專業名稱（12 個固定 skillLine；探測沒有可用的 id→名稱 API）
local PROF = {
  enUS = { [129] = "First Aid", [164] = "Blacksmithing", [165] = "Leatherworking", [171] = "Alchemy", [182] = "Herbalism",
    [185] = "Cooking", [186] = "Mining", [197] = "Tailoring", [202] = "Engineering", [333] = "Enchanting",
    [356] = "Fishing", [393] = "Skinning", [755] = "Jewelcrafting", [773] = "Inscription" },
  zhTW = { [129] = "急救", [164] = "鍛造", [165] = "製皮", [171] = "鍊金術", [182] = "草藥學", [185] = "烹飪",
    [186] = "採礦", [197] = "裁縫", [202] = "工程學", [333] = "附魔", [356] = "釣魚", [393] = "剝皮", [755] = "珠寶設計", [773] = "銘文學" },
  frFR = { [129] = "Secourisme", [164] = "Forge", [165] = "Travail du cuir", [171] = "Alchimie", [182] = "Herboristerie",
    [185] = "Cuisine", [186] = "Minage", [197] = "Couture", [202] = "Ingénierie", [333] = "Enchantement",
    [356] = "Pêche", [393] = "Dépeçage", [755] = "Joaillerie", [773] = "Calligraphie" },
}
ns.CLASS_NAMES, ns.PROF_NAMES = CLASS, PROF -- 測試比對各語言 id 集合用
ns.LOCALES = LOCALES

-- 客戶端語系對應：zhTW → zhTW；enUS／enGB → enUS；frFR → frFR；其他（deDE 等）→ nil
local CLIENT = { zhTW = "zhTW", enUS = "enUS", enGB = "enUS", frFR = "frFR" }
local VALID = { zhTW = true, enUS = true, frFR = true }
function ns.clientLang() return CLIENT[GetLocale and GetLocale() or ""] end

-- 設定值：直接讀全域存檔（ns.db 要到 ADDON_LOADED 才設）；非法值當成跟隨遊戲。正式服沒有設定頁，一律無設定
local function setting()
  local F = ns.Flavor
  if F and F.isRetail and F.isRetail() then return nil end
  local db = SkillsItemsGuideDB
  local v = type(db) == "table" and db.lang or nil
  return VALID[v] and v or nil
end

function ns.lang() return setting() or ns.clientLang() or "enUS" end
function ns.langSetting() return setting() end -- 設定頁勾選用：nil＝跟隨遊戲

-- 名稱要不要改用打包的：只有設定了、而且跟客戶端語言不同時。跟隨遊戲時一律 false（非中英法客戶端行為不變）
function ns.useBundled()
  local v = setting()
  return v ~= nil and v ~= ns.clientLang()
end

-- 名稱用哪種語言的打包資料：顯示語言 ≠ 客戶端時用顯示語言，否則用客戶端語言（非中英法客戶端＝nil，用遊戲名稱）
function ns.nameLang() return ns.useBundled() and ns.lang() or ns.clientLang() end

-- 畫面會不會變：顯示語言或名稱來源任一個變了都算（deDE 跟隨遊戲→English 時 lang 不變，但名稱改用打包的）
local function viewKey() return ns.lang() .. "/" .. tostring(ns.nameLang()) end

ns.onLangChanged = {}
local bound = {} -- { widget, key 或函式 }

local function try(fn, ...)
  local log = ns.ErrorLog
  if log and log.try then return log.try(fn, ...) end
  return pcall(fn, ...)
end

function ns.setLang(v)
  if not VALID[v] then v = nil end
  local before = viewKey()
  if type(SkillsItemsGuideDB) ~= "table" then SkillsItemsGuideDB = {} end
  SkillsItemsGuideDB.lang = v
  if viewKey() == before then return end
  ns.L.rebind()
  for _, fn in ipairs(ns.onLangChanged) do try(fn) end
end

local L = setmetatable({}, { __index = function(_, k)
  local t = LOCALES[ns.lang()] or LOCALES.enUS
  local v = t[k]
  if v == nil then v = LOCALES.enUS[k] end
  return v
end })

function L.paren(name, n) return name .. L.OPEN .. tostring(n) .. L.CLOSE end
-- 正式版計數：「12，舊資料片 40」「舊資料片 40」（括號由 L.paren 加）
function L.withOld(n, old) return string.format(L.WITH_OLD_FMT, n, old) end
function L.oldOnly(old) return string.format(L.OLD_ONLY_FMT, old) end
function L.join(list) return table.concat(list, L.SEP) end
function L.label(a, b) return a .. L.COLON .. b end
function L.class(id)
  local t = CLASS[ns.lang()] or CLASS.enUS
  return t[id] or CLASS.enUS[id] or tostring(id)
end
function L.prof(id)
  local t = PROF[ns.lang()] or PROF.enUS
  return t[id] or PROF.enUS[id] or tostring(id)
end

-- 固定文字：登記後立即設定，語言切換時 L.rebind() 重套（key 字串或回傳字串的函式）
local function apply(w, src)
  local v
  if type(src) == "function" then v = src() else v = L[src] end
  w:SetText(v)
end
function L.bind(w, src)
  bound[#bound + 1] = { w, src }
  try(apply, w, src)
  return w
end
function L.rebind()
  for _, b in ipairs(bound) do try(apply, b[1], b[2]) end
end

ns.L = L
