# 共用設計細節（品牌無關）

> **這個資料夾只放品牌無關的規則，不准出現任何品牌色碼。**
> 品牌色、元件配色、Logo、語氣等品牌規則，一律寫在各品牌 skill 自己的檔案裡；
> 這裡要舉例時寫「品牌主色」「焦點色」「頁面底色」這類角色名稱，不寫色碼。

## 誰會讀這裡

| Skill | 入口 | 怎麼引用 |
|---|---|---|
| `ecoco-design`（ECOCO） | `SKILL.md` | `references/shared/...` |
| `bianlijia-design`（台塑便利家） | [`../../../bianlijia-design/SKILL.md`](../../../bianlijia-design/SKILL.md)（兩個 skill 並排放在同一層） | 從它的 SKILL.md 寫 `../ecoco-design/references/shared/...` |

**改這裡的任何一個檔，上面兩個 skill 會同時生效。** 改之前確認兩個品牌都適用；
只適用一個品牌的規則，寫回該品牌自己的 skill。

## 檔案

| 檔案 | 內容 |
|---|---|
| `accessibility.md` | 文字對比門檻與計算方式、鍵盤焦點、游標、減少動態 |
| `pill-padding.md` | 膠囊按鈕的圖示與文字留白公式、HTML 結構、CSS |
| `noto-glyph-spacing.md` | Noto 上下留白不對稱：矩形內垂直置中、多行與圖文間距的量法，設計與工程做法 |
| `responsive-check.md` | 出稿前的四種寬度檢查 |
| `existing-project.md` | 把品牌規範套到既有專案的流程 |
| `attention-hierarchy.md` | 注意力上限（每個畫面重點最多 3 個）、資訊三層、照工作流排版，以及各 surface 的應用 |
| `ui-restraint.md` | 少框少粗字、裝飾克制、圖示素材來源、引導提示不動既有元件、遮罩引導排版、間距圓角與選中狀態一致、照草稿製作、避免 AI 味 |
| `social-design.md` | 社群與行銷圖：節慶姊妹版、教學圖用真實畫面、輪播、角色位置、照片不壓字、功能型入口選簡約版、主圖加字整組置中、字組要有主角 |
| `pre-ship-checklist.md` | 出稿檢查的共用項目（各品牌 skill 另有品牌專屬項目） |

## 維護規則

1. 新增或修改前，先確認內容與品牌無關；寫完用下面指令確認沒有色碼：
   `grep -nE '#[0-9A-Fa-f]{3,8}\b' references/shared/*.md` 應該沒有輸出。
2. 各品牌 skill 只引用、不複製這裡的內容，避免兩份規則走樣。
3. 品牌 skill 需要補「本品牌的值」（例如焦點色用哪個、哪些色組合對比不足），寫在品牌自己的檔案，並連回這裡的規則。
