-- =====================================================================
-- 福氣教會 2027 一起讀經 — 資料表
-- 一次性設定：整份貼到 Supabase → SQL Editor → Run 即可。
-- 共用專案：iyvqejftdkruanxeuxsb（與同工評比、指揮中心同一個 Supabase）。
-- 只建立 br_ 開頭的表，不影響既有資料。
-- =====================================================================

create table if not exists br_members (
  id         text primary key,
  cat        text,              -- 類別：adult / dj
  zone       text,              -- 照看區（牧區）
  dist       text,              -- 區（小區）
  grp        text,              -- 小組
  name       text,              -- 成員名字
  team       text,              -- 小隊名（可空）
  joined     text,              -- 報名日 YYYY-MM-DD
  done       jsonb default '[]'::jsonb,  -- 已讀章節索引陣列
  updated_at timestamptz default now()
);

create index if not exists br_members_scope on br_members (cat, zone, dist, grp);

-- 讓前端（anon 公開金鑰）可讀寫。這是無登入的打卡工具，
-- 保護來自「只有知道網址的人會用」＋資料本身為教會內部低敏感度資料。
alter table br_members enable row level security;

drop policy if exists br_read   on br_members;
drop policy if exists br_insert on br_members;
drop policy if exists br_update on br_members;
drop policy if exists br_delete on br_members;

create policy br_read   on br_members for select using (true);
create policy br_insert on br_members for insert with check (true);
create policy br_update on br_members for update using (true) with check (true);
create policy br_delete on br_members for delete using (true);

-- 完成。回前端網站報名、打卡，資料就會進這張表。
