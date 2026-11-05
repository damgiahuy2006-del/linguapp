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

Install the [Supabase CLI](https://supabase.com/docs/guides/cli), then run:

```bash
supabase start
supabase db reset
```

The migration in `supabase/migrations/` creates profiles, courses, lessons, quizzes, questions, answer options, enrollments, lesson progress, and quiz attempts, plus initial RLS policies.

To connect the Next.js app to a Supabase project, copy `.env.example` to `.env.local` and fill in the project URL and publishable/anon key. Do not commit real keys or service-role secrets.

For a hosted project, create a project in the Supabase dashboard, then link and apply migrations:

```bash
supabase login
supabase link --project-ref YOUR_PROJECT_REF
supabase db push
```

## MVP roadmap

- [ ] Supabase setup and database schema
- [x] Sign up, sign in, and sign out
- [ ] Course catalog and lesson pages
- [ ] Quizzes and results
- [ ] Learner progress tracking
- [ ] Responsive UI and deployment

## Status

Initial app scaffold, Supabase schema migration, Supabase SSR clients, session refresh middleware, and sign-up/sign-in/sign-out pages are committed. Configure `.env.local` and test the auth flow against your Supabase project.
