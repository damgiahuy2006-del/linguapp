delete from public.questions q
using public.quizzes z, public.lessons l
where q.quiz_id = z.id
  and z.lesson_id = l.id
  and q.category = 'listening'
  and q.prompt = 'Listen to the English sentence and choose its closest meaning in Vietnamese.'
  and exists (
    select 1
    from jsonb_array_elements(
      case
        when jsonb_typeof(l.content->'dialogue') = 'array' then l.content->'dialogue'
        else '[]'::jsonb
      end
    ) as dialogue(line)
    where btrim(dialogue.line->>'text') = q.audio_text
  );

do $listening$
declare
  v_lesson record;
  v_line record;
  v_distractors text[];
  v_question_id uuid;
  v_option_id uuid;
  v_option_text text;
  v_question_position integer;
  v_correct_position integer;
  v_distractor_index integer;
  v_option_position integer;
begin
  for v_lesson in
    select z.id as quiz_id, l.id as lesson_id, l.course_id, l.content, l.position
    from public.lessons l
    join public.courses c on c.id = l.course_id
    join public.quizzes z on z.lesson_id = l.id
    where l.published = true and c.published = true
    order by c.slug, l.position, z.created_at, z.id
  loop
    select coalesce(max(q.position), 0) + 1
      into v_question_position
    from public.questions q
    where q.quiz_id = v_lesson.quiz_id;

    for v_line in
      select
        btrim(dialogue.line->>'text') as audio_text,
        dialogue.ordinality as line_position
      from jsonb_array_elements(
        case
          when jsonb_typeof(v_lesson.content->'dialogue') = 'array' then v_lesson.content->'dialogue'
          else '[]'::jsonb
        end
      ) with ordinality as dialogue(line, ordinality)
      where nullif(btrim(dialogue.line->>'text'), '') is not null
      order by dialogue.ordinality
      limit 2
    loop
      if exists (
        select 1
        from public.questions q
        where q.quiz_id = v_lesson.quiz_id
          and q.category = 'listening'
          and q.audio_text = v_line.audio_text
      ) then
        continue;
      end if;

      select array_agg(candidate.audio_text order by candidate.audio_text)
        into v_distractors
      from (
        select distinct btrim(dialogue.line->>'text') as audio_text
        from public.lessons other_lesson
        cross join lateral jsonb_array_elements(
          case
            when jsonb_typeof(other_lesson.content->'dialogue') = 'array' then other_lesson.content->'dialogue'
            else '[]'::jsonb
          end
        ) as dialogue(line)
        where other_lesson.course_id = v_lesson.course_id
          and other_lesson.published = true
          and nullif(btrim(dialogue.line->>'text'), '') is not null
          and btrim(dialogue.line->>'text') <> v_line.audio_text
        order by audio_text
        limit 3
      ) as candidate;

      if coalesce(cardinality(v_distractors), 0) < 3 then
        continue;
      end if;

      v_correct_position := ((v_lesson.position + v_line.line_position - 2) % 4)::integer + 1;
      insert into public.questions(quiz_id, prompt, question_type, explanation, position, category, audio_text)
      values (
        v_lesson.quiz_id,
        'Listen to the recording and choose the sentence you heard.',
        'single_choice',
        'Listen for the wording and compare it with the options.',
        v_question_position,
        'listening',
        v_line.audio_text
      )
      returning id into v_question_id;

      for v_option_position in 1..4
      loop
        if v_option_position = v_correct_position then
          v_option_text := v_line.audio_text;
        else
          v_distractor_index := v_option_position
            - case when v_option_position > v_correct_position then 1 else 0 end;
          v_option_text := v_distractors[v_distractor_index];
        end if;

        insert into public.answer_options(question_id, option_text, position)
        values (v_question_id, v_option_text, v_option_position)
        returning id into v_option_id;

        if v_option_position = v_correct_position then
          insert into public.question_answers(question_id, option_id)
          values (v_question_id, v_option_id);
        end if;
      end loop;

      v_question_position := v_question_position + 1;
    end loop;
  end loop;
end;
$listening$;
