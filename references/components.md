# ECOCO Component Patterns

> 所有元件樣式規則。Surface-specific 調整見各 `references/surfaces/` 檔案。

---

## Buttons（按鈕）

### Primary CTA（橘色）
```
bg-[#FF5000] text-white text-xl font-bold rounded-full
inline-flex items-center justify-center
h-[52px] px-6（標準）| h-14 px-4 w-full（full-width）
文字包一層 <span>，加 [text-box:trim-both_cap_alphabetic]
（平面，不加陰影）
hover:bg-[#E64800] hover:-translate-y-0.5 transition-all
motion-reduce:transition-none motion-reduce:hover:translate-y-0
```
**使用限制：每個畫面只能有一個 Primary CTA。**

**橘底一律白字（品牌決定，2026-12-23）：** `#FF5000` 底上的文字**不分字級一律 `text-white`**，小按鈕（`text-sm` / `text-base` / `text-lg`）也一樣；不要改用深色字。
白字在 `#FF5000` 上是 3.28:1（hover `#E64800` 為 3.97:1），未達一般文字 4.5:1；這是品牌決定的例外，優先於 `references/shared/accessibility.md` 的通用對比門檻，出稿檢查不因此擋下。

### Secondary CTA（藍色）
```
bg-[#060E9F] text-white font-bold rounded-full
transition-colors（平面，不加陰影）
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

### 文字垂直置中（按鈕、標籤、色塊共用）

用固定高度加垂直置中，文字包一層並加 `[text-box:trim-both_cap_alphabetic]`；12px 以下小標籤可不處理。本檔其他單行元件寫的 `py-*` 是沒裁切時的留白，加了 `text-box` 就改用同樣高度的固定高度。寫法與原因見 `references/shared/noto-glyph-spacing.md`。

### 焦點、游標、減少動態（所有按鈕共用）
```
cursor-pointer
focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2
motion-reduce:transition-none motion-reduce:hover:translate-y-0
```
通用規則（只用 `focus-visible`、`ring-offset` 的作用、`ring-inset`、游標、減少動態寫法）見 `references/shared/accessibility.md`。ECOCO 的值：
- **焦點色：** `#060E9F`，對 `#F7F9FC` 頁面底 12.67:1。藍色按鈕配藍色 ring 也看得出來，因為 `ring-offset-2` 留了一圈底色。
- **深色底（`#1A1A1A`、Hero、藍底、橘底）上：** ring 改 `focus-visible:ring-white focus-visible:ring-offset-[#1A1A1A]`（或該區底色）。
- **游標：** 停用狀態用 `cursor-not-allowed`（不能按）或 `cursor-default`（已完成，例如 Done State）。
- **減少動態：** 有 `hover:-translate-y-*`、`transition-*` 的按鈕都要加 `motion-reduce:` 版本，見本檔「Motion」。

### 膠囊按鈕的圖示與文字留白（Pill Padding）

ECOCO 的按鈕 CTA 都是 `rounded-full`，所以只要按鈕裡有圖示，或很在意文字離邊的距離，就要套留白公式。
**公式、40 / 48px 範例、HTML 結構（文字必包 `<span class="label">`）、CSS 寫法與來源**見 `references/shared/pill-padding.md`。ECOCO 的值：
- CSS 的 `--focus` 用 `#060E9F`；深色底上用 `#FFFFFF`。
- Tailwind 範例（40px 高、左側 20px 圖示）：`h-10 pl-[10px] pr-6 gap-2 rounded-full cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2`。
- 膠囊按鈕的配色照上面各按鈕的規則：橘底膠囊不分字級一律白字（品牌決定，見 Primary CTA）。

---

## Input / Search Bar

```
Resource Hub（資源庫）的搜尋框放在頂端列，不用粗框、不用橘色：
  平時:   bg-[#F5F7FA] border border-transparent rounded-[10px] px-3 py-[7px]，最寬 520px
  使用中: bg-white border-[#E5E7EB]；有結果清單時清單接在正下方（手機彈窗的結果是另一張圓角卡片，間距 12px、圓角 20px）
  文字:   text-[13px] font-normal，左側放搜尋圖示
  手機:   頂端列只放 40px 圓形搜尋按鈕，點了開彈窗；彈窗內搜尋框 bg-white border border-[#EEF1F5]
          rounded-full px-[18px] py-[13px] shadow-[0_10px_30px_rgba(0,0,0,0.16)]
其他系統 / 後台 header 搜尋框: bg-[#F7F9FC] border border-[#E5E7EB] rounded-full，focus 時 border-[#060E9F]
input:  bg-transparent outline-none（input 本身不畫框，焦點畫在外框：外框加
        focus-within:ring-2 focus-within:ring-[#060E9F] focus-within:ring-offset-2）
placeholder: text-[#6B7280]（白底 4.83:1，`#F5F7FA` 底 4.5:1；`#9CA3AF` 只有 2.54:1，不要用）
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

> 標籤照原本大小寫寫，不加 `uppercase`，也不加寬字距（見 `references/shared/ui-restraint.md` 第 8 節）。

```
Category badge:  bg-[#F0F3F7] text-[#060E9F] rounded-lg px-2.5 py-1 text-[10px] font-bold
Format badge:    bg-[#F0F3F7] text-[#1A1A1A] rounded px-2 py-0.5 text-xs font-black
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
text-sm font-medium text-[#6B7280]
hover:text-[#1A1A1A] hover:bg-[#F0F3F7] rounded-full px-3 py-1.5
cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#060E9F] focus-visible:ring-offset-2
Active: text-[#1A1A1A] font-semibold bg-[#E5E7EB]
```

**分類 / 篩選按鈕：** 樣式同 Nav items；選中用 `bg-[#E5E7EB] text-[#1A1A1A] font-semibold`，有圖示就變 `#060E9F`，不加側邊色條。

---

## Navigation Sidebar（後台左側導覽）

```
容器:     bg-white border-r border-[#E5E7EB]（或 bg-[#F7F9FC]）——不用品牌藍
寬度:     w-60（含文字）| w-16（icon rail）
項目:     flex items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium text-[#4B5563]
Hover:    hover:bg-[#F0F3F7] hover:text-[#1A1A1A]（比選中淺一階）
游標焦點: cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-[#060E9F]
          （側欄項目貼齊容器邊緣，用 ring-inset 把焦點框畫在項目內側，不會被側欄裁掉）
Active:   bg-[#E5E7EB] text-[#1A1A1A] font-semibold，圖示變色；不加側邊色條
Icon:     w-5 h-5 text-[#6B7280]；active 時 text-[#060E9F]
（橘色不用在導覽，保留給全頁唯一主 CTA；Education 系統把藍換成 #0076A9）（消費者 App 的底部分頁例外，見 `system-variants.md`）
分組標題: text-xs font-medium text-[#6B7280] px-3 mt-6 mb-1
Logo:     淺色側欄用彩色 logo；深色側欄（bg-[#1A1A1A]）用 assets/logo/white/ 純白版（無中文款）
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
程式碼區: 直接放在外框內，不再加一層框或卡片
文字: text-xs text-[#4B5563] font-mono leading-relaxed
```

---

## Section Divider

```
標準分隔線: border-t border-[#E5E7EB] my-8
帶標題分隔: flex items-center gap-4
  <div class="h-px flex-1 bg-[#E5E7EB]" />
  <span class="text-[10px] font-bold text-[#6B7280]">標題</span>
  <div class="h-px flex-1 bg-[#E5E7EB]" />
```

---

## Data Table

```
wrapper: overflow-hidden rounded-xl border border-[#E5E7EB]
thead: bg-[#F0F3F7]
  th: text-[10px] font-bold text-[#4B5563] px-4 py-3（`#6B7280` 在 `#F0F3F7` 上只有 4.34:1）
tbody:
  tr: border-t border-[#F0F3F7] hover:bg-[#F7F9FC] transition-colors
  td: text-sm font-medium text-[#1A1A1A] px-4 py-3
手機（小於 md）: 不顯示表格，每列改成一張卡片（樣式照 Cards），不可左右滑
  卡片標題 text-sm font-semibold text-[#1A1A1A]；欄名 text-xs text-[#6B7280]；內容 text-sm text-[#1A1A1A]
```

---

## Form Elements

```
Label: text-[10px] font-bold text-[#6B7280] mb-1.5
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
狀態: 標題左邊放 w-5 h-5 圖示表示，不加側邊色條
  Success: CircleCheck text-green-700
  Error:   CircleAlert text-red-600
  Info:    Info text-[#060E9F]
標題: text-sm font-bold text-[#1A1A1A]
說明: text-xs font-medium text-[#4B5563]
```

---

## Motion（動態與減少動態）

時長（150–250ms，只用在狀態回饋）、`motion-reduce:` 對照表（`transition-*`、`hover:-translate-y-*`、`animate-pulse`、`animate-spin` 放慢不停）與純 CSS 寫法，見 `references/shared/accessibility.md` 第 4 節。本檔各元件的 class 已照該表加好 `motion-reduce:` 版本。
