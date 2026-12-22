create or replace function public.submit_quiz(p_quiz_id uuid, p_answers jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  v_user_id uuid := auth.uid();
  v_lesson_id uuid;
  v_total integer := 0;
  v_correct integer := 0;
  v_manual integer := 0;
  v_score integer := 0;
  v_passed boolean := false;
  v_attempt_id uuid;
  v_item jsonb;
  v_question_id uuid;
  v_type text;
  v_is_correct boolean;
  v_feedback jsonb := '[]'::jsonb;
  v_explanation text;
  v_correct_answer text;
  v_answer_text text;
  v_option_id uuid;
  v_question_count integer := 0;
  v_seen_question_ids uuid[] := array[]::uuid[];
begin
  if v_user_id is null then raise exception 'Authentication required'; end if;
  if jsonb_typeof(p_answers) <> 'array' then raise exception 'Answers must be a JSON array'; end if;

  select l.id into v_lesson_id
  from public.quizzes z
  join public.lessons l on l.id = z.lesson_id
  join public.courses c on c.id = l.course_id
  where z.id = p_quiz_id and l.published = true and c.published = true;

  if v_lesson_id is null then raise exception 'Quiz not found or not published'; end if;

  select count(*) into v_question_count
  from public.questions
  where quiz_id = p_quiz_id;

  if jsonb_array_length(p_answers) <> v_question_count then
    raise exception 'Submission must include each quiz question exactly once';
  end if;

  select count(*) into v_total
  from public.questions
  where quiz_id = p_quiz_id and question_type in ('single_choice','fill_blank');

  select count(*) into v_manual
  from public.questions
  where quiz_id = p_quiz_id and question_type = 'short_answer';

  insert into public.quiz_attempts(user_id, quiz_id, score, passed, answers)
  values (v_user_id, p_quiz_id, 0, false, p_answers)
  returning id into v_attempt_id;

  for v_item in select value from jsonb_array_elements(p_answers)
  loop
    v_question_id := nullif(v_item->>'question_id','')::uuid;
    if v_question_id is null or not exists (
      select 1 from public.questions where id = v_question_id and quiz_id = p_quiz_id
    ) then
      raise exception 'Invalid question in submission';
    end if;

    if v_question_id = any(v_seen_question_ids) then
      raise exception 'Duplicate question in submission';
    end if;
    v_seen_question_ids := array_append(v_seen_question_ids, v_question_id);

    select question_type, explanation into v_type, v_explanation
    from public.questions where id = v_question_id;

    v_is_correct := false;
    v_correct_answer := null;
    if v_type = 'single_choice' then
      v_option_id := nullif(v_item->>'option_id','')::uuid;
      select exists (
        select 1 from public.question_answers a
        where a.question_id = v_question_id and a.option_id = v_option_id
      ) into v_is_correct;
      select o.option_text into v_correct_answer
      from public.question_answers a
      join public.answer_options o on o.id = a.option_id
      where a.question_id = v_question_id
      limit 1;
      if v_is_correct then v_correct := v_correct + 1; end if;
    elsif v_type = 'fill_blank' then
      v_answer_text := lower(regexp_replace(trim(coalesce(v_item->>'answer_text','')), '[[:space:]]+', ' ', 'g'));
      select exists (
        select 1 from public.question_text_answers a
        where a.question_id = v_question_id
          and lower(regexp_replace(trim(a.accepted_answer), '[[:space:]]+', ' ', 'g')) = v_answer_text
      ) into v_is_correct;
      select string_agg(a.accepted_answer, ' / ') into v_correct_answer
      from public.question_text_answers a where a.question_id = v_question_id;
      if v_is_correct then v_correct := v_correct + 1; end if;
    elsif v_type = 'short_answer' then
      v_answer_text := trim(coalesce(v_item->>'answer_text',''));
      if v_answer_text <> '' then
        insert into public.open_response_submissions(attempt_id, question_id, user_id, answer_text)
        values (v_attempt_id, v_question_id, v_user_id, v_answer_text)
        on conflict (attempt_id, question_id) do update set answer_text = excluded.answer_text;
      end if;
    end if;

    v_feedback := v_feedback || jsonb_build_array(jsonb_build_object(
      'question_id', v_question_id,
      'correct', case when v_type = 'short_answer' then null else v_is_correct end,
      'correct_answer', v_correct_answer,
      'explanation', v_explanation
    ));
  end loop;

  if v_total > 0 then v_score := round((v_correct::numeric / v_total) * 100); end if;

  select v_score >= passing_score into v_passed from public.quizzes where id = p_quiz_id;

  update public.quiz_attempts
  set score = v_score, passed = v_passed
  where id = v_attempt_id and user_id = v_user_id;

  if v_passed then
    insert into public.lesson_progress(user_id, lesson_id, completed, completed_at, updated_at)
    values (v_user_id, v_lesson_id, true, now(), now())
    on conflict (user_id, lesson_id) do update
    set completed = true,
        completed_at = coalesce(lesson_progress.completed_at, excluded.completed_at),
        updated_at = now();
  end if;

  return jsonb_build_object(
    'attempt_id', v_attempt_id,
    'score', v_score,
    'passed', v_passed,
    'correct_count', v_correct,
    'objective_count', v_total,
    'manual_review_count', v_manual,
    'feedback', v_feedback
  );
end;
$$;

revoke all on function public.submit_quiz(uuid, jsonb) from public, anon;
grant execute on function public.submit_quiz(uuid, jsonb) to authenticated;

update public.lesson_progress lp
set completed = false,
    updated_at = now()
where lp.completed = true
  and not exists (
    select 1
    from public.quiz_attempts qa
    join public.quizzes z on z.id = qa.quiz_id
    where qa.user_id = lp.user_id
      and z.lesson_id = lp.lesson_id
      and qa.passed = true
  );
