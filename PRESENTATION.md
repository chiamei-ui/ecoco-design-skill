# ecoco Design Skill
### 讓 AI agent 對齊品牌的設計系統

---

## 什麼是 ecoco Design Skill？

一套專為 **AI coding agent** 設計的品牌規範包。

不同開發者、不同媒材、不同 AI 工具，都能產出符合 ecoco 品牌的成品。

> 現代環保科技品牌 × 乾淨、大膽、有力量

---

## 適用媒材

| 媒材 | Reference |
|---|---|
| 網站 / Web App / 後台 | `surfaces/web.md` |
| 簡報 / Slide Deck | `surfaces/deck.md` |
| 行銷素材 / Social Post | `surfaces/marketing.md` |
| 回收機操作畫面 | `surfaces/kiosk.md` |
| 回收機螢幕廣告 / App 版位 / FB、IG、LINE 圖尺寸 | `surfaces/platform-sizes.md` |
| 電子報 / Email | `surfaces/email.md` |
| 技術文件 / Report | `surfaces/document.md` |

---

## 5 大核心設計原則

1. **One Orange Rule** — 網頁、後台、App 每個畫面只有一個可點的元素用橘色 `#FF5000`；社群與行銷圖放寬
2. **No Gradient Rule** — 網頁、後台、App 一律純色，禁止漸層；社群與行銷圖只有里程碑、慶祝、活動主視覺、節慶形象圖可用
3. **System Identity Through Accent Pairing** — 不同系統用不同配色組合建立識別
4. **Chinese Typography First** — 英文、數字用 Inter，中文用 Noto Sans TC
5. **Structural Depth, Not Decoration** — 層次感靠陰影與留白，不靠裝飾

---

## 品牌色票（不可更動）

```
#FF5000  Orange    主要 CTA、強調
#060E9F  Blue      次要 CTA、info badge、連結
#FFCE00  Yellow    輔助標記（folder、highlight）
#8EB9C9  Lt.Blue   圖表、說明性區塊
#FAE0B8  Beige     暖色說明區塊背景
#0076A9  Cyan      白 / 淺色背景上的連結
```

---

## 語意色

```
頁面背景   #F7F9FC    永遠不是純白
卡片背景   #F0F3F7
內容面板   #FFFFFF
Hero       #000000    只在 Hero 區塊使用

主要文字   #1A1A1A
說明文字   #4B5563
邊框       #E5E7EB
```

---

## 字型系統

**Font:** `"Inter", "Noto Sans TC", system-ui, sans-serif` — 英文、數字用 Inter，中文用 Noto Sans TC，禁止 Arial / Helvetica

| 用途 | Class |
|---|---|
| 主標題 / Hero / CTA 按鈕 | `font-black` 900 |
| 小標 / 標籤（導覽未選中 500、選中 600） | `font-bold` 700 |
| 內文說明 | `font-medium` 500 |
| 程式碼片段 | `font-mono` |

---

## 系統識別（System Variants）

| 系統 | 主色 | 次色 | 個性 |
|---|---|---|---|
| Resource Hub | 橘 #FF5000 | 藍 #060E9F | 效率、資源豐富 |
| Campaign | 橘 #FF5000 | 黃 #FFCE00 | 活力、號召 |
| Analytics | 藍 #060E9F | 淺藍 #8EB9C9 | 精準、資訊密集 |
| Internal Tools | 藍 #060E9F | 米 #FAE0B8 | 實用、溫暖 |
| Education | 青 #0076A9 | 米 #FAE0B8 | 知識感、循序漸進 |
| 消費者 App | 橘 #FF5000 | 黃 #FFCE00 | 清楚、好按、輕快 |

---

## 元件規則摘要

**按鈕**
- 主要 CTA：`bg-[#FF5000] text-white text-xl rounded-full font-bold`（橘底一律白字，不分字級）
- 次要 CTA：`bg-[#060E9F] rounded-full font-bold`
- Ghost：`text-[#6B7280] hover:text-[#1A1A1A]`

**卡片**
- `bg-white rounded-2xl border border-[#E5E7EB] shadow-sm`
- hover：`shadow-md -translate-y-0.5 transition-all`（不用 scale）

**Badge**
- `bg-[#F0F3F7] text-[#060E9F] rounded-lg text-[10px] font-bold`

---

## 陰影系統

```
卡片（靜態）  shadow-sm
卡片（hover） shadow-md
Panel         shadow-[0_10px_40px_-10px_rgba(0,0,0,0.12)]
搜尋框        無陰影；手機搜尋彈窗 shadow-[0_10px_30px_rgba(0,0,0,0.16)]
按鈕          無陰影（平面）
```

---

## Anti-Patterns（絕對禁止）

> 本節與下面的 Checklist 管網頁、後台、App；社群與行銷圖見 `surfaces/marketing.md`。

| ❌ 禁止 | ✅ 正確做法 |
|---|---|
| `bg-gradient-to-r ...` | 純色背景 |
| `bg-orange-500` | `bg-[#FF5000]` |
| `bg-blue-500` | `bg-[#060E9F]` |
| `rounded-full` 用在矩形容器 | `rounded-xl / rounded-2xl` |
| 多個橘色 CTA 同頁 | 一個橘色，其他用藍色 / ghost |
| Hero 以外的 `bg-black` | 深色圖片 + 35% 遮罩 |
| `font-family: Arial` | `"Inter", "Noto Sans TC", system-ui, sans-serif` |

---

## 出稿前 Checklist

- [ ] 頁面背景是 `#F7F9FC`
- [ ] 主按鈕只有一顆用 `#FF5000`（App 的功能圖示、分頁圖示不計）
- [ ] 沒有任何 `bg-gradient-*`
- [ ] 字型堆疊是 `"Inter", "Noto Sans TC", system-ui, sans-serif`
- [ ] 沒有 Tailwind 預設 `blue-500` 或 `orange-500`
- [ ] Hero 以外沒有全黑背景
- [ ] CTA 按鈕是 `rounded-full`；容器、卡片是 `rounded-xl`
- [ ] Hover 有視覺回饋（color / shadow（按鈕不用） / 上移 2px；列表與卡片不用 scale）
- [ ] 文字對比、鍵盤焦點、四種寬度、游標、減少動態（完整清單見 `SKILL.md`）

---

## 安裝方式

**方法 A：裝成 Claude Code 個人 skill（推薦）**

把 repo 放到 `~/.claude/skills/ecoco-design/`（或從那裡建立連結指向 repo），
所有專案都能用；做 ECOCO 設計相關工作時 Claude 會自動載入。

**方法 B：複製到專案目錄**
```bash
your-project/
├── ecoco-design/     ← 放在這裡
│   ├── SKILL.md
│   ├── assets/
│   └── references/
```

**方法 C：在 CLAUDE.md 引用**
```markdown
所有 UI 開發請依照 ecoco-design/SKILL.md 的設計規範。
```

---

## 使用方式（對 AI 說）

**建立網頁：**
```
請依照 ecoco-design/SKILL.md 建立資源列表頁面。
Surface: Web
System variant: Resource Hub
```

**建立簡報：**
```
請依照 ecoco-design/SKILL.md 建立品牌介紹簡報。
Surface: Deck
System variant: Campaign
```

---

## 支援的 AI 工具

| 工具 | 使用方式 |
|---|---|
| Claude Code | 裝成個人 skill 自動載入，或放到專案目錄後在 chat 中引用路徑 |
| Cursor | 加入 `.cursorrules` 引用 |
| GitHub Copilot | 在 comment 中引用 |
| ChatGPT / Gemini | 複製 SKILL.md 內容貼到對話 |

---

## 檔案架構

```
ecoco-design/
├── SKILL.md                  主入口（永遠先載入）
├── ECOCO_DESIGN.md           Web UI 快速參考（v1.0）
├── assets/
│   └── catalog.md            Logo / 圖形 / IP 角色
└── references/
    ├── brand-core.md         完整 Token 定義
    ├── components.md         元件樣式規則
    ├── system-variants.md    多系統識別差異化
    ├── prompting.md          Agent 7 步驟工作流程
    └── surfaces/             各媒材專屬規則
        └── platform-sizes.md ECOCO 各平台圖片尺寸
```

---

## 版本資訊

- 目前版本：**v2.0** — 多 surface 架構 + 品牌素材 catalog
- 前版：ECOCO_DESIGN.md（v1.0，僅 Web UI）
- 維護：ecoco 設計團隊
