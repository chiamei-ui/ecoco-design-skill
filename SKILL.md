---
name: ecoco-design
description: ECOCO 品牌設計規範（品牌色、字型、元件、Logo 與 IP 角色素材、各平台圖片尺寸）。製作 ECOCO 品牌的網頁、簡報、行銷圖卡、社群貼文、回收機螢幕廣告、App 彈窗／輪播／浮球、電子報或文件時使用；查詢 ECOCO 各平台圖片尺寸時也使用。觸發詞：ECOCO 設計、品牌規範、品牌色、圖卡、Banner、活動圖、回收機廣告、App 彈窗、尺寸規格。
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

### 1. One Orange Rule
每個畫面只能有**一個最重要的行動**使用橘色 `#FF5000`。
橘色是視覺錨點，不是裝飾色。其他 CTA 用藍色或 ghost。

### 2. No Gradient Rule
背景、按鈕、卡片一律純色。禁止 `bg-gradient-*` 任何用法。

### 3. System Identity Through Accent Pairing
ecoco 的核心色票不變，但不同系統用**不同的主視覺配色組合**創造系統識別。
→ 詳見 `references/system-variants.md`

### 4. Chinese Typography First
所有介面文字使用 **Noto Sans TC**。標題 `font-black`，正文 `font-medium`。
禁止 Arial / Helvetica 作為中文字型。

### 5. Structural Depth, Not Decoration
層次感用陰影、留白、色塊分隔建立，不用裝飾線條或多餘圖形。

---

## Brand Color Constants（品牌色——不可更動）

```
Orange:     #FF5000   → 主要 CTA（每頁僅一個）
Blue:       #060E9F   → 次要 CTA、info badge
Yellow:     #FFCE00   → 輔助標記（folder、highlight）
Light Blue: #8EB9C9   → 圖表、說明性區塊
Beige:      #FAE0B8   → 暖色說明區塊背景
Cyan:       #0076A9   → 深色背景上的連結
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
| 回收機螢幕 / App 版位 / FB 活動圖的尺寸 | `references/surfaces/platform-sizes.md` |
| 電子報 / Email | `references/surfaces/email.md` |
| 文件 / 技術規格 / Report | `references/surfaces/document.md` |

**Always load after this file:**
- `references/brand-core.md` → 完整 token 定義
- `references/components.md` → 元件樣式規則
- `references/system-variants.md` → 如何讓不同系統有各自識別
- `assets/catalog.md` → 需要使用 logo、圖形素材或 IP 角色時

---

## Agent Workflow（AI agent 操作步驟）

詳細 7 步驟流程見 `references/prompting.md`。

**快速版：**
1. 確認 surface type → 載入對應 surface reference
2. 確認 system variant → 設定該系統的 accent pairing
3. 套用 brand tokens（colors、type、spacing）
4. 建構元件，依 `references/components.md` 規則
5. 驗證 Anti-Pattern Checklist（見下方）

---

## Pre-Ship Checklist（出稿前確認）

- [ ] 頁面背景是 `#F7F9FC`（不是純白）
- [ ] 只有一個元素使用 `#FF5000` 橘色
- [ ] 沒有任何 `bg-gradient-*`
- [ ] 字型包含 `"Noto Sans TC"`
- [ ] 沒有使用 Tailwind 預設 `blue-500/600` 或 `orange-500`
- [ ] Hero 以外沒有全黑背景
- [ ] 所有按鈕 CTA 是 `rounded-full`；容器、卡片是 `rounded-xl / rounded-2xl`
- [ ] Hover 有視覺回饋（scale / color / shadow，至少一種）

---

## Anti-Patterns（絕對禁止）

| ❌ 禁止 | ✅ 正確做法 |
|---|---|
| `bg-gradient-to-r ...` | 純色背景 |
| `bg-orange-500` | `bg-[#FF5000]` |
| `bg-blue-500` / `text-blue-600` | `bg-[#060E9F]` |
| `rounded-full` 用在矩形容器 | `rounded-xl` / `rounded-2xl` |
| 多個橘色 CTA 同頁 | 一個橘色，其他用藍色 / ghost |
| Hero 以外的 `bg-black` | 用深色圖片 + 遮罩 |
| `font-family: Arial` | `"Noto Sans TC"` |
| 兩種品牌色在同一元件競爭 | 每個元件只用一種主色 |
