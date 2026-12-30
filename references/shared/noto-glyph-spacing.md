# Noto 上下留白不對稱的處理

> 品牌無關。讀這份的 skill：`ecoco-design`、`bianlijia-design`（見 `README.md`）。
> 適用所有用 Noto Sans TC／Noto Sans CJK TC 排的東西：網頁、App、機台、圖卡、簡報、印刷。

**為什麼：** Noto 字型檔在字的上方預留的空間比下方大。用文字框的邊界置中或量距離，字會偏下約字級的 5%，間距也會上方看起來比下方大。

**原則：置中與量距離，都看「大寫字母頂端到基線」這段字形範圍，不看文字框邊界。** 中文字也用同一個範圍。

**判斷方法：** 看起來上下間距不等時，先檢查是不是沒裁切留白，再去改間距數字。

---

## 1. 矩形內垂直置中

適用按鈕、標籤、色塊、倒數框。以「大寫字母頂端到基線」的範圍在矩形內垂直置中。

沒處理時，字會偏下多少（Windows Chromium 實測；Mac、iPhone 推算約小一半）：

| 元件 | 偏下 | 處理 |
|---|---|---|
| 40px 倒數框 | 約 2px | 要處理 |
| 24px 色塊標題 | 約 1px | 要處理 |
| 16px 按鈕 | 約 1px | 要處理 |
| 12px 以下小標籤 | 約半像素 | 可不處理 |

## 2. 多行文字與圖文間距

適用標題與內文之間、行與行之間、圖片或圖示與文字之間。

- 間距從字形範圍量起：上一段文字的**基線**，量到下一段文字的**大寫頂端**；圖在上時量到文字的大寫頂端，圖在下時從文字的基線量起。
- 要看起來一樣的間距，用這個方法量出來的數字就要一樣。
- 先裁切留白，再設間距。原本用文字框量的稿子，裁切後間距會變小，要重新調整，不能沿用舊數字。
- 同一段文字內的行距照常用行高控制，每行基線到基線的距離固定。裁切只去掉第一行上方與最後一行下方的留白，不會改變行距。

## 3. 給設計

| 工具 | 矩形內置中 | 多行與圖文間距 |
|---|---|---|
| Figma | 文字圖層開「Vertical trim」（Cap height to baseline），上下內距相等 | 每個文字圖層都先開「Vertical trim」，再用 Auto layout 的間距設距離 |
| Illustrator | 置中對齊時開「對齊字符邊界」 | 開「對齊字符邊界」後再對齊、均分與量距離 |

- Figma Dev Mode 輸出的 `leading-trim` 是舊寫法，工程請改用 `text-box`。
- Illustrator 的字符邊界是每個字的實際外框，中文字會比大寫字母略高、略低。同一組間距用同一種量法，不要混用。

## 4. 給工程

**網頁：** 矩形用固定高度加垂直置中；間距用 `gap` 或 `margin`。兩種情況都要在**直接包住文字的那一層**加 `text-box`。

```html
<button class="btn"><span class="label">立即兌換</span></button>

<div class="stack">
  <img src="…" alt="…">
  <h2 class="trim">標題</h2>
  <p class="trim">內文</p>
</div>
```

```css
.label, .trim { text-box: trim-both cap alphabetic; }

/* 矩形：固定高度＋垂直置中，不設上下內距 */
.btn { display: inline-flex; align-items: center; justify-content: center; height: 48px; padding-inline: 24px; }

/* 圖文與多段文字：裁切後用 gap 控制 */
.stack { display: flex; flex-direction: column; gap: 24px; }
```

- 支援 Chrome／Edge 133+、Safari 18.2+、Firefox 154+。不支援時只退回沒裁切的樣子（16px 按鈕偏下約 1px），不會壞版。
- 不要用「只靠上下內距、不設高度」的寫法：裁切後文字變矮，按鈕會跟著變矮，支援與不支援的瀏覽器高度也會不同。
- `text-box` 加在 `display: flex` 的外層沒有作用，文字要另外包一層。
- 加了 `text-box` 的那一層不要同時設 `overflow: hidden`（含單行截斷的 `truncate`），中文字的上下緣會被切掉；需要截斷的文字就不裁切。

**Android（Compose）：** 關掉 `includeFontPadding`，並用 `LineHeightStyle` 設定置中與裁切。
**iOS：** 用 `baselineOffset` 微調。
**兩者共同：** 仍偏下時用內距補正，數值依實機量測。間距同樣從大寫頂端與基線量起。
