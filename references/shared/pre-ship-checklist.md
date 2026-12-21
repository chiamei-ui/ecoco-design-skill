# 出稿檢查：共用項目

> 品牌無關。讀這份的 skill：`ecoco-design`、`bianlijia-design`（見 `README.md`）。
> 每個品牌 skill 的 SKILL.md 另有品牌專屬項目（色彩面積、主按鈕色、Logo 版本等），兩份都要勾。

- [ ] **文字對比**：一般文字 ≥ 4.5:1，大字（≥ 24px，或 ≥ 18.67px 粗體）≥ 3:1，焦點框與圖示 ≥ 3:1。數字照 `accessibility.md` 第 1 節的公式實算，不靠目測。
- [ ] **鍵盤焦點**：用 Tab 走一遍，每個可點元素都看得到焦點框（`focus-visible:ring-*`）；寫了 `outline-none` 就一定要有替代的 ring（`accessibility.md` 第 2 節）。
- [ ] **四種寬度**（網頁類 surface）：375 / 768 / 1024 / 1440px 各截一張圖，沒有跑版、橫向捲動或文字被截斷（`responsive-check.md`）。
- [ ] **游標**：按鈕、可點卡片、可點列表列都有 `cursor-pointer`；停用狀態用 `cursor-not-allowed` 或 `cursor-default`（`accessibility.md` 第 3 節）。
- [ ] **減少動態**：有 transition / transform / animate 的元素都加了 `motion-reduce:` 版本（`accessibility.md` 第 4 節）。
- [ ] **Hover 回饋**：可點元素 hover 有視覺回饋（顏色、陰影、上移 2px，至少一種）；列表與卡片不用 scale。
- [ ] **膠囊按鈕留白**：有圖示的膠囊按鈕，圖示側與文字側留白照 `pill-padding.md` 的公式算，不是左右等寬；文字包在 `.label` 裡。
- [ ] **瞇眼測試**：把截圖縮小或瞇眼看，第一眼落在最重要的那一個元素。
- [ ] **灰階測試**：拿掉所有顏色（灰階看）時，資訊層次還清楚；層次要靠字重、大小、留白建立，不是靠顏色硬撐。
- [ ] 能截圖就截圖自己看一次，不要只看程式碼判斷。
