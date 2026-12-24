create table public.quiz_submission_requests (
  user_id uuid not null references auth.users(id) on delete cascade,
  quiz_id uuid not null references public.quizzes(id) on delete cascade,
  submission_id uuid not null,
  result jsonb not null,
  created_at timestamptz not null default now(),
  primary key (user_id, quiz_id, submission_id)
);

alter table public.quiz_submission_requests enable row level security;
revoke all on public.quiz_submission_requests from public, anon, authenticated;

create or replace function public.submit_quiz_once(
  p_quiz_id uuid,
  p_submission_id uuid,
  p_answers jsonb
)
returns jsonb
language plpgsql
security definer
set search_path = public, auth, pg_temp
as $$
declare
  v_user_id uuid := auth.uid();
  v_result jsonb;
begin
  if v_user_id is null then
    raise exception 'Authentication required';
  end if;
  if p_submission_id is null then
    raise exception 'Submission ID is required';
  end if;

  perform pg_advisory_xact_lock(
    hashtextextended(v_user_id::text || ':' || p_quiz_id::text || ':' || p_submission_id::text, 0)
  );

  select result into v_result
  from public.quiz_submission_requests
  where user_id = v_user_id
    and quiz_id = p_quiz_id
    and submission_id = p_submission_id;

  if found then
    return v_result;
  end if;

  v_result := public.submit_quiz(p_quiz_id, p_answers);

  insert into public.quiz_submission_requests(user_id, quiz_id, submission_id, result)
  values (v_user_id, p_quiz_id, p_submission_id, v_result);

  return v_result;
end;
$$;

revoke all on function public.submit_quiz_once(uuid, uuid, jsonb) from public, anon;
grant execute on function public.submit_quiz_once(uuid, uuid, jsonb) to authenticated;
