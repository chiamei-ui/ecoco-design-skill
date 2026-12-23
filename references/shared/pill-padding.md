# 膠囊按鈕的圖示與文字留白（Pill Padding）

> 品牌無關。本檔不寫任何色碼；按鈕配色、焦點色、字級與對比限制寫在各品牌 skill 的元件檔。
> 讀這份的 skill：`ecoco-design`、`bianlijia-design`（見 `README.md`）。

**適用情境：** 只限兩端全圓的膠囊按鈕（`rounded-full`，圓角半徑 = 按鈕高的一半）。只要按鈕裡有圖示，或很在意文字離邊的距離，就要套這個公式。一般圓角按鈕（`rounded-lg` 等）不用。

**為什麼：** 膠囊的兩端是半圓，上下沒有邊。左右照方形按鈕留一樣的 padding 會出兩個問題：
1. 圖示不在半圓的圓心上，看起來偏 8–10px。
2. 半圓切掉了文字旁的角落，文字看起來比 padding 寫的更貼邊。

## 公式

H = 按鈕高、r = H / 2、icon = 圖示尺寸、px = 原本的左右留白：

| 位置 | 留白 | 說明 |
|---|---|---|
| 圖示側 | `(H − icon) / 2` | 圖示上下左右離邊一樣遠，落在半圓圓心上 |
| 文字側 | `px + r × (1 − π/4)` ≈ `px + r × 0.2146` | 把兩個圓角切掉的面積平均攤在按鈕高上，補回去 |

> 文字側的通式是 `r² × (1 − π/4) / R`（R = 按鈕高的一半），膠囊按鈕 r = R，化簡成 `r × (1 − π/4)`。分母是**半高**不是整個按鈕高，網路上的二手轉述有寫錯的。

**常用尺寸範例：**

| 按鈕高 | 圖示 | 原本左右留白 | 圖示側留白 | 文字側留白 |
|---|---|---|---|---|
| 40px（`h-10`） | 20px | 20px（`px-5`） | (40 − 20) / 2 = **10px** | 20 + 20 × 0.2146 = 24.29 ≈ **24px** |
| 48px（`h-12`） | 24px | 24px（`px-6`） | (48 − 24) / 2 = **12px** | 24 + 24 × 0.2146 = 29.15 ≈ **29px** |

純圖示的膠囊按鈕兩側都用圖示側公式，結果就是正圓。

## HTML 結構（必守）

圖示加 `class="icon"`，文字**一定要包在 `<span class="label">` 裡**。
CSS 的 `:first-child` / `:last-child` 只算元素、不算裸文字；文字沒包起來時，按鈕裡唯一的元素是圖示，它同時是 first-child 和 last-child，兩側都會套圖示側公式，文字側只剩 10px。

```html
<!-- 左圖示 -->
<button class="pill"><svg class="icon" aria-hidden="true">…</svg><span class="label">下載報告</span></button>
<!-- 右圖示 -->
<button class="pill"><span class="label">下一步</span><svg class="icon" aria-hidden="true">…</svg></button>
<!-- 純文字（兩側都套文字側公式） -->
<button class="pill"><span class="label">送出</span></button>
```

## CSS 寫法

`--focus` 是**必填**：由各品牌 skill 提供焦點色（本檔不寫色碼）：
- `ecoco-design`：值寫在 [`../components.md`](../components.md)「焦點、游標、減少動態」
- `bianlijia-design`：值寫在 [`../../../bianlijia-design/references/components.md`](../../../bianlijia-design/references/components.md)「焦點色」

深色或彩色底上改成白色。下面的 `var(--focus, currentColor)` 是保險：忘了設 `--focus` 時退回文字色，焦點框不會消失，但顏色不對，仍要補上品牌焦點色。

```css
.pill {
  --h: 40px;     /* 按鈕高 */
  --icon: 20px;  /* 圖示尺寸 */
  --px: 20px;    /* 原本的左右留白 */
  /* --focus: 必填，在品牌 skill 的樣式裡設成該品牌的焦點色 */
  display: inline-flex;
  align-items: center;
  gap: 8px;
  height: var(--h);
  padding-inline: var(--px);
  border-radius: 9999px;
  cursor: pointer;
}
/* 鍵盤焦點：膠囊外圍留 2px 底色再畫 2px 焦點色 */
.pill:focus-visible {
  outline: 2px solid var(--focus, currentColor);
  outline-offset: 2px;
}
/* 圖示側：讓圖示落在半圓圓心 */
.pill:has(> .icon:first-child) { padding-inline-start: calc((var(--h) - var(--icon)) / 2); }
.pill:has(> .icon:last-child)  { padding-inline-end:   calc((var(--h) - var(--icon)) / 2); }
/* 文字側：補回半圓切掉的寬度 r × (1 − π/4)，0.2146 = 1 − π/4 */
.pill > .label:first-child { margin-inline-start: calc(var(--h) / 2 * 0.2146); }
.pill > .label:last-child  { margin-inline-end:   calc(var(--h) / 2 * 0.2146); }
```

Tailwind 直接寫算好的數字，例如 40px 高、左側 20px 圖示：`h-10 pl-[10px] pr-6 gap-2 rounded-full cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[焦點色] focus-visible:ring-offset-2`。

焦點用 `outline` + `outline-offset`（或 Tailwind 的 `ring` + `ring-offset`）都會沿著 `border-radius` 畫成膠囊形，不會影響上面算好的留白。40px 高的膠囊通常是 `text-sm` / `text-base`，屬於一般文字，配色要達 4.5:1（見 `accessibility.md`；品牌檔另有規定時以品牌檔為準）。

**中文字要看畫面微調：** 日文字已知會比按鈕的垂直中線偏上；中文字有沒有同樣現象還沒驗證。做完要截圖實際看一次，偏了再用 `padding-top` 或 `line-height` 微調。

## 來源

- Diego Haz（Ariakit 作者）原文（公式在影片裡）：https://x.com/diegohaz/status/2126399656791822658
- Ariakit 實作（公式與註解以這份程式為準）：https://github.com/ariakit/ariakit/blob/a456444ebfca400daee2e4d5a0a27c3e773cf0f0/packages/ariakit-ui/src/styles/slot-frame.css#L190-L202 ，相關 PR：https://github.com/ariakit/ariakit/pull/8601
- 起因（hiromi maeo 影片的中文轉述）：https://www.threads.com/@bing_sunzhi/post/DhJrt7wTUNA
