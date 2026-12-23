# 可用性共用規則：對比、焦點、游標、減少動態

> 品牌無關。本檔不寫任何色碼；各品牌「哪個顏色當焦點色」「哪些色組合對比不足」寫在各品牌 skill 的色彩檔。
> 讀這份的 skill：`ecoco-design`、`bianlijia-design`（見 `README.md`）。

---

## 1. 文字對比（WCAG 2）

### 門檻

| 對象 | 最低對比 |
|---|---|
| 一般文字 | **4.5:1** |
| 大字：≥ 24px，或 ≥ 18.67px（14pt）粗體 | **3:1** |
| 非文字元素：焦點框、圖示、輸入框外框、圖表線 | **3:1**（對相鄰底色） |

- Tailwind 對照：`text-xl`（20px）以上 + `font-bold` 才算大字；`text-lg` 是 18px，粗體也差一點不夠，不能當大字。
- 達不到門檻時的處理順序：換深色字 → 換底色 → 放大到大字。不要靠「看起來還好」放行。
- 品牌檔另有規定時以品牌檔為準（例如品牌明文指定某個底色一律配某個字色）；品牌檔沒寫的組合仍照本節門檻。

### 計算方式（寫進文件的數字一律實算）

1. 色碼轉 0–1：`c = 值 / 255`
2. 線性化：`c ≤ 0.03928` 時 `c / 12.92`，否則 `((c + 0.055) / 1.055) ^ 2.4`
3. 相對亮度：`L = 0.2126 R + 0.7152 G + 0.0722 B`
4. 對比：`(L亮 + 0.05) / (L暗 + 0.05)`，取小數兩位
5. 半透明底色（例如 `bg-色/10`）：先和它實際疊在上面的底色混色（`混色 = 前景 × α + 底 × (1 − α)`），再算。

```python
def L(h):
    h = h.lstrip('#'); c = [int(h[i:i+2], 16) / 255 for i in (0, 2, 4)]
    c = [x / 12.92 if x <= 0.03928 else ((x + 0.055) / 1.055) ** 2.4 for x in c]
    return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]
def ratio(a, b):
    x, y = sorted([L(a), L(b)], reverse=True); return round((x + 0.05) / (y + 0.05), 2)
```

---

## 2. 鍵盤焦點

- **只用 `focus-visible`**（鍵盤操作才出現，滑鼠點擊按鈕不會出框）。
  寫了 `outline-none` 就**一定**要有替代的焦點樣式，例如 `focus-visible:ring-2 focus-visible:ring-[焦點色] focus-visible:ring-offset-2`。
- **`ring-offset-2`**：在元件和焦點框之間留一圈底色，所以元件本身和焦點框同色時也看得出來。
- **深色或彩色底上**：焦點框改白色，offset 色改成該區底色（`focus-visible:ring-white focus-visible:ring-offset-[該區底色]`）。
- **貼齊容器邊緣的項目**（側欄項目、列表列）：用 `ring-inset` 把焦點框畫在項目內側，不會被容器裁掉。
- **輸入框**：input 本身不畫框時，焦點畫在外框容器上（`focus-within:ring-*`）。文字輸入框用滑鼠點擊時瀏覽器也會觸發 `focus-visible`，所以滑鼠與鍵盤都看得到。
- 焦點框顏色對相鄰底色要 ≥ 3:1（第 1 節）。
- 膠囊或圓角元件：`outline` + `outline-offset`、或 `ring` + `ring-offset` 都會沿著 `border-radius` 畫，不影響內距。
- 檢查方式：用 Tab 從頁首走到頁尾，每個可點元素都看得到焦點框，順序符合視覺順序。

---

## 3. 游標

- 按鈕、可點卡片、可點列表列：`cursor-pointer`。Tailwind v4 起 `<button>` 預設不是手指游標，一律寫明。
- 停用狀態：`cursor-not-allowed`（不能按）或 `cursor-default`（已完成、純展示）。

---

## 4. 動態與減少動態

- 動畫時長 150–250ms，只用在狀態回饋（hover、展開、切換）。
- 卡片與列表 hover 不用 `scale`（列表會抖動、文字會糊），改用陰影加深或上移 2px。
- 所有 transition / transform / animate 都要有 `motion-reduce:` 版本：

```
transition-*         → motion-reduce:transition-none
hover:-translate-y-* → motion-reduce:hover:translate-y-0
animate-pulse        → motion-reduce:animate-none
animate-spin         → motion-reduce:animate-[spin_1.5s_linear_infinite]（放慢，不停）
```

spinner 是「還在載入」的唯一訊號，不能完全停；減少動態時放慢即可。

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
