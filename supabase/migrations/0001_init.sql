-- 0001_init.sql — skema awal RuangBelajar AI (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.documents (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  title text not null, storage_path text, summary text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists documents_owner_idx
  on public.documents (owner_id, created_at desc);

create table if not exists public.flashcards (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  document_id uuid references public.documents(id) on delete cascade, front text not null, back text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists flashcards_owner_idx
  on public.flashcards (owner_id, created_at desc);

create table if not exists public.quiz_questions (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  document_id uuid references public.documents(id) on delete cascade, question text not null, answer text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists quiz_questions_owner_idx
  on public.quiz_questions (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.documents enable row level security;

create policy "documents owner select" on public.documents
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "documents owner insert" on public.documents
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "documents owner update" on public.documents
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "documents owner delete" on public.documents
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.flashcards enable row level security;

create policy "flashcards owner select" on public.flashcards
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "flashcards owner insert" on public.flashcards
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "flashcards owner update" on public.flashcards
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "flashcards owner delete" on public.flashcards
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.quiz_questions enable row level security;

create policy "quiz_questions owner select" on public.quiz_questions
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "quiz_questions owner insert" on public.quiz_questions
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "quiz_questions owner update" on public.quiz_questions
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "quiz_questions owner delete" on public.quiz_questions
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
