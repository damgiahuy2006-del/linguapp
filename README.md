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

For a hosted Supabase project, fill in the project URL and publishable/anon key from the project settings. Do not commit real keys or service-role secrets.

For the hosted project configured in `.env.local`, authenticate the CLI and link it before applying migrations. Enter the database password only at the CLI prompt; never put it in `.env.local` or commit it.

```bash
npx supabase login
npx supabase link --project-ref mbancldgfjnpgsffogsj
npx supabase db push
```

## MVP roadmap

- [x] Local Supabase configuration and database schema
- [ ] Connect and configure a hosted Supabase project
- [x] Sign up, sign in, and sign out
- [ ] Course catalog and lesson pages
- [ ] Quizzes and results
- [ ] Learner progress tracking
- [ ] Responsive UI and deployment

## Status

The app includes the initial Supabase schema migration, SSR clients, session refresh middleware, and sign-up/sign-in/sign-out pages. Apply the migration locally or link a hosted project, then test the auth flow.
