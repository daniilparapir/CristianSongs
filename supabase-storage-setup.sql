-- CristianSongs: anonymous public listening + anonymous uploads, no Supabase accounts.
-- Run once in Supabase Dashboard -> SQL Editor.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'backings',
  'backings',
  true,
  20971520,
  array['audio/mpeg','audio/mp4','audio/x-m4a','audio/aac','audio/wav','audio/x-wav','audio/ogg','audio/webm']
)
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

-- Anonymous clients may add new objects only. No UPDATE or DELETE policy is created.
drop policy if exists "Anyone can upload CristianSongs backing tracks" on storage.objects;
create policy "Anyone can upload CristianSongs backing tracks"
on storage.objects
for insert
to anon
with check (bucket_id = 'backings');

-- Public bucket URLs allow playback without login. No SELECT policy is needed
-- for playback by URL. The app stores each new public URL in the Firebase song document.
