# ECOCO Brand Core — Design Tokens

> 這是品牌的「憲法」。所有 surface 和系統都必須遵守這裡的定義。
> 任何 surface-specific 規則不得覆蓋此檔的 token 定義。

---

## Color Tokens

### Brand Colors（品牌色——不可更動）

```css
--ecoco-orange:     #FF5000   /* 主要 CTA、強調、邊框高亮 */
--ecoco-blue:       #060E9F   /* 次要 CTA、info badge、連結 */
--ecoco-yellow:     #FFCE00   /* 輔助標記（folder icon、highlight） */
--ecoco-light-blue: #8EB9C9   /* 圖表、說明性區塊 */
--ecoco-beige:      #FAE0B8   /* 暖色說明區塊背景 */
--ecoco-cyan:       #0076A9   /* 深色背景上的連結 */
```

### Semantic Tokens（語意色——可被 surface 覆蓋，但不能違反品牌色）

```css
/* Backgrounds */
--bg-page:     #F7F9FC   /* 整頁背景——永遠不是純白 */
--bg-card:     #F0F3F7   /* 卡片、hover 狀態 */
--bg-surface:  #FFFFFF   /* 主要內容面板、modal、sidebar */
--bg-hero:     #000000   /* Hero 區塊——只在 Hero 用 */

/* Text */
--text-primary:     #1A1A1A   /* 主要內文 */
--text-secondary:   #4B5563   /* 說明文字 */
--text-muted:       #6B7280   /* 標籤、次要標題 */
--text-placeholder: #9CA3AF   /* Input placeholder */

/* Borders */
--border-default: #E5E7EB
--border-inner:   #F0F3F7   /* 元件內部分隔線 */

/* Status */
--status-success: #22C55E   /* green-500 */
--status-error:   #DC2626   /* red-600，用於受限資源 */
--status-info:    #060E9F   /* ecoco-blue */
```

---

## Typography

### Font Stack

```css
font-family: "Noto Sans TC", "system-ui", sans-serif;
```

- 繁體中文優先
- 禁止 Arial / Helvetica 作為中文字型
- 等寬字型（程式碼）：`font-mono`（系統預設 mono stack）

### Weight Hierarchy（字重階層）

> 下表適用行銷頁、Hero、簡報。後台 / 工具畫面改用 `taste.md` 第 4 節（600 為主、900 一頁最多一兩處）。

| 用途 | Class | Weight |
|---|---|---|
| 主標題、Hero、按鈕 CTA、卡片標題 | `font-black` | 900 |
| 小標、標籤、導覽項目、說明標題 | `font-bold` | 700 |
| 內文說明 | `font-medium` | 500 |
| AI prompt / 程式碼片段 | `font-mono` | — |

### Size Scale

```
Hero h1:       text-5xl md:text-6xl + font-black + tracking-tight
Section h2:    text-xl + font-black + tracking-tight
Panel title:   text-lg + font-black + tracking-tight
Label (micro): text-[10px] + font-bold + tracking-widest + uppercase
Body text:     text-sm + font-medium + leading-relaxed
Search input:  text-lg + font-bold
Button CTA:    text-[15px] + font-bold
Badge text:    text-[10px] / text-[13px] + font-bold + uppercase
```

### Chinese Typography Rules

- 標題不加標點符號結尾
- 英文/數字混排：英文用 `uppercase + tracking-wide` 增強辨識
- 中英混排標題：中文在前，英文縮寫用括號 `(ALL)` 標注
- 英文微標籤（10px）加 `uppercase + tracking-widest`；中文標籤不加（見 `taste.md` 第 4 節）

---

## Spacing System

**基準單位：Tailwind 預設（4px = 1 unit）**

```
Hero:          pt-20 pb-28
Section:       py-10 md:py-16
Card padding:  p-5 或 p-6
Panel rows:    space-y-5
Container:     max-w-7xl mx-auto px-4 sm:px-6 lg:px-8
```

---

## Shadow System

```
微陰影（卡片）:    shadow-sm
中陰影（hover）:   shadow-md
Panel:            shadow-[0_10px_40px_-10px_rgba(0,0,0,0.12)]
搜尋框:           shadow-[0_20px_60px_-15px_rgba(0,0,0,0.15)]
橘色發光（CTA）:   shadow-[0_4px_16px_rgba(255,80,0,0.3)]
Bottom bar:       shadow-[0_-4px_16px_rgba(0,0,0,0.04)]
```

---

## Grid System

```
Responsive grid: grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4
Gap:             gap-4 或 gap-6
```

---

## Z-Index Layers

```
Sticky header:   z-50
Search dropdown: z-40
Overlay mask:    z-40
Sidebar panel:   z-50
Floating button: z-30
```

---

## Color Usage Rules

- `#FF5000` **只用於**：主要 CTA 按鈕、search bar 邊框、hover 高亮。每頁只出現一次主要強調。
- `#060E9F` **只用於**：次要行動按鈕、category badge 文字、資訊圖示
- **禁止讓橘色與藍色在同一個元件上競爭注意力**
- 頁面背景永遠是 `#F7F9FC`，不是純白
- 全黑背景 `#000000` 只用於 Hero 區塊
- **面積預算**：後台 / 工具畫面中性色 ≥ 90%，品牌深色（藍、青）≤ 5%，橘 ≤ 3%。
  `#060E9F` 不可作為側欄、header、頁面背景、實心 active 大色塊。
  介面需要深色區塊時用中性深色 `#1A1A1A` / `#14161F`。詳見 `taste.md`
- 深色或彩色底上的 logo 一律用 `assets/logo/white/` 純白版

---

## Icon System

- 使用 **Lucide React**
- 標準尺寸：`w-4 h-4` 到 `w-5 h-5`
- 顏色跟隨父元素文字色，不單獨設定品牌色除非有強調需求
