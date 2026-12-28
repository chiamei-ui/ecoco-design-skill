# ECOCO Surface: Web / Web App / 後台系統

> 適用於：網站、Web App、後台管理系統、資源平台、Dashboard

---

## 基本規格

```
實作工具: React + Tailwind CSS（**新專案**預設；改既有專案時沿用該專案原本的框架與元件庫，流程見 `references/prompting.md`「套用到既有專案」與 `references/shared/existing-project.md`）
字型載入: Google Fonts — Inter + Noto Sans TC (weights: 400, 500, 600, 700, 900)，寫法見 `references/brand-core.md`「載入方式」
Icon:     React 專案用 lucide-react；單檔 HTML 用 lucide 的 inline SVG（stroke-width 1.75）
頁面背景: bg-[#F7F9FC]
```

---

## 響應式規則

```
sm:  640px  → 卡片 2 欄、sidebar 全寬
md:  768px  → sidebar 固定 420px、Hero 字型放大
lg:  1024px → 卡片 3 欄、完整導覽顯示
xl:  1280px → 卡片 4 欄
```

**Mobile 特別規則：**
- 資源庫頂端列的搜尋框收成 40px 圓形按鈕，點了開搜尋彈窗（見 `components.md`「Input / Search Bar」）
- Sidebar 在 mobile 全螢幕（`w-full`），md 以上固定 420px
- 格式篩選按鈕放不下就換行（`flex flex-wrap gap-2`），不做橫向滑動（`references/shared/ui-restraint.md` 第 6 節）
- Hero 文字 mobile `text-5xl`，desktop `md:text-6xl`

**出稿前的四種寬度檢查：** 375 / 768 / 1024 / 1440px 各截一張圖，檢查項目（橫向捲動、文字截斷、按鈕擠成兩行、表格爆出容器、寬表格在手機要改成卡片、不可左右滑）見 `references/shared/responsive-check.md`。

---

## HTML 模板結構

```html
<html lang="zh-Hant">
<head>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;900&family=Noto+Sans+TC:wght@400;500;600;700;900&display=swap" rel="stylesheet">
</head>
<body class="bg-[#F7F9FC] font-['Inter','Noto_Sans_TC',system-ui,sans-serif] text-[#1A1A1A]">
  <!-- Header -->
  <header class="sticky top-0 z-50 bg-white shadow-sm border-b border-[#E5E7EB] h-16">...</header>

  <!-- Main content -->
  <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">...</main>
</body>
</html>
```

---

## 頁面類型參考

### 資源目錄頁（Resource Listing）
```
結構: Header（含搜尋框）→ Filter Bar → Card Grid
Grid: grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4
Search: 頂端列淺灰底搜尋框，無粗框、不用橘色（見 components.md「Input / Search Bar」）
```

### Dashboard 頁
```
結構: Header → Sidebar（左）→ Main Content（右）
Sidebar 寬度: w-60（固定），無 overlay；有 icon rail 時 rail 為 w-16
Sidebar 樣式: 見 components.md「Navigation Sidebar」——白底細邊框，禁止整條品牌藍
數字指標: text-3xl font-bold text-[#1A1A1A]（只有異常 / 需行動的數字才上色）
圖表輔色: #8EB9C9（Analytics variant 時用 #060E9F 主導）
```

### 詳細頁 / 內容頁
```
結構: Header → Breadcrumb → Content + Sidebar（右側）
最大寬度: max-w-4xl（內容區），sidebar 固定 320px
段落: text-base font-medium leading-loose text-[#1A1A1A]
```

### 表單頁
```
結構: Header → Form Card（居中）
Form Card 寬度: max-w-xl mx-auto
背景: bg-white rounded-2xl shadow-[0_10px_40px_-10px_rgba(0,0,0,0.12)] p-8
Submit: bg-[#FF5000]（唯一橘色 CTA）
Cancel: ghost button
```

---

## Tailwind Config（Web）

```js
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Inter"', '"Noto Sans TC"', 'system-ui', 'sans-serif'],
      },
      colors: {
        ecoco: {
          orange:   '#FF5000',
          blue:     '#060E9F',
          yellow:   '#FFCE00',
          'lt-blue':'#8EB9C9',
          beige:    '#FAE0B8',
          cyan:     '#0076A9',
        }
      }
    }
  }
}
```

---

## Surface-Specific Anti-Patterns

- 不要在 Web App 中使用 `max-w-[60ch]` 限制內容欄寬（這是 document 規則，不適用 web app）
- 不要省略 `sticky top-0` 在 header（使用者在滾動時需要固定導覽）
- 不要在 Dashboard 的數字用 `font-medium`，用 `font-bold` 以上才有力道
- 不要把品牌藍鋪滿側欄、icon rail、header；不要讓列表標題整片藍色（見 `taste.md`）
- 做完先截圖、瞇眼看一次：第一眼若是一大片品牌色，就回頭降面積
