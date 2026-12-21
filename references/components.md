# ECOCO Component Patterns

> 所有元件樣式規則。Surface-specific 調整見各 `references/surfaces/` 檔案。

---

## Buttons（按鈕）

### Primary CTA（橘色）
```
bg-[#FF5000] text-white text-xl font-bold rounded-full
px-6 py-3（標準）| py-3.5 px-4（full-width）
shadow-[0_4px_16px_rgba(255,80,0,0.3)]
hover:bg-[#E64800] hover:-translate-y-0.5 transition-all
motion-reduce:transition-none motion-reduce:hover:translate-y-0
```
**使用限制：每個畫面只能有一個 Primary CTA。**

**字級限制（對比）：** 白字在 `#FF5000` 上只有 **3.28:1**（hover `#E64800` 為 3.97:1），只達 WCAG「大字」的 3:1 門檻。大字的定義是 ≥ 24px，或 ≥ 18.67px（14pt）粗體，所以橘底白字**只能用 `text-xl`（20px）以上 + `font-bold`**。`text-lg` 是 18px，差一點不夠，不能用。

**小按鈕（`text-sm` / `text-base` / `text-lg`）不可用橘底白字**，二選一：
1. 改用藍色 Secondary CTA（白字 13.37:1）。**優先用這個。**
2. 一定要橘色時：`bg-[#FF5000] text-[#1A1A1A] font-bold`（5.30:1）。hover **不可**加深底色（深字在 `#E64800` 上只有 4.39:1），改用 `hover:shadow-md hover:-translate-y-0.5`。

### Secondary CTA（藍色）
```
bg-[#060E9F] text-white font-bold rounded-full
shadow-sm transition-colors
hover:bg-[#050B7F]（hover 加深同色，不切換成橘色）
```
白字 13.37:1（hover 15.43:1），任何字級都可用。

### Ghost / Utility Button
```
text-[#6B7280] hover:text-[#1A1A1A]
hover:bg-[#F0F3F7] rounded-full transition-colors
```

### Disabled / Done State
```
bg-green-700 cursor-default text-white rounded-full
```
`bg-green-700`（`#15803D`）白字 5.02:1。不要用 `bg-green-500`（白字只有 2.28:1）。

### Danger（受限資源）
```
bg-red-600 hover:bg-red-700 text-white rounded-full
```
白字 4.83:1（hover 6.47:1）。

### 焦點、游標、減少動態（所有按鈕共用）
```
cursor-pointer
focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2
motion-reduce:transition-none motion-reduce:hover:translate-y-0
```
- **焦點：** 只用 `focus-visible`（鍵盤操作才出現，滑鼠點擊不會出框）。`ring-offset-2` 會在按鈕和 ring 之間留一圈底色，所以藍色按鈕配藍色 ring 也看得出來。ring `#060E9F` 對 `#F7F9FC` 頁面底 12.67:1。
- **深色底（`#1A1A1A`、Hero、藍底、橘底）上：** ring 改 `focus-visible:ring-white focus-visible:ring-offset-[#1A1A1A]`（或該區底色）。
- **游標：** Tailwind v4 起 `<button>` 預設不是手指游標，一律寫 `cursor-pointer`。停用狀態用 `cursor-not-allowed`（不能按）或 `cursor-default`（已完成）。
- **減少動態：** 有 `hover:-translate-y-*`、`transition-*` 的按鈕都要加 `motion-reduce:` 版本，見本檔「Motion」。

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

**HTML 結構（必守）：** 圖示加 `class="icon"`，文字**一定要包在 `<span class="label">` 裡**。
CSS 的 `:first-child` / `:last-child` 只算元素、不算裸文字；文字沒包起來時，按鈕裡唯一的元素是圖示，它同時是 first-child 和 last-child，兩側都會套圖示側公式，文字側只剩 10px。
```html
<!-- 左圖示 -->
<button class="pill"><svg class="icon" aria-hidden="true">…</svg><span class="label">下載報告</span></button>
<!-- 右圖示 -->
<button class="pill"><span class="label">下一步</span><svg class="icon" aria-hidden="true">…</svg></button>
<!-- 純文字（兩側都套文字側公式） -->
<button class="pill"><span class="label">送出</span></button>
```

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
  cursor: pointer;
}
/* 鍵盤焦點：膠囊外圍留 2px 底色再畫 2px 品牌藍；深色底上把 #060E9F 換成 #FFFFFF */
.pill:focus-visible {
  outline: 2px solid #060E9F;
  outline-offset: 2px;
}
/* 圖示側：讓圖示落在半圓圓心 */
.pill:has(> .icon:first-child) { padding-inline-start: calc((var(--h) - var(--icon)) / 2); }
.pill:has(> .icon:last-child)  { padding-inline-end:   calc((var(--h) - var(--icon)) / 2); }
/* 文字側：補回半圓切掉的寬度 r × (1 − π/4)，0.2146 = 1 − π/4 */
.pill > .label:first-child { margin-inline-start: calc(var(--h) / 2 * 0.2146); }
.pill > .label:last-child  { margin-inline-end:   calc(var(--h) / 2 * 0.2146); }
```
Tailwind 直接寫算好的數字，例如 40px 高、左側 20px 圖示：`h-10 pl-[10px] pr-6 gap-2 rounded-full cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2`。

焦點用 `outline` + `outline-offset`（或 Tailwind 的 `ring` + `ring-offset`）都會沿著 `border-radius` 畫成膠囊形，不會影響上面算好的留白。膠囊按鈕的配色仍照上面各按鈕的字級與對比規則：40px 高的膠囊通常是 `text-sm` / `text-base`，**不可用橘底白字**。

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
      （input 本身不畫框，焦點畫在外框：外框加 focus-within:ring-2 focus-within:ring-[#060E9F] focus-within:ring-offset-2）
placeholder: text-[#6B7280]（白底 4.83:1；`#9CA3AF` 只有 2.54:1，不要用）
```

---

## Cards（素材卡片）

```
背景: bg-white
圓角: rounded-2xl 或 rounded-xl
邊框: border border-[#E5E7EB]
陰影: shadow-sm
hover: shadow-md + -translate-y-0.5 transition-all duration-200（不用 scale，會讓文字糊、列表抖動）
可點時: cursor-pointer focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2
減少動態: motion-reduce:transition-none motion-reduce:hover:translate-y-0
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
Campaign badge:  bg-orange-50 text-[#1A1A1A] border border-[#FF5000] rounded-lg（橘字在 orange-50 上只有 3.09:1，橘色只留在邊框）
Usage scenario:  bg-blue-50 text-[#060E9F] border border-blue-100 rounded-lg
Restricted:      bg-red-50 text-red-700 rounded-lg（red-600 在 red-50 上只有 4.41:1）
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
cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2
Active: text-[#1A1A1A] bg-[#F0F3F7]
```

---

## Navigation Sidebar（後台左側導覽）

```
容器:     bg-white border-r border-[#E5E7EB]（或 bg-[#F7F9FC]）——不用品牌藍
寬度:     w-60（含文字）| w-16（icon rail）
項目:     flex items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium text-[#4B5563]
Hover:    hover:bg-[#F0F3F7] hover:text-[#1A1A1A]
游標焦點: cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-[#060E9F]
          （側欄項目貼齊容器邊緣，用 ring-inset 把焦點框畫在項目內側，不會被側欄裁掉）
Active:   bg-[#F0F3F7] text-[#1A1A1A] font-semibold
          + 左側 3px 色條（relative + before:absolute before:left-0 before:inset-y-1.5
            before:w-[3px] before:rounded-full before:bg-[#060E9F]）
Icon:     w-5 h-5 text-[#6B7280]；active 時 text-[#060E9F]
（橘色不用在導覽，保留給全頁唯一主 CTA；Education 系統把藍換成 #0076A9）
分組標題: text-xs font-medium text-[#6B7280] px-3 mt-6 mb-1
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
動畫: transform transition-transform duration-300 ease-in-out motion-reduce:transition-none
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
CTA: bg-[#FF5000] text-white text-xl font-bold rounded-full（標準 Primary CTA；焦點 ring 用白色，見「焦點、游標、減少動態」）
```

---

## List Row（工單 / 訊息 / 紀錄列表）

```
列:       flex gap-3 px-5 py-4 border-b border-[#F0F3F7] hover:bg-[#F7F9FC] transition-colors
          可點時加 cursor-pointer，焦點用 focus-visible:bg-[#F7F9FC] focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-[#060E9F]
標題:     text-[15px] font-semibold text-[#1A1A1A] truncate（不用藍色）
摘要:     text-sm text-[#4B5563] truncate
Meta:     text-xs text-[#6B7280]（時間、編號）
狀態:     inline-flex rounded-md px-1.5 py-0.5 text-xs font-medium
          新建 bg-[#FFCE00]/20 text-[#7A6000] | 處理中 bg-[#060E9F]/5 text-[#060E9F]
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
  <span class="text-[10px] font-bold uppercase tracking-widest text-[#6B7280]">標題</span>
  <div class="h-px flex-1 bg-[#E5E7EB]" />
```

---

## Data Table

```
wrapper: overflow-hidden rounded-xl border border-[#E5E7EB]
thead: bg-[#F0F3F7]
  th: text-[10px] font-bold uppercase tracking-widest text-[#4B5563] px-4 py-3（`#6B7280` 在 `#F0F3F7` 上只有 4.34:1）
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
  focus-visible:border-[#060E9F] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#060E9F]
  （焦點框 #060E9F 對白底 13.37:1、對 #F7F9FC 12.67:1，達非文字 3:1；不用橘色，橘色保留給全頁唯一主 CTA。
    文字輸入框用滑鼠點擊時瀏覽器也會觸發 focus-visible，所以滑鼠與鍵盤都看得到）
  placeholder: text-[#6B7280]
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
Skeleton: bg-[#F0F3F7] rounded animate-pulse motion-reduce:animate-none
  標題 skeleton: h-5 w-3/4
  內文 skeleton: h-4 w-full + h-4 w-2/3
  圖片 skeleton: aspect-[4/3] w-full
Spinner: w-5 h-5 border-2 border-[#E5E7EB] border-t-[#FF5000] rounded-full animate-spin motion-reduce:animate-[spin_1.5s_linear_infinite]
         （spinner 是「還在載入」的唯一訊號，不能完全停；減少動態時放慢即可）
```

---

## Toast / Notification

```
容器: fixed bottom-4 right-4 z-50
卡片: bg-white rounded-xl border border-[#E5E7EB] shadow-[0_10px_40px_-10px_rgba(0,0,0,0.12)] px-4 py-3
  Success: border-l-4 border-l-green-700
  Error:   border-l-4 border-l-red-600
  Info:    border-l-4 border-l-[#060E9F]
標題: text-sm font-bold text-[#1A1A1A]
說明: text-xs font-medium text-[#4B5563]
```

---

## Motion（動態與減少動態）

```
時長:     150–250ms，只用在狀態回饋（hover、展開、切換），見 taste.md 第 5 節
減少動態: 所有 transition / transform / animate 都加 motion-reduce: 版本
  transition-*        → motion-reduce:transition-none
  hover:-translate-y-* → motion-reduce:hover:translate-y-0
  animate-pulse       → motion-reduce:animate-none
  animate-spin        → motion-reduce:animate-[spin_1.5s_linear_infinite]（放慢，不停）
```
純 CSS 寫法：
```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    transition-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    scroll-behavior: auto !important;
  }
}
```
