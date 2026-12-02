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
- [x] Quiz submission with objective grading and written-response review
- [ ] Learner progress tracking
- [ ] Responsive UI and deployment

## Status

The app includes the initial Supabase schema, SSR clients, session refresh middleware, authentication pages, a shared course/lesson route, and quiz submission. Curriculum migrations seed A1 and A2 courses with 12 lessons and 20 questions per lesson. The A2 migration is `supabase/migrations/20261202000100_a2_curriculum.sql`.\n\nAfter reviewing the migration, apply it to the linked hosted project with `npx supabase db push`. This repository update does not run the website or apply database migrations automatically. Never commit real keys or service-role secrets.
