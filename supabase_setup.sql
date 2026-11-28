-- Run ONCE in Supabase Dashboard -> SQL Editor.
-- Creates a private 'resumes' bucket (2 MB, PDF only) and lets the publishable (anon) key upload and read in it.
--
-- SECURITY WARNING: the publishable key is public by design. With these policies, anyone who has the key can
-- list/download EVERY resume through Supabase's API directly, bypassing this website. Acceptable for a college demo
-- with fake data. For real student data: set the SUPABASE_KEY env var to your SECRET key (sb_secret_...) on the server,
-- keep the bucket private, and DELETE the two policies below. The code needs no change.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('resumes', 'resumes', false, 2097152, array['application/pdf'])
on conflict (id) do nothing;

create policy "cc_resumes_insert" on storage.objects
  for insert to anon with check (bucket_id = 'resumes');

create policy "cc_resumes_select" on storage.objects
  for select to anon using (bucket_id = 'resumes');
