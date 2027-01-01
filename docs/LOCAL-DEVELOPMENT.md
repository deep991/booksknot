# Local development

This branch contains the initial Laravel application foundation for Booksknot.

## Requirements

- PHP 8.3+ and the extensions required by Laravel, including PDO PostgreSQL.
- Composer 2.
- Node.js LTS and npm.
- PostgreSQL 16+ (or SQLite for isolated tests).

## First-time setup

From the repository root:

```bash
cp .env.example .env
composer install
php artisan key:generate
npm install
```

Create a PostgreSQL database named `booksknot`, then set `DB_DATABASE`, `DB_USERNAME`, and `DB_PASSWORD` in `.env`.

```bash
php artisan migrate
npm run build
php artisan serve
```

Open http://localhost:8000.

For active frontend development, use `npm run dev` in a second terminal. Run automated checks with `php artisan test`.

## Current foundation

- Laravel 13 application entry points and Composer configuration.
- PostgreSQL-first database configuration.
- UUID primary key for users.
- Database-backed sessions, cache and queue tables.
- Vite, Tailwind CSS 4 and a responsive Booksknot landing page.
- A basic homepage feature test.

## Important

This is the application foundation, not the complete exam platform. Authentication screens, roles/permissions, country and exam catalogues, question management, test delivery, scoring, payments and analytics are subsequent implementation milestones.

Do not commit `.env`, credentials, API keys, payment secrets or real learner data. The committed `.env.example` contains placeholders only.
