---
name: ecoco-design
description: ECOCO 品牌設計規範（品牌色、字型、元件、Logo 與 IP 角色素材、各平台圖片尺寸）。製作 ECOCO 品牌的網頁、簡報、行銷圖卡、社群貼文、回收機螢幕廣告與操作畫面、App 介面、App 彈窗／輪播／浮球、電子報或文件時使用；查詢 ECOCO 各平台圖片尺寸時也使用。只限 ECOCO 品牌；台塑便利家／智慧補充站／水精靈的設計改用 bianlijia-design。觸發詞：ECOCO 設計、ECOCO 品牌規範、ECOCO 品牌色、ECOCO 圖卡、Banner、活動圖、回收機廣告、App 彈窗、尺寸規格。
---

# ECOCO Design Skill

> This file is the **single entry point** for AI agents building any ecoco-branded surface.
> Load this file first, then load the relevant `references/` file for your target surface.
>
> **All ecoco UI work MUST follow these rules.** No other design system (Notion, Linear, Apple HIG, etc.) may override them.

---

## What is ecoco?

ecoco 是一個現代環保科技品牌。視覺語言：**乾淨、大膽、有力量**，帶工業 / editorial 質感。
品牌給人的感受是「專業可信任的內部工具感，但不冷漠」。中文排版優先。

---

## Core Design Principles（核心設計原則）

**先看你在做哪一類**，原則 1、2、6 的用色限制範圍不同：

| 類別 | 橘、漸層、大面積藍與黃 |
|---|---|
| 網頁、後台 | 照原則 1、2、6 全部限制 |
| App 介面 | 照原則 1、2、6；頂欄、圖示與卡片標題列照 `references/system-variants.md`「消費者 App」 |
| 社群圖、行銷圖、LINE 選單、活動主視覺 | 放寬，照 `references/surfaces/marketing.md` |
| 回收機操作畫面 | 照 `references/surfaces/kiosk.md` |
| 簡報、文件、電子報 | 照各自的 surface 檔 |

### 1. One Orange Rule
每個畫面只能有**一個最重要的行動**使用橘色 `#FF5000`。
橘色是視覺錨點，不是裝飾色。其他 CTA 用藍色或 ghost。
這條管的是網頁、後台、App 裡**可以點的元素**；App 的功能圖示與目前分頁圖示可用橘色。社群與行銷圖的橘可以同時當標題、標籤與按鈕色。

### 2. No Gradient Rule
網頁、後台、App 的背景、按鈕、卡片一律純色，禁止 `bg-gradient-*` 任何用法。
社群與行銷圖：一般圖卡純色；里程碑、慶祝、活動主視覺、節慶形象圖可以用品牌色漸層與光暈（`references/surfaces/marketing.md`）。

### 3. System Identity Through Accent Pairing
ecoco 的核心色票不變，但不同系統用**不同的主視覺配色組合**創造系統識別。
→ 詳見 `references/system-variants.md`

### 4. Chinese Typography First
字型堆疊一律 `"Noto Sans TC", "Noto Sans CJK TC", sans-serif`：中文、英文、數字都用 **Noto Sans TC**（桌面與印刷的安裝版叫 **Noto Sans CJK TC**），不用 Inter 或其他英文字型。標題 `font-black`，正文 `font-medium`。
禁止 Arial / Helvetica。載入方式見 `references/brand-core.md` 的 Font Stack。
Noto 上方留白比下方大：矩形內置中、多行與圖文間距都照 `references/shared/noto-glyph-spacing.md` 處理。

### 5. Structural Depth, Not Decoration
層次感用陰影、留白、色塊分隔建立，不用裝飾線條或多餘圖形（品牌橫線除外，見 `references/taste.md` 第 7 節）。

### 6. Neutral First（中性色撐場面，品牌色當重點）
後台 / 工具畫面 **≥ 90% 面積是中性色**（白、`#F7F9FC`、灰階），品牌色只點在重點上。
品牌藍 `#060E9F` 在網頁、後台、App **禁止大面積**：不可用於整條側欄、header、頁面背景、實心 active 大色塊、整片藍色列表標題。
→ 面積預算、導覽寫法、AI 味清單詳見 `references/taste.md`（**所有 UI 工作必讀**）

### 7. White Logo on Dark
黑、深灰、深藍素色底用 **「橘 eco＋白 co」雙色版**（`assets/logo/duo/`，2026 起以名片做法為準）；橘底、深色照片用 **純白版**（`assets/logo/white/`）。白、淺灰、米色、**黃底用彩色原版**。
雙色版只有含中文的一款；需要無中文、圖示款或尺寸太小時用純白版，見 `references/taste.md` 第 6 節。
禁止「深色底 + 白色方塊底板 + 彩色 logo」，也禁止用 CSS filter 把 logo 轉白。

---

## Brand Color Constants（品牌色——不可更動）

```
Orange:     #FF5000   → 主要 CTA（網頁、後台、App 每頁僅一個）
Blue:       #060E9F   → 次要 CTA、info badge、小圖示（網頁、後台、App 禁止大面積；社群圖可滿版）
Yellow:     #FFCE00   → 輔助標記；社群圖主底色、App 頂欄（不當按鈕色）
Light Blue: #8EB9C9   → 圖表、說明性區塊
Beige:      #FAE0B8   → 暖色說明區塊背景
Cyan:       #0076A9   → 白 / 淺色背景上的連結（深色背景上不可當文字，對比不足）
```

---

## Assets（品牌素材）

所有 logo、輔助圖形、IP 角色的視覺描述與使用規則，載入：
- `assets/catalog.md` → logo 版本選擇、graphics 說明、IP 角色介紹與選用指南

---

## Surface Quick-Start（依你要建立的 surface 選擇對應 reference）

| 你要建立的東西 | 載入的 Reference |
|---|---|
| 網站 / Web App / 後台系統 | `references/surfaces/web.md` |
| 簡報 / Slide Deck | `references/surfaces/deck.md` |
| 行銷素材 / Social Post / Banner | `references/surfaces/marketing.md` |
| 回收機**操作畫面**（登入、投遞、完成、待機首頁） | `references/surfaces/kiosk.md` |
| 消費者 App 介面 | `references/surfaces/web.md` ＋ `references/system-variants.md`「消費者 App」 |
| 回收機螢幕廣告 / App 版位 / FB、IG、LINE 圖的尺寸 | `references/surfaces/platform-sizes.md` |
| 電子報 / Email | `references/surfaces/email.md` |
| 文件 / 技術規格 / Report | `references/surfaces/document.md` |

**Always load after this file:**
- `references/taste.md` → 品味規則：色彩面積、導覽寫法、Logo 深色底規則（與其他檔衝突時以此為準）
- `references/brand-core.md` → 完整 token 定義
- `references/components.md` → 元件樣式規則
- `references/system-variants.md` → 如何讓不同系統有各自識別
- `assets/catalog.md` → 需要使用 logo、圖形素材或 IP 角色時
- `references/shared/attention-hierarchy.md` → **所有設計必讀**：每個畫面重點最多 3 個、資訊分三層、照使用者工作流排版（品牌無關，兩個品牌共用）
- `references/shared/ui-restraint.md` → **所有設計必讀**：少框少粗字、裝飾克制、圖示素材來源、引導提示與遮罩排版、一致性、有草稿就照草稿、避免 AI 味（品牌無關，兩個品牌共用）
- `references/shared/noto-glyph-spacing.md` → **所有設計必讀**：Noto 上下留白不對稱，矩形內置中、多行與圖文間距怎麼量（品牌無關，兩個品牌共用）
- `references/shared/social-design.md` → **做社群圖、行銷圖、LINE 選單、印刷物必讀**：節慶姊妹版、教學圖、輪播、角色位置、照片不壓字、功能型入口選簡約版、主圖加字整組置中、字組層次（品牌無關，兩個品牌共用）
- `references/shared/` → 品牌無關的共用細節（注意力與資訊分層、介面克制與一致性、對比門檻、鍵盤焦點、游標、減少動態、膠囊按鈕留白、Noto 置中與間距、四種寬度、既有專案流程、出稿共用檢查）。這個資料夾也被 `bianlijia-design`（台塑便利家）引用，**改它兩個品牌同時生效**，規則見 `references/shared/README.md`

---

## Agent Workflow（AI agent 操作步驟）

詳細 7 步驟流程見 `references/prompting.md`。
**改既有專案**（不是從零做）時，改走 `references/shared/existing-project.md` 的流程（ECOCO 對應檔案見 `references/prompting.md`「套用到既有專案」）：先盤點框架、元件與主題變數，只換 token，分批改、每批檢查。

**快速版：**
0. 使用者有給草稿 → 照草稿做成可編輯版，不重新設計（`references/shared/ui-restraint.md` 第 7 節）
1. 確認 surface type → 載入對應 surface reference；先寫下這個畫面的主要任務、步驟順序與最多 3 個重點（`references/shared/attention-hierarchy.md`）
2. 確認 system variant → 設定該系統的 accent pairing
3. 套用 brand tokens（colors、type、spacing）
4. 建構元件，依 `references/components.md` 規則
5. 驗證 Anti-Pattern Checklist（見下方）
6. 做 `references/taste.md` 第 8 節的出稿自檢（瞇眼測試、面積、Logo），再勾 `references/shared/pre-ship-checklist.md`；能截圖就截圖自己看一次

---

## Pre-Ship Checklist（出稿前確認）

> 標「網頁類」的只檢查網頁、後台、App；社群與行銷圖改勾 `references/surfaces/marketing.md` 最後的檢查。

- [ ] 網頁類：頁面背景是 `#F7F9FC`（不是純白）
- [ ] 網頁類：主按鈕只有一顆用 `#FF5000` 橘色（App 的功能圖示、分頁圖示不計）
- [ ] 網頁類：沒有任何 `bg-gradient-*`
- [ ] 字型堆疊是 `"Noto Sans TC", "Noto Sans CJK TC", sans-serif`，網頁有載入 Noto Sans TC，沒有 Inter
- [ ] 沒有使用 Tailwind 預設 `blue-500/600` 或 `orange-500`
- [ ] 網頁類：Hero 以外沒有全黑背景
- [ ] 按鈕是平面，沒有陰影
- [ ] 所有按鈕 CTA 是 `rounded-full`；容器、卡片是 `rounded-xl / rounded-2xl`
- [ ] 網頁類：品牌藍沒有大面積使用（側欄、header、背景、實心 active 色塊、整片藍色標題）；消費者 App 卡片頂端的細標題列不計
- [ ] 瞇眼看截圖，第一眼落在最重要的一個元素；網頁類的畫面主體是中性色
- [ ] 黑、深灰、深藍底上的 logo 是 `assets/logo/duo/` 雙色版（無中文款或小尺寸用純白版）；橘底、深色照片是 `assets/logo/white/` 純白版；黃、米色底是彩色原版；沒有白色底板
- [ ] **文字對比（ECOCO 色）**：橘底 `#FF5000` **一律白字，不分字級**（品牌決定，優先於共用檢查的對比門檻；白字 3.28:1 不因此擋下）；其他常用組合的實算值見 `references/brand-core.md`「Contrast」
- [ ] **焦點色**：焦點框用 `#060E9F`（`focus-visible:ring-[#060E9F]`）；深色 / 藍 / 橘底上改白色 ring
- [ ] **共用項目**：逐項勾 `references/shared/pre-ship-checklist.md`（對比門檻、鍵盤焦點、四種寬度 375 / 768 / 1024 / 1440、游標、減少動態、Hover 回饋、膠囊按鈕留白、Noto 置中與間距、瞇眼與灰階測試、注意力與工作流、克制與一致性）

---

## Anti-Patterns（絕對禁止）

> 漸層、多個橘色、黑底、大面積藍這幾列管網頁、後台、App；社群與行銷圖見 `references/surfaces/marketing.md`，回收機見 `references/surfaces/kiosk.md`。

| ❌ 禁止 | ✅ 正確做法 |
|---|---|
| `bg-gradient-to-r ...` | 純色背景 |
| `bg-orange-500` | `bg-[#FF5000]` |
| `bg-blue-500` / `text-blue-600` | `bg-[#060E9F]` |
| `rounded-full` 用在矩形容器 | `rounded-xl` / `rounded-2xl` |
| 多個橘色 CTA 同頁 | 一個橘色，其他用藍色 / ghost |
| Hero 以外的 `bg-black` | 用深色圖片 + 遮罩 |
| `font-family: Arial` | `"Noto Sans TC", "Noto Sans CJK TC", sans-serif` |
| 兩種品牌色在同一元件競爭 | 每個元件只用一種主色 |
| 整條 `bg-[#060E9F]` 側欄 / header | 白或 `#F7F9FC` 底 + 細邊框；要深色用 `#1A1A1A` |
| 導覽 active 用實心藍色大色塊 | 淺灰實心底 + 深色加粗字 + 圖示變色，不加側邊色條 |
| 列表標題全部藍色 | `#1A1A1A` semibold，hover 才變化 |
| 深色底 + 白色方塊 + 彩色 logo | 直接放雙色版或純白版 logo（見 `references/taste.md` 第 6 節） |
| `filter: invert(1)` 把 logo 轉白 | 用 `assets/logo/duo/` 或 `assets/logo/white/` 的檔案 |
| 橘底配深色字（`bg-[#FF5000] text-[#1A1A1A]`） | 橘底一律 `text-white`，不分字級 |
| 深色底上用 `#0076A9` 青藍當連結文字 | `text-white underline` |
| 文字用 `#9CA3AF`（2.54:1） | 輔助文字最淺用 `#6B7280` |
| `outline-none` 卻沒有焦點樣式 | 加 `focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2` |
