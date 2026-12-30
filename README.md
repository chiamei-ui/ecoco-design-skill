# ECOCO Design Skill

ecoco 品牌設計系統，專為 AI coding agent 設計。
讓不同開發者在不同系統、不同媒材上，都能對齊 ecoco 品牌規範。

適用媒材：**網站 / Web App / 簡報 / 行銷素材 / Email / 技術文件**

---

## 快速安裝

### 方法 A：複製整個資料夾到專案根目錄（推薦）

```bash
# 下載 ecoco-design 資料夾，放到你的專案裡
your-project/
├── ecoco-design/        ← 放在這裡
│   ├── SKILL.md
│   ├── assets/
│   └── references/
├── src/
└── package.json
```

然後告訴 AI agent：

```
請依照 ecoco-design/SKILL.md 的設計規範建構這個頁面。
```

---

### 方法 B：只放 SKILL.md + 需要的 reference（輕量版）

如果你的專案只需要 web 開發，可以只放：

```
your-project/
├── SKILL.md
├── assets/
│   └── catalog.md
└── references/
    ├── brand-core.md
    ├── components.md
    ├── shared/              ← 品牌無關的共用細節（必帶，其他檔會連過去）
    └── surfaces/web.md
```

---

### 方法 C：在 CLAUDE.md 中全域引用（Claude Code 用戶）

如果你希望所有專案都自動套用 ecoco 設計規範：

在 `~/.claude/CLAUDE.md` 或專案的 `CLAUDE.md` 加上：

```markdown
## 設計規範
所有 UI 開發請依照 ecoco-design/SKILL.md 的設計規範。
路徑：[你存放 ecoco-design 的絕對路徑]/SKILL.md
```

---

## 使用方式

### 基本 Prompt（告訴 AI 你要做什麼）

**建立網頁：**
```
請依照 ecoco-design/SKILL.md 建立一個資源列表頁面。
Surface: Web
System variant: Resource Hub
```

**建立簡報：**
```
請依照 ecoco-design/SKILL.md 建立一份品牌介紹簡報。
Surface: Deck
System variant: Campaign
需要：封面 + 3 張內容頁 + 結尾頁
```

**建立行銷素材：**
```
請依照 ecoco-design/SKILL.md 建立一張 Instagram 方形貼文。
Surface: Marketing
尺寸：1200×1200px
主題：2025 年度活動宣傳
```

**建立 Email：**
```
請依照 ecoco-design/SKILL.md 建立一封歡迎信。
Surface: Email
主 CTA：「開始探索」→ https://ecoco.xyz
```

---

## 檔案結構說明

```
ecoco-design/
├── SKILL.md                     ← 主入口，永遠先載入這個
├── ECOCO_DESIGN.md              ← Web UI 快速參考（v1.0 舊版）
├── assets/
│   ├── catalog.md               ← Logo 版本、輔助圖形、IP 角色選用指南
│   ├── logo/duo/                ← 黑、深灰、深藍底用雙色 logo（橘 eco＋白 co）
│   └── logo/white/              ← 橘底、深色照片、小尺寸用純白 logo
└── references/
    ├── taste.md                 ← 品味規則：色彩面積、導覽寫法、Logo 規則、AI 味清單（必讀）
    ├── brand-core.md            ← 品牌 token（顏色、字型、間距）
    ├── components.md            ← 元件規則（按鈕、卡片、badge 等）
    ├── system-variants.md       ← 不同系統如何差異化視覺識別
    ├── prompting.md             ← AI agent 7 步驟工作流程
    ├── shared/                  ← 品牌無關的共用細節（對比、焦點、游標、減少動態、膠囊留白、Noto 置中與間距、四種寬度、既有專案流程、介面克制與一致性、社群與行銷圖共用做法、出稿共用檢查）
    │                               也被 bianlijia-design（台塑便利家）引用，改一次兩個品牌同時生效；不准放品牌色碼
    └── surfaces/
        ├── web.md               ← 網站 / Web App / 後台
        ├── deck.md              ← 簡報
        ├── marketing.md         ← 行銷素材
        ├── kiosk.md             ← 回收機操作畫面
        ├── platform-sizes.md    ← ECOCO 各平台圖片尺寸（回收機、App、FB、IG、LINE）
        ├── email.md             ← 電子報
        └── document.md         ← 技術文件 / 白皮書
```

**使用邏輯：**
1. 所有工作都從 `SKILL.md` 開始
2. 根據你的媒材，載入對應的 `surfaces/` 檔案
3. 根據你的系統，查看 `system-variants.md` 設定識別色
4. 需要 logo 或 IP 角色時，查閱 `assets/catalog.md`

---

## System Variants 速查

不同 ecoco 系統有不同的視覺識別，但都屬於同一個品牌。
「主色」是點綴重點用的顏色，**不是鋪滿側欄或背景的顏色**（見 `references/taste.md`）：

| 系統 | 主色 | 次色 | 適合場景 |
|---|---|---|---|
| Resource Hub | 橘 #FF5000 | 藍 #060E9F | 資源平台、主網站 |
| Campaign | 橘 #FF5000 | 黃 #FFCE00 | 活動、行銷 |
| Analytics | 藍 #060E9F | 淺藍 #8EB9C9 | 數據、Dashboard |
| Internal Tools | 藍 #060E9F | 米 #FAE0B8 | 後台、工具 |
| Education | 青 #0076A9 | 米 #FAE0B8 | 教育、學習 |
| 消費者 App | 橘 #FF5000 | 黃 #FFCE00 | 消費者手機 App |

---

## 適用的 AI 工具

| 工具 | 使用方式 |
|---|---|
| **Claude Code** | 放到專案目錄，直接在 chat 中引用路徑 |
| **Cursor** | 放到專案目錄，加入 `.cursorrules` 引用 |
| **GitHub Copilot** | 放到專案目錄，在 comment 中引用 |
| **ChatGPT / GPT-4** | 複製 SKILL.md 內容貼到對話中 |
| **Gemini** | 複製 SKILL.md 內容貼到對話中 |
| **Canva AI** | 複製 marketing.md 中的色票和字型設定 |

---

## 版本

目前版本：**v2.3**（2026-12-30 品牌決定：中英數全部用 Noto Sans TC，不用 Inter；新增 Noto 置中與間距、主圖加字整組置中、字組層次）
v2.2：2026-12-23 品牌決定，橘底一律白字，不分字級
v2.1：新增品味規則 taste.md、純白 logo
v2.0：多 surface 架構 + 品牌素材 catalog
前版：ECOCO_DESIGN.md（v1.0，僅 Web UI）

---

*ecoco design skill 由 ecoco 設計團隊維護。*
*聯絡：ecoco 設計團隊*
