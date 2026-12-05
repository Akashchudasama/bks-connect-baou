-- ============================================================================
-- BKS Connect (BAOU) — Supabase PostgreSQL Schema, RLS Policies & Storage
-- ============================================================================

-- 1. Create Curriculum Items Table
create table if not exists public.curriculum_items (
  id uuid default gen_random_uuid() primary key,
  type text not null check (type in ('text', 'image', 'video', 'audio', 'preview')),
  unit text not null,
  title text not null,
  "desc" text not null,
  url text default '',
  body text default '',
  created_at timestamptz default now()
);

-- 2. Create Department Proposals Table
create table if not exists public.proposals (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  category text not null,
  phase text not null default 'Phase I',
  status text not null default 'BAOU BKS Initiative',
  "desc" text not null,
  created_at timestamptz default now()
);

-- 3. Enable Row Level Security (RLS)
alter table public.curriculum_items enable row level security;
alter table public.proposals enable row level security;

-- Public Read Policies
create policy "Public read curriculum_items"
  on public.curriculum_items for select
  using (true);

create policy "Public read proposals"
  on public.proposals for select
  using (true);

-- Admin Write Policies
create policy "Admin insert curriculum_items"
  on public.curriculum_items for insert
  with check (true);

create policy "Admin update curriculum_items"
  on public.curriculum_items for update
  using (true);

create policy "Admin delete curriculum_items"
  on public.curriculum_items for delete
  using (true);

create policy "Admin insert proposals"
  on public.proposals for insert
  with check (true);

create policy "Admin update proposals"
  on public.proposals for update
  using (true);

create policy "Admin delete proposals"
  on public.proposals for delete
  using (true);

-- 4. Create Public Storage Bucket ('bks-media') for Photos & Audio Files
insert into storage.buckets (id, name, public)
values ('bks-media', 'bks-media', true)
on conflict (id) do nothing;

create policy "Public read bks-media"
  on storage.objects for select
  using (bucket_id = 'bks-media');

create policy "Public upload bks-media"
  on storage.objects for insert
  with check (bucket_id = 'bks-media');

create policy "Public delete bks-media"
  on storage.objects for delete
  using (bucket_id = 'bks-media');

-- 5. Seed Initial 10 Department Proposals
insert into public.proposals (title, category, phase, status, "desc") values
  ('Digital Manuscript & Rare Grantha Repository', 'Digital Archive', 'Phase I', 'BAOU BKS Initiative', 'High-resolution digitization, OCR indexing, and bilingual (Gujarati/Hindi/English) translation portal for regional manuscripts.'),
  ('National IKS Research Grant & Fellowship Cell', 'Research Grant', 'Phase II', 'BAOU BKS Initiative', 'Seed funding and mentorship framework for faculty and doctoral scholars researching Indian metallurgy, ecology, and mathematics.'),
  ('UGC-Approved Faculty Development Programs (FDP)', 'Conference / FDP', 'Phase I', 'BAOU BKS Initiative', 'Structured online & hybrid orientation workshops equipping college educators across Gujarat to teach IKS multidisciplinary courses.'),
  ('BKS Virtual Reality Heritage & Stepwell Labs', 'Academic Program', 'Phase III', 'BAOU BKS Initiative', 'Interactive 3D virtual walkthroughs of Rani ki Vav, Modhera Sun Temple, and ancient Indian astronomical instruments.'),
  ('Community Ethnobotany & Traditional Wisdom Survey', 'Research Grant', 'Phase II', 'BAOU BKS Initiative', 'Collaborative field documentation initiative involving BAOU regional centers to record indigenous agricultural and wellness practices.'),
  ('Custom Departmental Expansion Modules', 'Academic Program', 'Departmental Initiative', 'BAOU BKS Initiative', 'Dedicated architecture framework for specialized BKS departmental initiatives, MOUs, and academic collaborations.'),
  ('BKS Faculty & Teachers Pedagogical Toolkit', 'Teachers Toolkit', 'Phase I', 'BAOU BKS Initiative', 'Curated lesson plans, reference glossaries, assessment rubrics, and teaching aids for BKS educators across BAOU study centers.'),
  ('BKS Learners & Students Self-Study Toolkit', 'Students Toolkit', 'Phase I', 'BAOU BKS Initiative', 'Interactive study guides, Sanskrit-Gujarati-English terminology handbooks, and field project templates for BAOU learners.'),
  ('SWAYAM & BAOU Open MOOCs on Indian Knowledge Systems', 'MOOCs', 'Phase II', 'BAOU BKS Initiative', 'Self-paced Massive Open Online Courses (MOOCs) offering credit-transferable video modules and digital certificates.'),
  ('NEP 2020 Policy Implementation & Curriculum Framework', 'Policy & NEP 2020', 'Phase I', 'BAOU BKS Initiative', 'Institutional policy guidelines, credit integration matrices, and UGC-IKS compliance frameworks aligned with NEP 2020.');