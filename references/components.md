# ECOCO Component Patterns

> 所有元件樣式規則。Surface-specific 調整見各 `references/surfaces/` 檔案。

---

## Buttons（按鈕）

### Primary CTA（橘色）
```
bg-[#FF5000] text-white font-bold rounded-full
px-5 py-2（small）| py-3.5 px-4（full-width）
shadow-[0_4px_16px_rgba(255,80,0,0.3)]
hover:bg-[#E64800] hover:scale-105 transition-all
```
**使用限制：每個畫面只能有一個 Primary CTA。**

### Secondary CTA（藍色）
```
bg-[#060E9F] text-white font-bold rounded-full
shadow-lg transition-all hover:-translate-y-0.5
hover:bg-[#FF5000]（hover 時切換為橘色）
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

---

## Input / Search Bar

```
外框: border-[4px] border-[#FF5000]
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
hover: shadow-md + scale-105 transition-all duration-200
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
系統名稱: text-xl font-black tracking-tighter uppercase
```

**Nav items:**
```
text-sm font-bold text-[#6B7280]
hover:text-[#1A1A1A] hover:bg-[#F0F3F7] rounded-full px-3 py-1.5
Active: text-[#1A1A1A] bg-[#F0F3F7]
```

---

## Sidebar / Panel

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
