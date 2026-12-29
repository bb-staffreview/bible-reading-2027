# 福氣教會 2027 一起讀經「小樹長大」

手機優先的繁中讀經打卡網站。讀一章，為小樹澆一次水。

- `index.html` — 會員端（報名、打卡、月曆、我的樹、小隊、樹林）
- `admin.html` — 一覽表後台（總覽／各照看區・區長一覽表、匯出 CSV、管理調整）
- `config.js` — Supabase 連線與後台密碼
- `db/schema.sql` — 一次性建立資料表（貼到 Supabase SQL Editor 執行）
- `build.py` — 把照片內嵌成單一離線檔 `index-standalone.html`（可丟 LINE）

架構：福氣教會 → 類別(成人/DJ・社青) → 照看區 → 區 → 小組。
資料：115 年深度牧養（成人 22 區 171 組、DJ・社青 12 區 72 組）。
