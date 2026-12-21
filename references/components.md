# ECOCO Component Patterns

> 所有元件樣式規則。Surface-specific 調整見各 `references/surfaces/` 檔案。

---

## Buttons（按鈕）

### Primary CTA（橘色）
```
bg-[#FF5000] text-white font-bold rounded-full
px-5 py-2（small）| py-3.5 px-4（full-width）
shadow-[0_4px_16px_rgba(255,80,0,0.3)]
hover:bg-[#E64800] hover:-translate-y-0.5 transition-all
```
**使用限制：每個畫面只能有一個 Primary CTA。**

### Secondary CTA（藍色）
```
bg-[#060E9F] text-white font-bold rounded-full
shadow-sm transition-colors
hover:bg-[#050B7F]（hover 加深同色，不切換成橘色）
```

### Ghost / Utility Button
```
text-[#6B7280] hover:text-[#1A1A1A]
hover:bg-[#F0F3F7] rounded-full transition-colors
```

### Disabled / Done State
```
bg-green-500 cursor-default text-white rounded-full
```

### Danger（受限資源）
```
bg-red-600 hover:bg-red-700 text-white rounded-full
```

### 膠囊按鈕的圖示與文字留白（Pill Padding）

**適用情境：** 只限兩端全圓的膠囊按鈕（`rounded-full`，圓角半徑 = 按鈕高的一半）。ECOCO 的按鈕 CTA 都是 `rounded-full`，所以只要按鈕裡有圖示，或很在意文字離邊的距離，就要套這個公式。一般圓角按鈕（`rounded-lg` 等）不用。

**為什麼：** 膠囊的兩端是半圓，上下沒有邊。左右照方形按鈕留一樣的 padding 會出兩個問題：
1. 圖示不在半圓的圓心上，看起來偏 8–10px。
2. 半圓切掉了文字旁的角落，文字看起來比 padding 寫的更貼邊。

**公式**（H = 按鈕高、r = H / 2、icon = 圖示尺寸、px = 原本的左右留白）：

| 位置 | 留白 | 說明 |
|---|---|---|
| 圖示側 | `(H − icon) / 2` | 圖示上下左右離邊一樣遠，落在半圓圓心上 |
| 文字側 | `px + r × (1 − π/4)` ≈ `px + r × 0.2146` | 把兩個圓角切掉的面積平均攤在按鈕高上，補回去 |

> 文字側的通式是 `r² × (1 − π/4) / R`（R = 按鈕高的一半），膠囊按鈕 r = R，化簡成 `r × (1 − π/4)`。分母是**半高**不是整個按鈕高，網路上的二手轉述有寫錯的。

**ECOCO 常用尺寸範例：**

| 按鈕高 | 圖示 | 原本左右留白 | 圖示側留白 | 文字側留白 |
|---|---|---|---|---|
| 40px（`h-10`） | 20px | 20px（`px-5`） | (40 − 20) / 2 = **10px** | 20 + 20 × 0.2146 = 24.29 ≈ **24px** |
| 48px（`h-12`） | 24px | 24px（`px-6`） | (48 − 24) / 2 = **12px** | 24 + 24 × 0.2146 = 29.15 ≈ **29px** |

純圖示的膠囊按鈕兩側都用圖示側公式，結果就是正圓。

**CSS 寫法：**
```css
.pill {
  --h: 40px;     /* 按鈕高 */
  --icon: 20px;  /* 圖示尺寸 */
  --px: 20px;    /* 原本的左右留白 */
  display: inline-flex;
  align-items: center;
  gap: 8px;
  height: var(--h);
  padding-inline: var(--px);
  border-radius: 9999px;
}
/* 圖示側：讓圖示落在半圓圓心 */
.pill:has(> .icon:first-child) { padding-inline-start: calc((var(--h) - var(--icon)) / 2); }
.pill:has(> .icon:last-child)  { padding-inline-end:   calc((var(--h) - var(--icon)) / 2); }
/* 文字側：補回半圓切掉的寬度 r × (1 − π/4)，0.2146 = 1 − π/4 */
.pill > .label:first-child { margin-inline-start: calc(var(--h) / 2 * 0.2146); }
.pill > .label:last-child  { margin-inline-end:   calc(var(--h) / 2 * 0.2146); }
```
Tailwind 直接寫算好的數字，例如 40px 高、左側 20px 圖示：`h-10 pl-[10px] pr-6 gap-2 rounded-full`。

**中文字要看畫面微調：** 日文字已知會比按鈕的垂直中線偏上；中文字有沒有同樣現象還沒驗證。做完要截圖實際看一次，偏了再用 `padding-top` 或 `line-height` 微調。

**來源：**
- Diego Haz（Ariakit 作者）原文（公式在影片裡）：https://x.com/diegohaz/status/2126399656791822658
- Ariakit 實作（公式與註解以這份程式為準）：https://github.com/ariakit/ariakit/blob/a456444ebfca400daee2e4d5a0a27c3e773cf0f0/packages/ariakit-ui/src/styles/slot-frame.css#L190-L202 ，相關 PR：https://github.com/ariakit/ariakit/pull/8601
- 起因（hiromi maeo 影片的中文轉述）：https://www.threads.com/@bing_sunzhi/post/DhJrt7wTUNA

---

## Input / Search Bar

```
外框: border-[4px] border-[#FF5000]（僅 Resource Hub 首頁的主搜尋框；它就是該頁唯一的橘色重點）
      其他系統 / 後台 header 搜尋框：bg-[#F7F9FC] border border-[#E5E7EB] rounded-full，focus 時 border-[#060E9F]
形狀: rounded-[40px]（collapsed）→ rounded-[24px]（expanded）
背景: bg-white shadow-[0_20px_60px_-15px_rgba(0,0,0,0.15)]
內距: px-6 py-3 md:py-4
input: text-lg font-bold bg-transparent outline-none
placeholder: text-[#9CA3AF]
```

---

## Cards（素材卡片）

```
背景: bg-white
圓角: rounded-2xl 或 rounded-xl
邊框: border border-[#E5E7EB]
陰影: shadow-sm
hover: shadow-md + -translate-y-0.5 transition-all duration-200（不用 scale，會讓文字糊、列表抖動）
```

**Card Header（有圖）:**
```
aspect-[4/3] bg-[#F0F3F7] rounded-t-2xl overflow-hidden
img: w-full h-full object-cover
```

**Card Body:**
```
p-5 space-y-2
標題: text-base font-black text-[#1A1A1A] leading-tight
說明: text-sm text-[#4B5563] font-medium leading-relaxed
```

---

## Badges / Tags

> 下列 `uppercase tracking-widest` 只對英文有效；標籤是中文時去掉這兩個 class。

```
Category badge:  bg-[#F0F3F7] text-[#060E9F] rounded-lg px-2.5 py-1 text-[10px] font-bold uppercase tracking-widest
Format badge:    bg-[#F0F3F7] text-[#1A1A1A] rounded px-2 py-0.5 text-xs font-black uppercase
Hashtag:         bg-[#F7F9FC] border border-[#E5E7EB] text-[#6B7280] rounded text-[10px] font-bold
Campaign badge:  bg-orange-50 text-[#FF5000] border border-orange-200 rounded-lg
Usage scenario:  bg-blue-50 text-[#060E9F] border border-blue-100 rounded-lg
Restricted:      bg-red-50 text-red-600 rounded-lg
```

---

## Header / Navbar

```
bg-white shadow-sm border-b border-[#E5E7EB]
sticky top-0 z-50 h-16
```

**Logo 區：**
```
Logo image + border-l-2 border-[#E5E7EB] pl-3 ml-3
系統名稱: text-base font-bold text-[#1A1A1A]（英文名稱才可加 uppercase）
```

**Nav items:**
```
text-sm font-bold text-[#6B7280]
hover:text-[#1A1A1A] hover:bg-[#F0F3F7] rounded-full px-3 py-1.5
Active: text-[#1A1A1A] bg-[#F0F3F7]
```

---

## Navigation Sidebar（後台左側導覽）

```
容器:     bg-white border-r border-[#E5E7EB]（或 bg-[#F7F9FC]）——不用品牌藍
寬度:     w-60（含文字）| w-16（icon rail）
項目:     flex items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium text-[#4B5563]
Hover:    hover:bg-[#F0F3F7] hover:text-[#1A1A1A]
Active:   bg-[#F0F3F7] text-[#1A1A1A] font-semibold
          + 左側 3px 色條（relative + before:absolute before:left-0 before:inset-y-1.5
            before:w-[3px] before:rounded-full before:bg-[#060E9F]）
Icon:     w-5 h-5 text-[#6B7280]；active 時 text-[#060E9F]
（橘色不用在導覽，保留給全頁唯一主 CTA；Education 系統把藍換成 #0076A9）
分組標題: text-xs font-medium text-[#9CA3AF] px-3 mt-6 mb-1
Logo:     淺色側欄用彩色 logo；深色側欄（bg-[#1A1A1A]）用 assets/logo/white/ 白色版
```

---

## Sidebar / Panel（右側滑出面板）

```
位置: fixed right-0 inset-y-0
寬度: w-full md:w-[420px]
背景: bg-white
邊框: border-l border-[#E5E7EB]
陰影: shadow-[0_10px_40px_-10px_rgba(0,0,0,0.12)]
遮罩: bg-[#1A1A1A]/20 backdrop-blur-sm
動畫: transform transition-transform duration-300 ease-in-out
```

**Panel Header:**
```
px-5 py-4 border-b border-[#E5E7EB] flex items-center justify-between
標題: text-lg font-black text-[#1A1A1A]
```

---

## Hero Block

```
背景: bg-black（唯一合法使用全黑背景的地方）
結構:
  <div style="background-image: url(...)">
    <div class="absolute inset-0 bg-black/35 z-0" />   ← 35% 遮罩
    <div class="relative z-10">內容</div>
  </div>
```

**Hero Typography:**
```
h1: text-5xl md:text-6xl font-black tracking-tight text-white
副標: text-lg md:text-xl font-medium text-white/80
CTA: bg-[#FF5000] text-white font-bold rounded-full（標準 Primary CTA）
```

---

## List Row（工單 / 訊息 / 紀錄列表）

```
列:       flex gap-3 px-5 py-4 border-b border-[#F0F3F7] hover:bg-[#F7F9FC] transition-colors
標題:     text-[15px] font-semibold text-[#1A1A1A] truncate（不用藍色）
摘要:     text-sm text-[#4B5563] truncate
Meta:     text-xs text-[#9CA3AF]（時間、編號）
狀態:     inline-flex rounded-md px-1.5 py-0.5 text-xs font-medium
          新建 bg-[#FFCE00]/20 text-[#8A6D00] | 處理中 bg-[#060E9F]/5 text-[#060E9F]
          等待 bg-[#F0F3F7] text-[#4B5563]   | 完成 bg-green-50 text-green-700
          錯誤 / 逾期 bg-red-50 text-red-700
（成功、錯誤屬語意色，可用 Tailwind green / red；狀態 badge 不使用橘色）
```

---

## Info Block / Code Preview

```
外框: bg-[#F7F9FC] border border-[#E5E7EB] rounded-2xl p-4
程式碼區: bg-white border border-[#E5E7EB] rounded-xl p-3
文字: text-xs text-[#4B5563] font-mono leading-relaxed
```

---

## Section Divider

```
標準分隔線: border-t border-[#E5E7EB] my-8
帶標題分隔: flex items-center gap-4
  <div class="h-px flex-1 bg-[#E5E7EB]" />
  <span class="text-[10px] font-bold uppercase tracking-widest text-[#9CA3AF]">標題</span>
  <div class="h-px flex-1 bg-[#E5E7EB]" />
```

---

## Data Table

```
wrapper: overflow-hidden rounded-xl border border-[#E5E7EB]
thead: bg-[#F0F3F7]
  th: text-[10px] font-bold uppercase tracking-widest text-[#6B7280] px-4 py-3
tbody:
  tr: border-t border-[#F0F3F7] hover:bg-[#F7F9FC] transition-colors
  td: text-sm font-medium text-[#1A1A1A] px-4 py-3
```

---

## Form Elements

```
Label: text-[10px] font-bold uppercase tracking-widest text-[#6B7280] mb-1.5
Input: 
  bg-white border border-[#E5E7EB] rounded-xl px-4 py-2.5
  text-sm font-medium text-[#1A1A1A]
  focus:border-[#FF5000] focus:outline-none focus:ring-2 focus:ring-[#FF5000]/20
  placeholder: text-[#9CA3AF]
Textarea: 同 Input，加 resize-none min-h-[100px]
Select: 同 Input，加 appearance-none
```

---

## Empty State

```
flex flex-col items-center justify-center py-16 text-center
圖示: w-12 h-12 text-[#E5E7EB] mb-4（Lucide icon）
標題: text-lg font-black text-[#1A1A1A] mb-2
說明: text-sm text-[#4B5563] font-medium max-w-[280px]
CTA（optional）: Secondary CTA 按鈕
```

---

## Loading State

```
Skeleton: bg-[#F0F3F7] rounded animate-pulse
  標題 skeleton: h-5 w-3/4
  內文 skeleton: h-4 w-full + h-4 w-2/3
  圖片 skeleton: aspect-[4/3] w-full
Spinner: w-5 h-5 border-2 border-[#E5E7EB] border-t-[#FF5000] rounded-full animate-spin
```

---

## Toast / Notification

```
容器: fixed bottom-4 right-4 z-50
卡片: bg-white rounded-xl border border-[#E5E7EB] shadow-[0_10px_40px_-10px_rgba(0,0,0,0.12)] px-4 py-3
  Success: border-l-4 border-l-green-500
  Error:   border-l-4 border-l-red-600
  Info:    border-l-4 border-l-[#060E9F]
標題: text-sm font-bold text-[#1A1A1A]
說明: text-xs font-medium text-[#4B5563]
```
