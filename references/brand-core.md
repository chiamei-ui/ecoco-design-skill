# ECOCO Brand Core — Design Tokens

> 這是品牌的「憲法」。所有 surface 和系統都必須遵守這裡的定義。
> 任何 surface-specific 規則不得覆蓋此檔的 token 定義。

---

## Color Tokens

### Brand Colors（品牌色——不可更動）

```css
--ecoco-orange:     #FF5000   /* 主要 CTA、強調 */
--ecoco-blue:       #060E9F   /* 次要 CTA、info badge、連結 */
--ecoco-yellow:     #FFCE00   /* 輔助標記（folder icon、highlight） */
--ecoco-light-blue: #8EB9C9   /* 圖表、說明性區塊 */
--ecoco-beige:      #FAE0B8   /* 暖色說明區塊背景 */
--ecoco-cyan:       #0076A9   /* 白 / 淺色背景上的連結（深色底上不可當文字） */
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
--text-placeholder: #6B7280   /* Input placeholder（#9CA3AF 只有 2.54:1，已停用） */

/* Borders */
--border-default: #E5E7EB   /* 也用於導覽與篩選的選中底色 */
--border-inner:   #F0F3F7   /* 元件內部分隔線 */

/* Status */
--status-success: #15803D   /* green-700；白字 5.02:1（green-500 只有 2.28:1） */
--status-error:   #DC2626   /* red-600，用於受限資源 */
--status-info:    #060E9F   /* ecoco-blue */
```

---

### 深藍只有一種

ECOCO 的深藍只有品牌藍 `#060E9F`。部分已發布的夜景、節慶、防災類社群圖用了較沉的海軍藍（從圖上取樣，約 `#192B7F`），**那不是第二種品牌藍**，新稿一律用 `#060E9F`。

---

## Typography

### Font Stack

```css
font-family: "Noto Sans TC", "Noto Sans CJK TC", sans-serif;
```

- 品牌字型是 **Noto Sans TC**，中文、英文、數字全部用它，**不用 Inter**，也不另外加英文字型（品牌決定，2026-12-30）。其他文件若還寫英文、數字用 Inter，以本檔為準
- 名稱：網頁用 `Noto Sans TC`；桌面軟體與印刷的安裝版叫 `Noto Sans CJK TC`，是同一套字形
- `sans-serif` 不加引號（它是關鍵字，加了引號會被當成字型名稱而失效）
- 矩形內置中、多行與圖文間距：照 `references/shared/noto-glyph-spacing.md`
- 繁體中文優先
- 禁止 Arial / Helvetica（Email 的系統字型堆疊除外）
- 等寬字型（程式碼）：`font-mono`（系統預設 mono stack）
- Email 例外：信件軟體不載 web font，改用 `references/surfaces/email.md` 的系統字型堆疊

### 載入方式

**HTML / 單檔頁面（Google Fonts）：**
```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+TC:wght@400;500;600;700;900&display=swap" rel="stylesheet">
```

**Next.js：** 用 `next/font/google` 的 `Noto_Sans_TC`，設 `variable`，再在 Tailwind `fontFamily.sans` 引用。

**Tailwind：** `fontFamily.sans` 設定見 `references/surfaces/web.md`「Tailwind Config」。

**簡報 / 設計軟體：** 本機安裝 Noto Sans CJK TC（或 Noto Sans TC），中文、英文、數字都設這一套。

### Weight Hierarchy（字重階層）

> 下表適用行銷頁、Hero、簡報。後台 / 工具畫面改用 `taste.md` 第 4 節（600 為主、900 一頁最多一兩處）。

| 用途 | Class | Weight |
|---|---|---|
| 主標題、Hero、按鈕 CTA、卡片標題 | `font-black` | 900 |
| 小標、標籤、說明標題（導覽項目：未選中 500、選中 600，見 `components.md`） | `font-bold` | 700 |
| 內文說明 | `font-medium` | 500 |
| AI prompt / 程式碼片段 | `font-mono` | — |

桌面與印刷的對應：900 → Black、700 → Bold、500 → Medium、400 → Regular。安裝版沒有 600，網頁用 600 的地方在桌面改用 Bold。

**不用斜體。** 標語或引用要和內文區分時，用粗細（例如 Bold 對 Regular）或品牌色區分。Noto 沒有斜體字形，網頁只會把字硬傾斜，設計軟體選不到。社群活動標題整塊傾斜是版面造型，不算斜體，見 `surfaces/marketing.md`「貼紙字標題」。

### Size Scale

```
Hero h1:       text-5xl md:text-6xl + font-black + tracking-tight
Section h2:    text-xl + font-black + tracking-tight
Panel title:   text-lg + font-black + tracking-tight
Label (micro): text-[10px] + font-bold
Body text:     text-sm + font-medium + leading-relaxed
Search input:  text-[13px] + font-normal
Button CTA:    text-[15px] + font-bold
Badge text:    text-[10px] / text-[13px] + font-bold
```

### Chinese Typography Rules

- 標題不加標點符號結尾
- 中英混排標題：中文在前，英文縮寫用括號 `(ALL)` 標注
- 小標籤不分中英文，都不加 `uppercase` 與寬字距；縮寫（PET、PNG）照原樣寫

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
搜尋框:           無陰影；手機搜尋彈窗 shadow-[0_10px_30px_rgba(0,0,0,0.16)]
按鈕:             無陰影（平面）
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

> 本節管網頁、後台、App。社群與行銷圖照 `surfaces/marketing.md`，回收機操作畫面照 `surfaces/kiosk.md`；消費者 App 的頂欄、圖示與卡片標題列照 `system-variants.md`「消費者 App」。

- `#FF5000` **只用於**：主要 CTA 按鈕、hover 高亮。每頁只出現一次主要強調。
- `#060E9F` **只用於**：次要行動按鈕、category badge 文字、資訊圖示
- `#FFCE00`：輔助標記；另可當消費者 App 的頂欄。它是機台與 E 精靈的顏色，但**不當按鈕色**（LINE 選單等圖片素材裡的按鈕圖樣除外）
- **禁止讓橘色與藍色在同一個元件上競爭注意力**
- 頁面背景永遠是 `#F7F9FC`，不是純白
- 全黑背景 `#000000` 只用於 Hero 區塊
- **面積預算**：後台 / 工具畫面中性色 ≥ 90%，品牌深色（藍、青）≤ 5%，橘 ≤ 3%。
  `#060E9F` 不可作為側欄、header、頁面背景、實心 active 大色塊。
  介面需要深色區塊時用中性深色 `#1A1A1A` / `#14161F`。詳見 `taste.md`
- 黑、深灰、深藍底上的 logo 用 `assets/logo/duo/` 雙色版；橘底、深色照片用 `assets/logo/white/` 純白版；黃、米色底用彩色原版；細節見 `taste.md` 第 6 節

---

## Contrast（文字對比，WCAG 2）

門檻：一般文字 ≥ **4.5:1**；大字（≥ 24px，或 ≥ 18.67px 粗體）≥ **3:1**；焦點框、圖示等非文字元素 ≥ 3:1。
門檻定義與計算公式見 `references/shared/accessibility.md` 第 1 節。
下表是 ECOCO 常用色組合，每個數字都用 WCAG 相對亮度公式實算（半透明底色已先與白底混色再算）。

> **品牌決定（2026-12-23）：橘底 `#FF5000`（含 hover `#E64800`）一律白字，不分字級，優先於上面的通用對比門檻。** 橘底上不用深色字。其他色組合仍照門檻。

| 文字 | 底色 | 對比 | 結論 |
|---|---|---|---|
| 白 `#FFFFFF` | 橘 `#FF5000` | 3.28 | 任何字級（品牌決定：橘底一律白字） |
| 白 `#FFFFFF` | 橘 hover `#E64800` | 3.97 | 同上 |
| 白 `#FFFFFF` | 藍 `#060E9F` | 13.37 | 任何字級 |
| 白 `#FFFFFF` | 藍 hover `#050B7F` | 15.43 | 任何字級 |
| 白 `#FFFFFF` | `green-700` `#15803D` | 5.02 | 完成狀態用這個 |
| 白 `#FFFFFF` | `green-500` `#22C55E` | 2.28 | ✗ 不可用 |
| 白 `#FFFFFF` | `red-600` `#DC2626` | 4.83 | 可用 |
| 青 `#0076A9` | 白 `#FFFFFF` | 5.04 | 白底連結可用 |
| 青 `#0076A9` | `#F7F9FC` | 4.78 | 淺底連結可用 |
| 青 `#0076A9` | `#1A1A1A` | 3.45 | ✗ 深色底不可用 |
| 白 `#FFFFFF` | `#1A1A1A` | 17.40 | 深色底連結用白字 + 底線 |
| `#6B7280` | 白 `#FFFFFF` | 4.83 | 輔助文字、placeholder 最淺到這 |
| `#6B7280` | `#F7F9FC` | 4.58 | 可用 |
| `#6B7280` | `#F0F3F7` | 4.34 | ✗ 灰底上改用 `#4B5563` |
| `#4B5563` | `#F0F3F7` | 6.79 | 可用 |
| `#9CA3AF` | 白 `#FFFFFF` | 2.54 | ✗ 不可當文字 |
| `#7A6000` | `#FFCE00`/20（= `#FFF5CC`） | 5.48 | 黃色 badge 文字 |
| `#FF5000` | `orange-50` `#FFF7ED` | 3.09 | ✗ 橘字不可用在淺橘底 |
| `red-700` `#B91C1C` | `red-50` `#FEF2F2` | 5.91 | 錯誤 badge |
| `#060E9F`（焦點框） | `#F7F9FC` | 12.67 | 焦點框可用 |

---

## Icon System

- 介面小圖示使用 **Lucide React**；圖卡、簡報等設計稿素材用 Magnific（分工見 `references/shared/ui-restraint.md` 第 3 節）
- 標準尺寸：`w-4 h-4` 到 `w-5 h-5`
- 顏色跟隨父元素文字色，不單獨設定品牌色除非有強調需求
