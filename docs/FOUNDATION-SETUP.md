# Booksknot foundation setup

The Laravel application skeleton is now committed on `codex/foundation-implementation`. This document replaces the earlier bootstrap-script instructions.

## Requirements

- PHP 8.3+ with the required Laravel extensions, including PDO PostgreSQL.
- Composer 2.
- Node.js LTS and npm.
- PostgreSQL 16+ recommended.

## First-time setup

From the repository root:

```bash
cp .env.example .env
composer install
php artisan key:generate
npm install
```

Create a PostgreSQL database named `booksknot` and configure `DB_DATABASE`, `DB_USERNAME`, and `DB_PASSWORD` in `.env`.

```bash
php artisan migrate
npm run build
php artisan serve
```

Visit http://localhost:8000. For frontend hot reload, run `npm run dev` in another terminal. Run the feature suite with `php artisan test`.

## Foundation included

- Laravel 13 application entry points and Composer project configuration.
- PostgreSQL-first database configuration.
- UUID-backed user model and initial users/password-reset/session tables.
- Database-backed cache and queue migrations.
- Vite and Tailwind CSS 4.
- Responsive Booksknot landing page and a homepage feature test.

## Environment safety

Never commit `.env`, credentials, API keys, payment secrets or real learner data. `.env.example` contains placeholders only.

The application is intentionally at foundation stage. Authentication UI, authorization roles, country/exam catalogue, question bank, test engine, payments and analytics are planned next.
