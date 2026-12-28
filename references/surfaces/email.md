# ECOCO Surface: 電子報 / Email

> 適用於：EDM、Newsletter、Transaction Email、通知信

---

## 核心限制

Email 的技術環境最受限：
- 無法用 CSS Grid / Flexbox（多數 email client 不支援）
- 必須用 `<table>` 做版面
- 無法用 web font（Noto Sans TC 不會載入，改用 fallback）
- 圖片可能被封鎖，文字必須獨立可讀
- 寬度固定，不能用 JavaScript

---

## 版面規格

```
最大寬度:   600px（居中顯示）
背景:        #F7F9FC（頁面底色）
內容區背景: #FFFFFF（白色 content block）
手機: 自動縮放至全寬（responsive email）
```

---

## 字型（Email Fallback）

Email 無法載入 Google Fonts，使用系統字型：

```css
font-family: "PingFang TC", "Microsoft JhengHei", "Heiti TC", Arial, sans-serif;
```

**字重使用（用 `<b>` 或 `font-weight: 700/900` inline style）：**
```
標題: font-weight: 900 + font-size: 24–32px
副標: font-weight: 700 + font-size: 16–20px
內文: font-weight: 500 + font-size: 15–16px，line-height: 1.7
```

---

## 色彩使用（和 web 相同，但需 inline style）

```
頁面背景:   background-color: #F7F9FC
內容區:     background-color: #FFFFFF
主標題色:   color: #1A1A1A
說明文字:   color: #4B5563
淡文字:     color: #6B7280
CTA 按鈕:   background-color: #FF5000; color: #FFFFFF; font-size: 20px; font-weight: 700（橘底一律白字，不分字級；品牌決定）
次要按鈕:   background-color: #060E9F; color: #FFFFFF
邊框分隔:   border-top: 1px solid #E5E7EB
```

---

## Email 結構

```html
<!-- 完整 email 架構 -->
<body style="background-color: #F7F9FC; margin: 0; padding: 0;">
  <table width="100%" cellpadding="0" cellspacing="0">
    <tr>
      <td align="center" style="padding: 20px 0;">

        <!-- Email container -->
        <table width="600" cellpadding="0" cellspacing="0" style="background-color: #FFFFFF; border-radius: 12px; overflow: hidden;">

          <!-- Header -->
          <tr>
            <td style="background-color: #000000; padding: 24px 40px;">
              <!-- Logo -->
            </td>
          </tr>

          <!-- Hero（如果有） -->
          <tr>
            <td>
              <img src="hero.jpg" width="600" style="display: block;" />
            </td>
          </tr>

          <!-- Content -->
          <tr>
            <td style="padding: 40px;">
              <!-- 標題 -->
              <!-- 內文 -->
              <!-- CTA 按鈕 -->
            </td>
          </tr>

          <!-- Divider -->
          <tr>
            <td style="padding: 0 40px;">
              <div style="border-top: 1px solid #E5E7EB;"></div>
            </td>
          </tr>

          <!-- Footer -->
          <tr>
            <td style="padding: 24px 40px; background-color: #F7F9FC;">
              <!-- 退訂連結、地址 -->
            </td>
          </tr>

        </table>

      </td>
    </tr>
  </table>
</body>
```

---

## CTA 按鈕（Email）

```html
<!-- 橘色 CTA（唯一主要行動） -->
<table cellpadding="0" cellspacing="0">
  <tr>
    <td style="background-color: #FF5000; border-radius: 24px; padding: 14px 28px;">
      <a href="..." style="color: #FFFFFF; font-weight: 700; font-size: 20px; text-decoration: none; display: inline-block;">
        立即查看
      </a>
    </td>
  </tr>
</table>
```

---

## Email 類型模板

### 歡迎信（Welcome）
```
Header: 黑底 + 雙色版 logo（assets/logo/duo/ecoco-logo-duo-dark.png；不加白色底板）
Hero: 品牌圖（600px 寬）
內容: 歡迎標題 + 2–3 段介紹 + 主 CTA
Footer: 說明信件原因 + 退訂
```

### 通知信（Notification）
```
Header: 白底 logo + 橘色細線分隔
內容: 圖示 + 標題 + 說明 + CTA
無 Hero，版面簡潔
```

### 電子報（Newsletter）
```
Header: 黑底 + 雙色版 logo + 期數
Section 1: 主推內容（圖 + 標題 + 說明）
Section 2: 次推內容列表（3–4 項）
Section 3: 活動 / CTA 區塊（橘色底）
Footer: 標準
```

---

## 禁止在 Email 中

- 不要用 CSS Grid 或 Flexbox 做版面（用 `<table>`）
- 不要用 web font（會 fallback 到不可預期的字型）
- 不要在一封信中放超過 2 個 CTA 按鈕
- 不要用圖片取代文字當 CTA（圖片可能被封鎖）
- 不要讓重要訊息只在圖片上（必須有 alt text）
