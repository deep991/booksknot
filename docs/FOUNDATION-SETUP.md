# Booksknot foundation setup

This repository currently contains the product specification and implementation plan. The application scaffold is generated locally so Composer can resolve dependencies and create a matching lockfile for your PHP/Composer environment.

## Requirements

- PHP 8.3 or newer, with Laravel-required extensions.
- Composer 2.
- Node.js LTS and npm.
- Git.
- PostgreSQL 16+ recommended for local development.

Laravel 13 is the selected baseline. Confirm the PHP version with `php -v` and Composer with `composer --version`.

## Bootstrap

From the repository root:

```bash
bash scripts/bootstrap-laravel.sh
```

The script:
1. Creates a fresh Laravel 13 application in a temporary directory.
2. Copies the framework skeleton into this repository without replacing the existing Booksknot README or docs.
3. Installs Livewire.
4. Installs frontend dependencies.
5. Generates the local application key.

Review the generated `.env` and configure PostgreSQL before migrating.

## Configure PostgreSQL

Create a local database and update these values in `.env`:

```dotenv
APP_NAME=Booksknot
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost:8000

DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=booksknot
DB_USERNAME=postgres
DB_PASSWORD=your-local-password
```

Never commit `.env` or real credentials.

Then run:

```bash
php artisan migrate
npm run build
php artisan serve
```

In a second terminal, use `npm run dev` while working on frontend assets.

## First milestone acceptance checklist

- [ ] Fresh clone can be bootstrapped using the script.
- [ ] `composer install` completes and `composer.lock` is committed.
- [ ] `npm install` and `npm run build` complete.
- [ ] PostgreSQL connection succeeds.
- [ ] `php artisan migrate:fresh` completes on a disposable local database.
- [ ] `php artisan test` passes.
- [ ] The Laravel welcome page loads locally.
- [ ] `.env` remains untracked.

## Next implementation tasks

After the scaffold is created and verified:
1. Add the Booksknot public/student/admin layouts.
2. Implement authentication and email verification.
3. Add roles, permissions and protected admin routes.
4. Add country, category and exam migrations and seed data.

Do not add exam questions or the exam attempt engine until the foundation and authorization model are stable.
