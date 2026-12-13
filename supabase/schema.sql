-- НИШ · БИЛ дайындық платформасы: оқушы нәтижелеріне арналған Supabase кестесі.
-- AI-Зертхананың `submissions` кестесінен БӨЛЕК, араласпайды.
-- Supabase → SQL Editor → осы файлдың мазмұнын қойып, Run басыңыз.
-- Бұрынғы кестелерге (submissions) тиіспейді.

create table if not exists public.nis_bil_results (
  id            text primary key,          -- жазбаның ID-і (қайта жіберілгенде қайталанбайды)
  created_at    timestamptz not null default now(),
  sent_at       timestamptz,               -- оқушы құрылғысындағы уақыт
  student_id    text,                      -- құрылғының тұрақты белгісі (бір оқушының жазбаларын топтау үшін)
  student_name  text,                      -- аты-жөні
  student_class text,                      -- сыныбы
  exam          text,                      -- НИШ | БИЛ
  kind          text,                      -- profile | test | ubs | day
  stream        text,                      -- kz | ru (тест үшін)
  subject       text,                      -- пән атауы (тест үшін)
  title         text,                      -- қысқа сипаттама
  correct       int,                       -- дұрыс жауап саны (тест)
  total         int,                       -- сұрақ саны (тест)
  percent       int,                       -- пайыз (тест) / орташа пайыз (ҮБС)
  result_date   text,                      -- ҮБС немесе мақсат күні (YYYY-MM-DD)
  streak        int,                       -- серия (күн)
  details       text,                      -- мәтіндік толық есеп
  payload       jsonb                      -- барлық дерек (JSON)
);

-- Қауіпсіздік: оқушылар (anon) тек жаңа жазба ҚОСА алады,
-- ешкімнің нәтижесін оқи да, өзгерте де алмайды.
-- Мұғалім барлық нәтижені Table Editor → nis_bil_results бөлімінен көреді.
alter table public.nis_bil_results enable row level security;

drop policy if exists "nis_bil_insert" on public.nis_bil_results;
create policy "nis_bil_insert" on public.nis_bil_results
  for insert to anon with check (true);

grant insert on public.nis_bil_results to anon;

create index if not exists nis_bil_results_created_idx on public.nis_bil_results (created_at desc);
