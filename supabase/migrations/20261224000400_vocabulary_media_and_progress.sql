create table public.vocabulary_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  word text not null,
  learned_at timestamptz not null default now(),
  primary key (user_id, lesson_id, word)
);

alter table public.vocabulary_progress enable row level security;
revoke all on public.vocabulary_progress from anon, authenticated;
grant select on public.vocabulary_progress to authenticated;

create policy vocabulary_progress_read_own
  on public.vocabulary_progress
  for select
  to authenticated
  using (user_id = auth.uid());

create or replace function public.set_vocabulary_learned(
  p_lesson_id uuid,
  p_word text,
  p_learned boolean
)
returns jsonb
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  v_user_id uuid := auth.uid();
  v_content jsonb;
  v_word text := btrim(coalesce(p_word, ''));
begin
  if v_user_id is null then
    raise exception 'Authentication required';
  end if;

  if v_word = '' or length(v_word) > 160 or p_learned is null then
    raise exception 'Invalid vocabulary progress input';
  end if;

  select l.content into v_content
  from public.lessons l
  join public.courses c on c.id = l.course_id
  where l.id = p_lesson_id and l.published = true and c.published = true;

  if v_content is null then
    raise exception 'Lesson not found or not published';
  end if;

  if not exists (
    select 1
    from jsonb_array_elements(
      case
        when jsonb_typeof(v_content->'vocabulary') = 'array' then v_content->'vocabulary'
        else '[]'::jsonb
      end
    ) as vocabulary(entry)
    where lower(btrim(vocabulary.entry->>0)) = lower(v_word)
  ) then
    raise exception 'Word is not part of this lesson';
  end if;

  if p_learned then
    insert into public.vocabulary_progress(user_id, lesson_id, word)
    values (v_user_id, p_lesson_id, v_word)
    on conflict (user_id, lesson_id, word)
    do update set learned_at = now();
  else
    delete from public.vocabulary_progress
    where user_id = v_user_id and lesson_id = p_lesson_id and word = v_word;
  end if;

  return jsonb_build_object('word', v_word, 'learned', p_learned);
end;
$$;

revoke all on function public.set_vocabulary_learned(uuid, text, boolean) from public, anon;
grant execute on function public.set_vocabulary_learned(uuid, text, boolean) to authenticated;

with course_media(slug, media) as (
  values
    (
      'english-a1',
      jsonb_build_object(
        'image', jsonb_build_object(
          'url', 'https://api.openverse.org/v1/images/bb8f7f35-2155-4fdf-ac66-96cd98be88ab/thumb/',
          'alt', 'Books and learning materials displayed in a classroom',
          'title', 'Classroom displays bookstore',
          'creator', 'LindaH',
          'license', 'CC BY 2.0',
          'license_url', 'https://creativecommons.org/licenses/by/2.0/',
          'source_url', 'https://www.flickr.com/photos/25747180@N00/229974947'
        ),
        'video', jsonb_build_object(
          'id', 'NKQK90v1neg',
          'title', 'BCA1 Listening: The first English class',
          'provider', 'British Council - A1',
          'url', 'https://www.youtube.com/watch?v=NKQK90v1neg'
        )
      )
    ),
    (
      'english-a2',
      jsonb_build_object(
        'image', jsonb_build_object(
          'url', 'https://api.openverse.org/v1/images/ada67a5a-0f2a-42d2-8a40-cbb22f8e6b82/thumb/',
          'alt', 'Travel photograph from Italy',
          'title', 'Italia 2013',
          'creator', 'littlehuw',
          'license', 'CC BY-SA 2.0',
          'license_url', 'https://creativecommons.org/licenses/by-sa/2.0/',
          'source_url', 'https://www.flickr.com/photos/36851538@N03/8601391027'
        ),
        'video', jsonb_build_object(
          'id', 'otgi41HZBpM',
          'title', 'Starting Out - Trailer 2',
          'provider', 'British Council | English',
          'url', 'https://www.youtube.com/watch?v=otgi41HZBpM'
        )
      )
    ),
    (
      'english-b1',
      jsonb_build_object(
        'image', jsonb_build_object(
          'url', 'https://api.openverse.org/v1/images/dc4153cf-c667-46e2-8b79-1f624c79f5a3/thumb/',
          'alt', 'A hillside community',
          'title', 'Hillside community',
          'creator', 'kevin dooley',
          'license', 'CC BY 2.0',
          'license_url', 'https://creativecommons.org/licenses/by/2.0/',
          'source_url', 'https://www.flickr.com/photos/12836528@N00/16169687227'
        ),
        'video', jsonb_build_object(
          'id', 'R3AT8AtkeGc',
          'title', 'Exam Speaking: Talk about yourself',
          'provider', 'British Council | LearnEnglish Teens',
          'url', 'https://www.youtube.com/watch?v=R3AT8AtkeGc'
        )
      )
    ),
    (
      'english-b2',
      jsonb_build_object(
        'image', jsonb_build_object(
          'url', 'https://api.openverse.org/v1/images/8b006c85-c480-4982-ba00-84698c3534b4/thumb/',
          'alt', 'A one-to-one communication illustration',
          'title', 'One to One (or a defined many) communication',
          'creator', 'Wesley Fryer',
          'license', 'CC BY-SA 2.0',
          'license_url', 'https://creativecommons.org/licenses/by-sa/2.0/',
          'source_url', 'https://www.flickr.com/photos/31442459@N00/4773103417'
        ),
        'video', jsonb_build_object(
          'id', 'kB2z9L5w7ho',
          'title', 'How to use relative clauses - a Mini English Lesson',
          'provider', 'British Council | English',
          'url', 'https://www.youtube.com/watch?v=kB2z9L5w7ho'
        )
      )
    )
)
update public.lessons l
set content = jsonb_set(
  coalesce(l.content, '{}'::jsonb),
  '{media}',
  coalesce(l.content->'media', '{}'::jsonb) || course_media.media,
  true
)
from public.courses c
join course_media on course_media.slug = c.slug
where l.course_id = c.id and l.published = true;
