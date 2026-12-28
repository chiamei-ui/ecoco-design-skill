# ECOCO Surface: 文件 / 技術規格 / Report

> 適用於：技術文件、白皮書、年度報告、規格書、Notion 頁面、Markdown 文件

---

## 核心原則

文件的第一目標是**可讀性**：
- 閱讀距離近（桌面、書面）
- 內容多，需要良好資訊層次
- 長時間閱讀，減少視覺疲勞
- 可列印性（若為 PDF / 白皮書）

---

## 版面規格

```
列印 / PDF:   A4 或 Letter，邊距 25mm 四邊
數位閱讀:     最大內容欄寬 720px，兩側留白
Notion / MD:  依平台預設，強調一致的 heading 層次
```

---

## 字型規格

```
標題 H1:  Inter + Noto Sans TC 900，28–36px，tracking-tight
標題 H2:  Inter + Noto Sans TC 700，20–24px
標題 H3:  Inter + Noto Sans TC 700，16–18px
內文:     Inter + Noto Sans TC 500，15–16px，line-height 1.8（比 web 更寬）
程式碼:   等寬字型（Fira Code / Consolas）14px
引用:     Inter + Noto Sans TC 500 italic，15px，帶左邊框
```

---

## 顏色規則

```
主背景:      #FFFFFF（文件用純白，非 #F7F9FC）
內文:        #1A1A1A
次文字:      #4B5563
標題:        #1A1A1A
強調色連結:  #060E9F（藍色，沉穩感）
CTA / 注意: #FF5000（橘色，用於警示框或重要 callout）
邊框:        #E5E7EB
Code block:  bg-[#F7F9FC]
```

**文件特別規則：**
- 背景改用純白 `#FFFFFF`（文件可讀性優先）
- 橘色主要用於警示框、重要提示，不是主 CTA
- 藍色 `#060E9F` 用於所有內文超連結

---

## 資訊層次元素

### Callout 框（重要提示）
```
資訊（Info）:  bg-blue-50, border-l-4 border-[#060E9F], text-[#060E9F]
警示（Note）:  bg-orange-50, border-l-4 border-[#FF5000], text-[#1A1A1A]（橘字在 orange-50 上只有 3.09:1）
危險（Warn）:  bg-red-50, border-l-4 border-red-600, text-red-700（red-600 在 red-50 上只有 4.41:1）
成功（Done）:  bg-green-50, border-l-4 border-green-700, text-green-700
```

### 表格
```
Table header: bg-[#F7F9FC], text-[10px] font-bold uppercase tracking-widest text-[#6B7280]
Table row:    border-b border-[#E5E7EB], text-sm text-[#1A1A1A]
手機閱讀:     寬表格改成卡片，不可左右滑（見 references/shared/responsive-check.md）
```

### Code Block
```
背景: bg-[#F7F9FC] border border-[#E5E7EB] rounded-xl
字型: font-mono text-sm text-[#4B5563] leading-relaxed
padding: p-4
```

### 引用
```
border-l-4 border-[#E5E7EB] pl-4 italic text-[#4B5563]
```

---

## 文件章節結構

```
封面頁（白皮書 / 年報）:
  - 黑色全頁底色
  - 白色主標題（font-black 48px）
  - 橘色副線條或小 badge
  - Logo + 年份（右下角）

目錄頁:
  - 白色底
  - 章節列表 + 頁碼對齊（點線連接）
  - 章節標題橘色序號（1. 2. 3.）

內文頁:
  - 白色底
  - 頁首：系統名稱（左）+ 頁碼（右），淺灰細線下方
  - 頁尾：文件標題（左）+ 版本 / 日期（右）

結語 / 附錄:
  - 深色背景（#1A1A1A）
  - 白色大標題 + 聯絡資訊
```

---

## Markdown / Notion 特別指引

**Heading 使用規則：**
```
# H1：文件標題（每份文件只用一次）
## H2：主要章節
### H3：子章節
#### H4：細項（慎用，避免層次過深）
```

**格式化慣例：**
- `**粗體**`：術語、關鍵詞（對應 font-bold）
- `*斜體*`：引用、補充說明
- `` `code` ``：所有技術名稱、函數、指令
- 條列：最多 2 層縮排，超過改用子章節

**禁止在 Markdown 中：**
- 不要用 HTML 顏色或 inline style（破壞可攜性）
- 不要用超過 2 層無序列表
