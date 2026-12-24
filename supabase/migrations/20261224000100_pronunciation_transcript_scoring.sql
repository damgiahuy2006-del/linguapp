create table public.pronunciation_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  reference_text text not null,
  transcript text not null,
  transcript_match integer not null check (transcript_match between 0 and 100),
  created_at timestamptz not null default now()
);

create index pronunciation_attempts_user_lesson_idx
  on public.pronunciation_attempts(user_id, lesson_id, created_at desc);

alter table public.pronunciation_attempts enable row level security;
revoke all on public.pronunciation_attempts from anon, authenticated;

create or replace function public.submit_pronunciation_attempt(
  p_lesson_id uuid,
  p_reference_text text,
  p_transcript text
)
returns jsonb
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  v_user_id uuid := auth.uid();
  v_content jsonb;
  v_reference_words text[];
  v_transcript_words text[];
  v_previous integer[];
  v_current integer[];
  v_expected_count integer;
  v_transcript_count integer;
  v_cost integer;
  v_score integer;
  v_attempt_id uuid;
  v_normalized_reference text;
  i integer;
  j integer;
begin
  if p_reference_text is null or length(p_reference_text) > 500 then
    raise exception 'Invalid reference text';
  end if;
  if p_transcript is null or length(p_transcript) > 1000 then
    raise exception 'Invalid transcript';
  end if;

  select l.content into v_content
  from public.lessons l
  join public.courses c on c.id = l.course_id
  where l.id = p_lesson_id and l.published = true and c.published = true;

  if v_content is null then raise exception 'Lesson not found or not published'; end if;

  v_normalized_reference := trim(regexp_replace(lower(p_reference_text), '[^a-z0-9]+', ' ', 'g'));
  if not exists (
    select 1
    from jsonb_array_elements(coalesce(v_content->'dialogue', '[]'::jsonb)) as dialogue_lines(line)
    where trim(regexp_replace(lower(line->>'text'), '[^a-z0-9]+', ' ', 'g')) = v_normalized_reference
  ) then
    raise exception 'Reference line is not part of this lesson';
  end if;

  if v_normalized_reference = '' or trim(regexp_replace(lower(p_transcript), '[^a-z0-9]+', ' ', 'g')) = '' then
    raise exception 'Reference and transcript must contain words';
  end if;

  v_reference_words := regexp_split_to_array(v_normalized_reference, '\s+');
  v_transcript_words := regexp_split_to_array(
    trim(regexp_replace(lower(p_transcript), '[^a-z0-9]+', ' ', 'g')),
    '\s+'
  );
  v_expected_count := cardinality(v_reference_words);
  v_transcript_count := cardinality(v_transcript_words);

  if v_expected_count = 0 or v_transcript_count = 0 then
    raise exception 'Reference and transcript must contain words';
  end if;

  v_previous := array_fill(0, array[v_transcript_count + 1]);
  for j in 1..v_transcript_count loop
    v_previous[j + 1] := j;
  end loop;

  for i in 1..v_expected_count loop
    v_current := array_fill(0, array[v_transcript_count + 1]);
    v_current[1] := i;
    for j in 1..v_transcript_count loop
      v_cost := case when v_reference_words[i] = v_transcript_words[j] then 0 else 1 end;
      v_current[j + 1] := least(
        v_previous[j + 1] + 1,
        v_current[j] + 1,
        v_previous[j] + v_cost
      );
    end loop;
    v_previous := v_current;
  end loop;

  v_score := greatest(0, round((1 - v_previous[v_transcript_count + 1]::numeric / v_expected_count) * 100)::integer);

  if v_user_id is not null then
    insert into public.pronunciation_attempts(user_id, lesson_id, reference_text, transcript, transcript_match)
    values (v_user_id, p_lesson_id, p_reference_text, p_transcript, v_score)
    returning id into v_attempt_id;
  end if;

  return jsonb_build_object(
    'attempt_id', v_attempt_id,
    'transcript_match', v_score,
    'saved_to_account', v_user_id is not null
  );
end;
$$;

revoke all on function public.submit_pronunciation_attempt(uuid, text, text) from public, anon;
grant execute on function public.submit_pronunciation_attempt(uuid, text, text) to anon, authenticated;
