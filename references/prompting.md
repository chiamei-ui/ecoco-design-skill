# ECOCO Agent Prompting Guide — AI Agent 操作指南

> 給 AI agent 的完整工作流程。建立任何 ecoco 設計物件時，按照這個流程操作。

---

## 快速啟動 Prompt

```
請依照 ECOCO Design Skill 建構 [你的描述]。
載入：SKILL.md → references/brand-core.md → references/[surface].md
系統 variant：[Resource Hub / Campaign / Analytics / Internal Tools / Education / 新系統名稱]
```

---

## 7 步驟建構流程

### Step 1：確認 Surface Type
選擇你要建立的媒材類型：

| Surface | Reference 檔案 |
|---|---|
| 網站 / Web App / 後台 | `references/surfaces/web.md` |
| 簡報 | `references/surfaces/deck.md` |
| 行銷素材 | `references/surfaces/marketing.md` |
| 回收機螢幕 / App 版位 / FB 活動圖的尺寸 | `references/surfaces/platform-sizes.md` |
| 電子報 / Email | `references/surfaces/email.md` |
| 文件 / 規格書 | `references/surfaces/document.md` |

→ 載入對應 reference 檔案

---

### Step 2：確認 System Variant
選擇或定義這個系統的識別：

| 系統 | 主強調色 | 次強調色 |
|---|---|---|
| Resource Hub | #FF5000 | #060E9F |
| Campaign | #FF5000 | #FFCE00 |
| Analytics | #060E9F | #8EB9C9 |
| Internal Tools | #060E9F | #FAE0B8 |
| Education | #0076A9 | #FAE0B8 |
| 新系統 | 從 brand-core.md 色票中選擇 | — |

→ 確定後，該系統的主強調色就是這個 surface 的主 CTA 色

---

### Step 3：套用 Brand Tokens
確認以下 token 已正確套用：

```
✓ 頁面背景: #F7F9FC（web）或 #FFFFFF（document）
✓ 字型: "Inter", "Noto Sans TC", system-ui, sans-serif（email 用 PingFang TC fallback）
✓ 主強調色: 依 system variant
✓ 邊框: #E5E7EB
✓ 主文字: #1A1A1A
```

---

### Step 4：建立版面骨架
依 surface 規則建立基本版面架構：

**Web：**
```
Header（sticky h-16）→ [Hero?] → Main Content → Footer
```

**Deck：**
```
封面（Type A）→ 目錄（可選）→ 章節頁（Type B）→ 內容頁（Type C/D/E）→ 結尾（Type F）
```

**Marketing：**
```
確認尺寸規格 → 主視覺 → 文字層 → CTA 區塊 → Logo
```

---

### Step 5：套用元件樣式
按照 `references/components.md` 套用各元件規則：

- 按鈕：依主強調色選擇 Primary / Secondary / Ghost
- 卡片：`rounded-2xl bg-white border border-[#E5E7EB] shadow-sm`
- Badge：依內容類型選擇對應 badge 樣式
- 字型：標題 `font-black`，正文 `font-medium`

---

### Step 6：檢查視覺一致性

**自我審查問題：**
1. 這個 surface 看起來像 ecoco 嗎？（品牌識別確認）
2. 這個 surface 和其他 ecoco 系統看起來不同嗎？（系統識別確認）
3. 主強調色是否只出現在一個主要行動上？
4. 有沒有任何漸層色？
5. 字型堆疊是不是 Inter → Noto Sans TC？

---

### Step 7：Pre-Ship Checklist

逐項勾 **`SKILL.md` 的「Pre-Ship Checklist（出稿前確認）」**（含對比、鍵盤焦點、四種寬度、游標、減少動態）。
出稿清單只維護 SKILL.md 那一份，本檔不另列，避免兩份規則走樣。

---

## 套用到既有專案（改版，不是從零做）

既有系統（例如已上線的後台）要套 ECOCO 規範時，**不要整頁重寫**，照下面做：

1. **先盤點，不動手**：讀 `package.json` 確認框架與版本（React / Vue、Tailwind v3 或 v4、元件庫），找出現有的主題變數（CSS 變數、`tailwind.config`、theme 檔）與共用元件（Button、Card、Nav）。把盤點結果列給使用者看。
2. **只換 token**：把品牌色、字型堆疊、圓角、陰影對到 `references/brand-core.md`，改在原本的主題變數或設定檔裡。**保留**原本的元件結構、檔案位置、props 與商業邏輯；不要換框架、不要換元件庫。
3. **分批改**：一次只改一批元件（例如先按鈕、再導覽、再列表），每批改完做三項檢查：
   - 對比（`references/brand-core.md`「Contrast」）
   - 鍵盤焦點（Tab 走一遍）
   - 響應式（375 / 768 / 1024 / 1440px 截圖）
4. **衝突時**：既有元件的寫法和本 skill 衝突（例如原本 hover 用 scale），以本 skill 為準改掉，並在回報裡列出改了哪些既有行為。
5. 全部改完，照 `SKILL.md` Pre-Ship Checklist 做最後檢查。

---

## Surface 快速 Prompt 模板

### 建立 Web 頁面
```
請依照 ECOCO Design Skill 建立 [頁面名稱]。
- Surface: Web（載入 references/surfaces/web.md）
- System variant: [選擇系統]
- 頁面背景: #F7F9FC
- Header: sticky bg-white border-b border-[#E5E7EB] h-16
- 主 CTA: bg-[#FF5000]（或依 variant）text-white text-xl rounded-full font-bold（橘底白字只限 20px 以上粗體）
- 字型: "Inter", "Noto Sans TC", system-ui, sans-serif
- 禁止漸層色
- 卡片: rounded-2xl bg-white border border-[#E5E7EB] shadow-sm
```

### 建立簡報投影片
```
請依照 ECOCO Design Skill 建立 [簡報主題] 的投影片。
- Surface: Deck（載入 references/surfaces/deck.md）
- System variant: [選擇系統]
- 需要的投影片類型: [Cover / Section / Content / Data / Quote / Closing]
- 投影片數量: [N 張]
- 字型: Inter + Noto Sans TC 900/700/500
- 禁止漸層、繁複動畫
```

### 建立行銷素材
```
請依照 ECOCO Design Skill 建立 [素材名稱]。
- Surface: Marketing（載入 references/surfaces/marketing.md）
- System variant: [選擇系統]
- 尺寸: [1080×1080px / 1080×1920px / 其他]
- 訊息: [主標 / 副標 / CTA 文字]
- 禁止超過 3 種品牌色 / 禁止漸層
```

### 建立 Email
```
請依照 ECOCO Design Skill 建立 [Email 類型] 的電子郵件。
- Surface: Email（載入 references/surfaces/email.md）
- 主題: [信件主旨]
- 主 CTA: [按鈕文字 + 連結]
- 使用 <table> 版面（不用 CSS Grid）
- 字型: PingFang TC fallback（不用 Noto Sans TC）
- 最大寬度: 600px
```

---

## 常見錯誤快速修正

| 問題 | 修正方式 |
|---|---|
| 用了 `bg-orange-500` | 換成 `bg-[#FF5000]` |
| 用了 `text-blue-600` | 換成 `text-[#060E9F]` |
| 用了漸層背景 | 換成純色 |
| 多個橘色 CTA | 其他按鈕改 Secondary（藍色）或 Ghost |
| Hero 外的黑色背景 | 改用深色圖片 + 遮罩，或改用 `#1A1A1A` 深灰 |
| 忘記 Inter / Noto Sans TC | 照 `references/brand-core.md`「載入方式」補 `<link>` 與 `font-family` |
| 小按鈕橘底白字 | 改藍色 Secondary，或橘底 + `text-[#1A1A1A]` |
| 文字用 `#9CA3AF` | 改 `#6B7280` |
| 按鈕沒有焦點樣式 | 加 `focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2` |
| `rounded-full` 用在大容器 | 換成 `rounded-xl` / `rounded-2xl` |
