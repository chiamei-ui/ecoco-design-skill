# ECOCO Agent Prompting Guide — AI Agent 操作指南

> 給 AI agent 的完整工作流程。建立任何 ecoco 設計物件時，按照這個流程操作。

---

## 快速啟動 Prompt

```
請依照 ECOCO Design Skill 建構 [你的描述]。
載入：SKILL.md → references/brand-core.md → references/shared/ui-restraint.md → references/surfaces/[surface].md
有草稿時：照草稿做成可編輯版，不重新設計
系統 variant：[Resource Hub / Campaign / Analytics / Internal Tools / Education / 消費者 App / 新系統名稱]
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
| 回收機操作畫面 | `references/surfaces/kiosk.md` |
| 消費者 App | `references/surfaces/web.md` ＋ `references/system-variants.md`「消費者 App」 |
| 回收機螢幕廣告 / App 版位 / FB、IG、LINE 圖的尺寸 | `references/surfaces/platform-sizes.md` |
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
| 消費者 App | #FF5000 | #FFCE00 |
| 新系統 | 從 brand-core.md 色票中選擇 | — |

→ 確定後，該系統的主強調色就是這個 surface 的主 CTA 色

---

### Step 3：套用 Brand Tokens
確認以下 token 已正確套用：

```
✓ 頁面背景: #F7F9FC（web）或 #FFFFFF（document）
✓ 字型: "Noto Sans TC", "Noto Sans CJK TC", sans-serif（email 用 PingFang TC fallback）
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
3. 網頁、後台、App：主強調色是否只出現在一個主要行動上？
4. 網頁、後台、App：有沒有任何漸層色？社群與行銷圖：漸層是否只用在里程碑、慶祝、活動主視覺、節慶形象圖？
5. 中文、英文、數字是不是都用 Noto Sans TC？

---

### Step 7：Pre-Ship Checklist

逐項勾 **`SKILL.md` 的「Pre-Ship Checklist（出稿前確認）」**（含對比、鍵盤焦點、四種寬度、游標、減少動態）。
出稿清單只維護 SKILL.md 那一份，本檔不另列，避免兩份規則走樣。

---

## 套用到既有專案（改版，不是從零做）

既有系統要套 ECOCO 規範時，**不要整頁重寫**，照 `references/shared/existing-project.md` 的 5 步驟做（先盤點、只換 token、分批改並檢查、衝突以本 skill 為準、最後出稿檢查）。ECOCO 對應的檔案：
- 品牌 token 檔：`references/brand-core.md`（品牌色、字型堆疊、圓角、陰影）
- 品牌對比表：`references/brand-core.md`「Contrast」
- 出稿檢查：`SKILL.md` 的 Pre-Ship Checklist

---

## Surface 快速 Prompt 模板

### 建立 Web 頁面
```
請依照 ECOCO Design Skill 建立 [頁面名稱]。
- Surface: Web（載入 references/surfaces/web.md）
- System variant: [選擇系統]
- 頁面背景: #F7F9FC
- Header: sticky bg-white border-b border-[#E5E7EB] h-16
- 主 CTA: bg-[#FF5000]（或依 variant）text-white text-xl rounded-full font-bold（橘底一律白字，不分字級）
- 字型: "Noto Sans TC", "Noto Sans CJK TC", sans-serif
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
- 字型: Noto Sans CJK TC 900/700/500（中英數同一套）
- 禁止漸層、繁複動畫
```

### 建立行銷素材
```
請依照 ECOCO Design Skill 建立 [素材名稱]。
- Surface: Marketing（載入 references/surfaces/marketing.md、references/shared/social-design.md）
- System variant: [選擇系統]
- 尺寸: [1200×1200px / 1080×1350px / 其他，見 references/surfaces/platform-sizes.md]
- 訊息: [主標 / 副標 / CTA 文字]
- 禁止超過 3 種品牌色 / 一般圖卡不用漸層（里程碑、慶祝、活動主視覺、節慶形象圖可用品牌色漸層）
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
| 網頁、後台、App 用了漸層背景 | 換成純色 |
| 多個橘色 CTA | 其他按鈕改 Secondary（藍色）或 Ghost |
| Hero 外的黑色背景 | 改用深色圖片 + 遮罩，或改用 `#1A1A1A` 深灰 |
| 忘記載入 Noto Sans TC，或還在用 Inter | 照 `references/brand-core.md`「載入方式」補 `<link>` 與 `font-family` |
| 橘底配深色字 | 橘底一律 `text-white`，不分字級 |
| 文字用 `#9CA3AF` | 改 `#6B7280` |
| 按鈕沒有焦點樣式 | 加 `focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2` |
| `rounded-full` 用在大容器 | 換成 `rounded-xl` / `rounded-2xl` |
