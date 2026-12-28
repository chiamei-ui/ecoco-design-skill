# ECOCO Surface: 簡報 / Slide Deck

> 適用於：PowerPoint、Google Slides、Keynote、Reveal.js、Pitch、Canva Deck

---

## 核心原則

簡報的閱讀環境與網頁根本不同：
- 觀眾在**距離螢幕 2–5 公尺**的地方看
- **一頁一個訊息**原則
- 文字量是網頁的 **1/3 以下**
- 視覺比文字更重要

---

## 版面規格

```
標準比例: 16:9（1920×1080px 或 1280×720px）
邊距:      上下左右各 80px（設計區域 1760×920px）
安全區:    距邊緣 40px 內不放重要內容（印刷 / 投影切邊）

網格系統:
  欄數:    12 欄
  Gutter:  24px（欄間距）
  Margin:  80px（同外邊距，已涵蓋）

  常用欄位組合:
    全版    → 12 欄
    二欄    → 各 6 欄（中間 24px gutter）
    三欄    → 各 4 欄
    主副    → 主 8 欄 + 副 4 欄（黃金比例感）
    大數字  → 跨 5 欄；說明文字 → 3 欄，多組並排

  規則:
    - 內容元素必須對齊欄位左緣或右緣，不可任意浮動
    - 圖片、圖表可跨欄，但起始點必須在欄線上
    - 單一頁面的並排元素欄數組合只能選一種（禁止混用二欄 + 三欄）
```

---

## 字型規格

> 「Inter + Noto Sans TC」= 英文、數字用 Inter，中文用 Noto Sans TC（兩套都要裝在簡報電腦上，見 `references/brand-core.md`「載入方式」）。

```
標題（Headline）: Inter + Noto Sans TC 900 Black
  - 主標: 60–80px
  - 節標: 40–52px

副標（Subhead）: Inter + Noto Sans TC 700 Bold
  - 20–28px

內文 Body: Inter + Noto Sans TC 500 Medium
  - 18–22px（最小不低於 18px，投影可讀）
  - 行距 1.6

數字 / 指標: Inter 900 Black，搭配 letter-spacing -1
```

---

## 投影片版型系統

### Type A：標題頁（Cover）
```
背景: 黑色底 + 品牌大圖（帶 bg-black/50 遮罩）
主標: 白色 font-black 70px 居中或左對齊
副標: 白色 60% opacity 22px
系統標記: 橘色小 badge 或線條（左上或右下）
日期 / 版本: 白色 muted 14px 右下角
```

### Type B：章節頁（Section Divider）
```
背景: #FF5000（橘色純色）或 #060E9F（藍色，依系統 variant）
標題: 白色 font-black 52px
章節編號: 小號數字放在標題旁（不大於標題字級，白色），不用超大數字當背景
```

### Type C：內容頁（Content）
```
背景: #F7F9FC 或白色
頂部 accent bar: 4px 高 × 全寬，顏色為該系統主強調色
標題: text-[#1A1A1A] font-black 32px
內文 / 列點: text-[#4B5563] font-medium 20px
最多 3 個列點，每點 ≤ 20 字
```

### Type D：數據頁（Data / Chart）
```
背景: 白色
圖表主色: 依系統 variant（Analytics 用藍，Campaign 用橘）
數字指標: font-black 72px text-[#1A1A1A]
指標說明: text-[10px] font-bold uppercase tracking-widest text-[#6B7280]
資料來源: 右下角 text-[#6B7280] 12px
```

### Type E：引言頁（Quote）
```
背景: #1A1A1A 深色
引言: 白色 font-black 40–52px，加 "  " 引號裝飾（#FF5000 橘色）
來源: 橘色或 60% 白色 16px
```

### Type F：結尾 / CTA 頁（Closing）
```
背景: 黑色
主標: 白色 font-black 大字（行動號召）
CTA: 橘色圓角方塊（類似按鈕視覺）28px font-bold
聯絡資訊: 白色 muted，底部居中
```

---

## 顏色在簡報中的使用

```
文字主色: #1A1A1A（淺色背景頁）/ #FFFFFF（深色背景頁）
強調色:    系統 variant 定義的主要強調色
背景色:    #F7F9FC（內容頁）/ #000000（封面 / 結尾）/ 品牌色純底（章節頁）
輔助色:    #E5E7EB（分隔線、圖表底色）
```

**禁止：**
- 不要在內容頁用全白 `#FFFFFF` 背景（用 `#F7F9FC`）
- 不要在一頁中使用超過 2 種品牌色
- 不要用漸層背景

---

## 圖示 / 圖形使用

- 偏好使用線條圖示（Line icons），大小 48–64px；素材用 Magnific（見 `references/shared/ui-restraint.md` 第 3 節）
- 圖示色跟隨該頁主強調色
- 品牌圖片用 16:9 或 1:1，不拉伸

---

## 動畫 / 轉場

```
建議轉場: 淡入（Fade）或 推入（Push）
禁止: 旋轉、反彈、3D 翻轉等複雜效果
元素進場: 從下方 20px 淡入（如有動畫）
```

---

## Canva / Pitch 快速色票設定

```
主色 1: #FF5000
主色 2: #060E9F
輔色 1: #FFCE00
文字:   #1A1A1A
淺文:   #4B5563
背景:   #F7F9FC
深背景: #000000
```
