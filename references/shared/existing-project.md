# 套用到既有專案（改版，不是從零做）

> 品牌無關。讀這份的 skill：`ecoco-design`、`bianlijia-design`（見 `README.md`）。
> 下面的「品牌 token 檔」「品牌對比表」指各品牌 skill 自己的檔案，各 skill 的 SKILL.md 有寫對應位置。

既有系統（例如已上線的後台）要套品牌規範時，**不要整頁重寫**，照下面做：

1. **先盤點，不動手**：讀 `package.json` 確認框架與版本（React / Vue、Tailwind v3 或 v4、元件庫），找出現有的主題變數（CSS 變數、`tailwind.config`、theme 檔）與共用元件（Button、Card、Nav）。把盤點結果列給使用者看。
2. **只換 token**：把品牌色、字型堆疊、圓角、陰影對到品牌 token 檔，改在原本的主題變數或設定檔裡。**保留**原本的元件結構、檔案位置、props 與商業邏輯；不要換框架、不要換元件庫。
3. **分批改**：一次只改一批元件（例如先按鈕、再導覽、再列表），每批改完做三項檢查：
   - 對比（門檻見 `accessibility.md` 第 1 節；色組合實算值見品牌對比表）
   - 鍵盤焦點（Tab 走一遍，見 `accessibility.md` 第 2 節）
   - 響應式（見 `responsive-check.md`）
4. **衝突時**：既有元件的寫法和品牌 skill 衝突（例如原本 hover 用 scale），以品牌 skill 為準改掉，並在回報裡列出改了哪些既有行為。
5. 全部改完，照品牌 skill 的出稿檢查（含 `pre-ship-checklist.md` 共用項目）做最後檢查。
