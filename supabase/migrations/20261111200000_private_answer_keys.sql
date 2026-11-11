alter table public.answer_options
  add constraint answer_options_question_id_id_key unique (question_id, id);

create table public.question_answers (
  question_id uuid not null,
  option_id uuid not null,
  primary key (question_id, option_id),
  foreign key (question_id, option_id)
    references public.answer_options (question_id, id) on delete cascade
);

insert into public.question_answers (question_id, option_id)
select question_id, id
from public.answer_options
where is_correct;

alter table public.answer_options drop column is_correct;

alter table public.question_answers enable row level security;
revoke all on public.question_answers from anon, authenticated;
