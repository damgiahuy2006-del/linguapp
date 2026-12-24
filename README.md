# LinguaApp

LinguaApp is an English-learning platform for learners across multiple levels and skills. This repository contains the Next.js MVP foundation.

## Tech stack

- Next.js App Router, React, TypeScript
- Tailwind CSS v4
- Supabase (Postgres, Auth, Row Level Security)

## Run the web app

Requirements: Node.js 20.9+ and npm.

```bash
npm install
npm run dev
```

Open http://localhost:3000.

## Supabase local development

The Supabase CLI is included as a development dependency. Start the local stack and apply the migrations with:

```bash
npx supabase start
npx supabase db reset
```

The migrations in `supabase/migrations/` create profiles, courses, lessons, quizzes, questions, answer options, enrollments, lesson progress, and quiz attempts. The follow-up migration moves correct-option flags into a private answer-key table. Row Level Security protects user data and keeps answer keys inaccessible to browser clients.

Copy `.env.example` to `.env.local`. For local development, use the API URL and anon key printed by `supabase start`:

```env
NEXT_PUBLIC_SUPABASE_URL=http://127.0.0.1:54321
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_LOCAL_ANON_KEY
```

The hosted project URL is preconfigured in `.env.example`. Copy it to `.env.local` and add the project's publishable/anon key there. Never commit real keys or service-role secrets.

To link the hosted project in another environment or apply future migrations, authenticate the CLI and link it first. Enter any database password only at the CLI prompt; never put it in `.env.local` or commit it.

```bash
npx supabase login
npx supabase link --project-ref mbancldgfjnpgsffogsj
npx supabase db push
```

## MVP roadmap

- [x] Local Supabase configuration and database schema
- [x] Connect and configure a hosted Supabase project
- [x] Sign up, sign in, and sign out
- [x] Course catalog and dynamic course/lesson pages
- [x] A1 curriculum seed (12 lessons, 240 questions)
- [x] A2 curriculum seed (12 lessons, 240 questions)
- [x] B1 curriculum seed (12 lessons, 120 questions)
- [x] B2 curriculum seed (15 lessons, 150 questions)
- [x] Quiz submission with objective grading and written-response review
- [x] Learner progress tracking
- [ ] Responsive UI and deployment

## Status

The app includes the initial Supabase schema, SSR clients, session refresh middleware, authentication pages, a shared course/lesson route, quiz submission, and per-course lesson progress on the learner dashboard. Quiz submissions require every question to be answered and confirmed; learners can review explanations and retake quizzes, while retries of the same submission are idempotent. Submitting a lesson quiz marks that lesson complete for the signed-in user. Listening questions use browser speech synthesis to play English dialogue lines and are scored with each lesson quiz. Vocabulary cards provide meanings, lesson-based or clearly labeled fallback examples, browser pronunciation, topic illustrations, and learned-state tracking (Supabase for signed-in users and local storage for guests). Lessons also include attributed Creative Commons images and privacy-enhanced British Council video embeds. Speaking practice uses the browser's speech-recognition API for open-ended transcription and approximate read-aloud transcript matching; read-aloud scores are saved for signed-in users, while guest scores are not persisted. These scores do not provide phonetic pronunciation scoring. Curriculum migrations seed A1 and A2 with 12 lessons and 20 questions per lesson, B1 with 12 lessons and 10 questions per lesson, and B2 with 15 lessons and 10 questions per lesson.

After reviewing a migration, apply it to the linked hosted project with `npx supabase db push`. This repository update does not run the website or apply database migrations automatically. Never commit real keys or service-role secrets.

## Adding a course

The homepage and learner dashboard list every published course from Supabase. Course and lesson pages use database content and the course slug, so a new course does not need a new route or hard-coded frontend link.

Add course content in a new timestamped SQL migration under `supabase/migrations/`. Use the A2, B1 or B2 curriculum migration as a reference:

1. Choose the appropriate CEFR-aligned level and write the learner-facing description in Vietnamese, focusing on what learners will practice rather than naming the framework. Insert the course with a unique slug and a valid `course_level` (`beginner`/A1, `elementary`/A2, `intermediate`/B1, `upper_intermediate`/B2, or `advanced`/C1).
2. Add its lessons with unique per-course slugs, ordered positions, and `content` fields such as `unit_title`, `objectives`, `vocabulary`, `grammar`, `dialogue`, and `reading`.
3. Add a quiz and questions for each lesson. Store multiple-choice options in `answer_options`; keep correct answers in the private answer-key tables, not in client-readable content.
4. Publish the course and its lessons only after the content is complete.
5. Test with `npx supabase db reset`, then apply the reviewed migration to the linked project with `npx supabase db push`.

The app displays quiz totals based on each quiz's actual questions.
