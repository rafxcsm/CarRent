# Drivora (Car Rental Platform)

Drivora is a multi-tenant car rental platform. Each rental business has its own administrators, customers, vehicles, bookings, pickup details, and subscription status. The web interface uses Vue 3 and Laravel; a customer-only Android app is built with Capacitor.

## Technology

- PHP 8.2+, Laravel 12, Laravel Sanctum
- Vue 3, Vue Router, Axios, Vite, and Tailwind CSS
- SQLite for a local database by default; PostgreSQL is used for the hosted deployment
- Supabase Storage for hosted vehicle images and private rental proof files
- Capacitor Android build for the customer app

## Local setup

1. Install PHP dependencies and create the local environment file:

   ```powershell
   composer install
   Copy-Item .env.example .env
   php artisan key:generate
   ```

2. The sample environment uses SQLite. Create the database file and apply migrations:

   ```powershell
   New-Item -ItemType File -Force database/database.sqlite
   php artisan migrate
   ```

3. Install frontend dependencies and start the Laravel, queue, log, and Vite processes:

   ```powershell
   npm install
   composer run dev
   ```

The app is served locally by Laravel. Keep real credentials in `.env`; do not commit secrets. Create a platform super-admin account with `php artisan super-admin:create`.

## Documentation

- [Source code documentation](docs/source-code.md) — architecture, modules, routes, data model, key flows, configuration, and extension points.
- [Full source code listings](docs/source-code-listings.md) — first-party source files copied from the application folders, grouped by project area.
- [User manual](docs/MobilityHub%20User%20Manual.docx) — end-user workflows.
- [Free deployment guide](docs/RENDER_FREE_DEPLOYMENT.md) — Render, Supabase, data, and Android deployment steps.
- [Subscription reminder setup](docs/subscription-reminders.md) — mail configuration and scheduler setup.

## Useful commands

```powershell
php artisan migrate
php artisan schedule:work
npm run build
npm run build:android-user
```

Run `php artisan test` to execute the PHP test suite. For a production or mobile release, use the deployment guide and keep server-side Supabase credentials out of the web and Android bundles.
