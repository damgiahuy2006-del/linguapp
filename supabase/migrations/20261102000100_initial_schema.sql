-- LinguaApp MVP schema
-- Auth users are stored in auth.users; public.profiles extends their account.

create extension if not exists pgcrypto;

create type public.course_level as enum ('beginner', 'elementary', 'intermediate', 'upper_intermediate', 'advanced');
create type public.lesson_skill as enum ('vocabulary', 'grammar', 'listening', 'speaking', 'reading', 'writing');
create type public.question_type as enum ('single_choice', 'true_false');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.courses (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text not null unique,
  description text,
  level public.course_level not null default 'beginner',
  language_code text not null default 'en',
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.courses(id) on delete cascade,
  title text not null,
  slug text not null,
  summary text,
  skill public.lesson_skill not null default 'vocabulary',
  content jsonb not null default '{}'::jsonb,
  position integer not null check (position > 0),
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (course_id, slug),
  unique (course_id, position)
);

create table public.quizzes (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  title text not null,
  instructions text,
  passing_score integer not null default 70 check (passing_score between 0 and 100),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.questions (
  id uuid primary key default gen_random_uuid(),
  quiz_id uuid not null references public.quizzes(id) on delete cascade,
  prompt text not null,
  question_type public.question_type not null default 'single_choice',
  explanation text,
  position integer not null check (position > 0),
  created_at timestamptz not null default now(),
  unique (quiz_id, position)
);

create table public.answer_options (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.questions(id) on delete cascade,
  option_text text not null,
  is_correct boolean not null default false,
  position integer not null check (position > 0),
  unique (question_id, position)
);

create table public.enrollments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  course_id uuid not null references public.courses(id) on delete cascade,
  enrolled_at timestamptz not null default now(),
  unique (user_id, course_id)
);

create table public.lesson_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  completed boolean not null default false,
  completed_at timestamptz,
  last_position integer not null default 0 check (last_position >= 0),
  updated_at timestamptz not null default now(),
  unique (user_id, lesson_id)
);

create table public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  quiz_id uuid not null references public.quizzes(id) on delete cascade,
  score integer not null check (score between 0 and 100),
  passed boolean not null,
  answers jsonb not null default '{}'::jsonb,
  attempted_at timestamptz not null default now()
);

create index lessons_course_position_idx on public.lessons(course_id, position);
create index quizzes_lesson_idx on public.quizzes(lesson_id);
create index questions_quiz_position_idx on public.questions(quiz_id, position);
create index options_question_position_idx on public.answer_options(question_id, position);
create index enrollments_user_idx on public.enrollments(user_id);
create index progress_user_idx on public.lesson_progress(user_id);
create index attempts_user_quiz_idx on public.quiz_attempts(user_id, quiz_id, attempted_at desc);

-- Create a profile automatically after signup.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'display_name', new.raw_user_meta_data ->> 'name'));
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Row Level Security
alter table public.profiles enable row level security;
alter table public.courses enable row level security;
alter table public.lessons enable row level security;
alter table public.quizzes enable row level security;
alter table public.questions enable row level security;
alter table public.answer_options enable row level security;
alter table public.enrollments enable row level security;
alter table public.lesson_progress enable row level security;
alter table public.quiz_attempts enable row level security;

create policy "Profiles are viewable by owner" on public.profiles
  for select to authenticated using ((select auth.uid()) = id);
create policy "Users can insert own profile" on public.profiles
  for insert to authenticated with check ((select auth.uid()) = id);
create policy "Users can update own profile" on public.profiles
  for update to authenticated using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

create policy "Published courses are public" on public.courses
  for select to anon, authenticated using (published = true);
create policy "Published lessons are public" on public.lessons
  for select to anon, authenticated using (
    published = true and exists (
      select 1 from public.courses c where c.id = course_id and c.published = true
    )
  );
create policy "Published quizzes are public" on public.quizzes
  for select to anon, authenticated using (
    exists (select 1 from public.lessons l where l.id = lesson_id and l.published = true)
  );
create policy "Questions are public for published quizzes" on public.questions
  for select to anon, authenticated using (
    exists (
      select 1 from public.quizzes q join public.lessons l on l.id = q.lesson_id
      where q.id = quiz_id and l.published = true
    )
  );
-- Note: correct-answer visibility should be restricted in a production quiz flow.
-- Keep answer options hidden from client-side public reads until a server-side grading flow is added.

create policy "Users manage own enrollments" on public.enrollments
  for all to authenticated using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "Users manage own lesson progress" on public.lesson_progress
  for all to authenticated using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "Users read own quiz attempts" on public.quiz_attempts
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "Users insert own quiz attempts" on public.quiz_attempts
  for insert to authenticated with check ((select auth.uid()) = user_id);
