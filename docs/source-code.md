# Drivora source code documentation

This document describes the application as implemented in this repository. The migrations and route definitions are the source of truth when behavior changes.

## Contents

1. [System overview](#1-system-overview)
2. [Repository map and source-file index](#2-repository-map)
3. [API and access control](#3-api-and-access-control)
4. [Main data model](#4-main-data-model)
5. [Core workflows](#5-core-workflows)
6. [File storage and environment configuration](#6-file-storage-and-environment-configuration)
7. [Local development and builds](#7-local-development-and-builds)
8. [Change guide](#8-change-guide)
9. [Related docs](#9-related-docs)
10. [Full source listings](source-code-listings.md)

## 1. System overview

Drivora is a multi-tenant car rental application. A `Client` represents a rental business. Its administrators, staff, customers, vehicles, and rentals carry a `client_id`; business operations are scoped to that tenant. A separate platform super-admin manages client businesses and subscriptions.

The main request flow is:

```text
Browser / Android customer app
        │ Vue 3 + Vue Router + Axios
        ▼
Laravel SPA shell (routes/web.php) ─── JSON API (/api/*, routes/api.php)
                                               │
                              Controllers → Eloquent models → Database
                                               │
                                   Supabase Storage (optional)
```

The local environment defaults to SQLite and local file storage. The hosted configuration uses PostgreSQL and Supabase Storage. Laravel Sanctum personal access tokens authenticate API requests. The Vue client keeps role-specific tokens in `sessionStorage` and sends them as bearer tokens.

## 2. Repository map

| Path | Responsibility |
| --- | --- |
| `app/Http/Controllers/` | API request validation, tenant-scoped reads/writes, and JSON responses. |
| `app/Http/Middleware/` | User, staff/admin, client-admin, super-admin, and subscription access checks. |
| `app/Models/` | Eloquent records, relationships, casts, subscription state transitions, and vehicle image URLs. |
| `app/Support/VehicleAvailabilityCalendar.php` | Shared booking/maintenance calendar and overlap checks. |
| `app/Support/SupabaseStorage.php` | Server-side upload, delete, public URL, and signed URL operations. |
| `app/Console/Commands/` | Scheduled subscription email reminder command. |
| `app/Notifications/` and `app/Mail/` | Database notifications and subscription reminder email. |
| `routes/api.php` | Public, customer, rental-admin, and platform-admin API endpoints. |
| `routes/web.php` | Serves the Vue SPA shell for browser paths. |
| `routes/console.php` | Artisan commands and the daily reminder schedule. |
| `database/migrations/` | Ordered database schema changes; use these to understand the current schema. |
| `resources/js/` | Vue application, route tables, API client, views, layouts, and reusable components. |
| `resources/views/app.blade.php` | Blade host page mounted by the Vue SPA. |
| `public/` | Public entry point and built/static files. |
| `android/`, `android-user/`, `capacitor.config.json` | Capacitor Android project and customer app packaging. |
| `docs/` | Developer, deployment, subscription-reminder, and user documentation. |

### Frontend entry points

- `resources/js/app.js` mounts the full browser application and `resources/js/router.js` defines customer, rental-admin, and super-admin pages.
- `resources/js/api.js` centralizes Axios configuration, bearer-token selection, and unauthorized-session handling.
- `resources/js/user-mobile-main.js` and `resources/js/user-mobile-router.js` mount a customer-only app for Android. The mobile router uses hash history so navigation works in the packaged app.
- `resources/js/Layouts/` and `resources/js/components/` contain shared layouts and UI components. `resources/js/Admin/`, `resources/js/User/`, and `resources/js/SuperAdmin/` hold role-specific pages.

### Source-file index

The attached example is organized as a contents page followed by source-file sections. This index uses that same file-oriented approach, with a short purpose note for each important file. The actual implementation remains in the linked source files.

#### Application and route entry points

| Source file | What it does |
| --- | --- |
| [`bootstrap/app.php`](../bootstrap/app.php) | Creates the Laravel application, registers route files, and aliases custom middleware. |
| [`routes/web.php`](../routes/web.php) | Sends browser paths to the Vue SPA shell. |
| [`routes/api.php`](../routes/api.php) | Defines public and protected JSON endpoints and their middleware groups. |
| [`routes/console.php`](../routes/console.php) | Defines platform setup/storage commands and the daily subscription reminder schedule. |
| [`app/Providers/AppServiceProvider.php`](../app/Providers/AppServiceProvider.php) | Sets database string length defaults and the per-minute API rate limiter. |
| [`resources/views/app.blade.php`](../resources/views/app.blade.php) | Provides the HTML mount point and Vite assets for Vue. |

#### Backend controller files

| Source file | Main responsibility |
| --- | --- |
| [`app/Http/Controllers/SignupController.php`](../app/Http/Controllers/SignupController.php) | Customer registration and signup validation. |
| [`app/Http/Controllers/UserController.php`](../app/Http/Controllers/UserController.php) | Customer login, profile response, and token operations. |
| [`app/Http/Controllers/UserVehicleController.php`](../app/Http/Controllers/UserVehicleController.php) | Customer vehicle list, vehicle availability, and profile update logic. |
| [`app/Http/Controllers/RentalController.php`](../app/Http/Controllers/RentalController.php) | Rental request creation, listing, review, discount checks, QR handoff, return, and notifications. |
| [`app/Http/Controllers/VehicleController.php`](../app/Http/Controllers/VehicleController.php) | Tenant fleet CRUD, image storage, maintenance dates, and date-range availability. |
| [`app/Http/Controllers/AdminAuthController.php`](../app/Http/Controllers/AdminAuthController.php) | Rental administrator/staff login and logout. |
| [`app/Http/Controllers/AdminStaffController.php`](../app/Http/Controllers/AdminStaffController.php) | Tenant staff listing, creation, activation, and token revocation. |
| [`app/Http/Controllers/DashboardController.php`](../app/Http/Controllers/DashboardController.php) | Current business's dashboard counts and subscription summary. |
| [`app/Http/Controllers/BusinessProfileController.php`](../app/Http/Controllers/BusinessProfileController.php) | Business contact and vehicle pickup settings. |
| [`app/Http/Controllers/NotificationController.php`](../app/Http/Controllers/NotificationController.php) | Notification listing/read state and admin subscription due notices. |
| [`app/Http/Controllers/SuperAdminAuthController.php`](../app/Http/Controllers/SuperAdminAuthController.php) | Platform super-admin login and logout. |
| [`app/Http/Controllers/SuperAdminDashboardController.php`](../app/Http/Controllers/SuperAdminDashboardController.php) | Platform-wide counts and subscription metrics. |
| [`app/Http/Controllers/SuperAdminClientController.php`](../app/Http/Controllers/SuperAdminClientController.php) | Business creation, reports, details, manual payments, and suspension. |
| [`app/Http/Controllers/ClientDirectoryController.php`](../app/Http/Controllers/ClientDirectoryController.php) | Public list of active businesses for customer login. |
| [`app/Http/Controllers/OwnerController.php`](../app/Http/Controllers/OwnerController.php) | Tenant owner directory search and deletion. |

#### Models, policies, and shared code

| Source file(s) | What to look for |
| --- | --- |
| [`app/Models/Client.php`](../app/Models/Client.php) | Tenant relationships and subscription state transitions. |
| [`app/Models/Admin.php`](../app/Models/Admin.php), [`app/Models/User.php`](../app/Models/User.php) | Authenticated admin/staff and customer records linked to clients. |
| [`app/Models/Vehicle.php`](../app/Models/Vehicle.php), [`app/Models/VehicleMaintenanceDate.php`](../app/Models/VehicleMaintenanceDate.php) | Fleet data, image URL accessor, and maintenance calendar records. |
| [`app/Models/Rental.php`](../app/Models/Rental.php) | Booking data, money casts, and client/customer/vehicle relations. |
| [`app/Models/Owner.php`](../app/Models/Owner.php) | Business owner/contact directory record. |
| [`app/Models/SubscriptionPayment.php`](../app/Models/SubscriptionPayment.php), [`app/Models/SubscriptionReminder.php`](../app/Models/SubscriptionReminder.php) | Manual subscription payment history and reminder delivery tracking. |
| [`app/Http/Middleware/`](../app/Http/Middleware/) | Role checks and subscription read-only/inactive-tenant enforcement. |
| [`app/Support/VehicleAvailabilityCalendar.php`](../app/Support/VehicleAvailabilityCalendar.php) | Date overlap checks and booked/maintenance calendar entries. |
| [`app/Support/SupabaseStorage.php`](../app/Support/SupabaseStorage.php) | Server-side Supabase object operations and private signed URLs. |
| [`app/Console/Commands/SendSubscriptionReminders.php`](../app/Console/Commands/SendSubscriptionReminders.php) | Scheduled renewal reminder selection, send, and retry tracking. |
| [`app/Notifications/InAppNotification.php`](../app/Notifications/InAppNotification.php), [`app/Mail/SubscriptionReminderMail.php`](../app/Mail/SubscriptionReminderMail.php) | Database notification payload and subscription reminder email content. |

#### Frontend source files

| Source file(s) | What they implement |
| --- | --- |
| [`resources/js/app.js`](../resources/js/app.js), [`resources/js/router.js`](../resources/js/router.js) | Browser Vue mount and customer, admin, and super-admin page routes/guards. |
| [`resources/js/api.js`](../resources/js/api.js) | Axios API configuration, bearer token selection, and 401 handling. |
| [`resources/js/user-mobile-main.js`](../resources/js/user-mobile-main.js), [`resources/js/user-mobile-router.js`](../resources/js/user-mobile-router.js) | Customer-only Android app mount and hash-based routes. |
| [`resources/js/Admin/`](../resources/js/Admin/) | Admin dashboard, fleet, rental, business, staff, owner, and login pages. |
| [`resources/js/User/`](../resources/js/User/) | Customer login, signup, vehicles, and receipts pages. |
| [`resources/js/SuperAdmin/`](../resources/js/SuperAdmin/) | Platform business dashboard, client management, and login pages. |
| [`resources/js/components/`](../resources/js/components/) and [`resources/js/Layouts/`](../resources/js/Layouts/) | Reusable calendar, booking, notification, navigation, theme, and layout code. |

#### Database definition files

The schema is defined by the ordered migrations under [`database/migrations/`](../database/migrations/). The foundational migrations create vehicles, rentals, owners, users, billing, and sessions; later migrations add rental workflow fields, admin accounts, Sanctum tokens, discount/QR data, maintenance dates, tenant clients and subscription records, rental pickup/staff fields, reminder tracking, and notifications. Read the migration sequence to understand the deployed table shape rather than treating a single initial migration as complete.

### Code walkthroughs

**Tenant access:** `routes/api.php` attaches the role and subscription middleware at the route-group level. `TenantSubscriptionMiddleware` resolves the authenticated account's client and blocks writes once a subscription is suspended. Controllers still scope lookups by `client_id`; middleware alone does not establish ownership of a requested record ID.

**Booking creation:** `RentalController::store` validates dates and proof, stores the proof, opens a database transaction, locks the selected vehicle row, checks booking and maintenance conflicts through `VehicleAvailabilityCalendar`, and creates a pending rental. If the transaction fails, it attempts to remove the newly stored proof.

**Storage selection:** `VehicleController` and `RentalController` call `SupabaseStorage` when the server-side Supabase credentials are configured. They use Laravel local/public disks as the development fallback. `Vehicle::getImageUrlAttribute` converts a stored image path into a public URL.

**Frontend authentication:** `resources/js/api.js` selects a bearer token by URL prefix (`/admin`, `/super-admin`, or customer API) and clears the matching session token when the API responds with HTTP 401. The router guards are a user-interface convenience; server middleware remains the security boundary.

## 3. API and access control

All routes below are declared in `routes/api.php`. Laravel exposes that route file under `/api`. Protected endpoints require a valid Sanctum bearer token. Login and signup endpoints are throttled to five attempts per minute.

### Public endpoints

| Method and path | Purpose |
| --- | --- |
| `POST /api/signup` | Register a customer for a selected client. |
| `POST /api/login` | Customer login; requires a client slug, email, and password. |
| `POST /api/admin/login` | Rental admin or staff login. |
| `POST /api/super-admin/login` | Platform super-admin login. |
| `GET /api/clients` | List active businesses for customer sign-in/selection. |

### Customer endpoints (`auth:sanctum`, `user`, `tenant.subscription`)

| Method and path | Purpose |
| --- | --- |
| `GET /api/user/profile` | Return the authenticated customer profile. |
| `GET /api/user/notifications` | Return recent notifications and unread count. |
| `POST /api/user/notifications/{notification}/read` | Mark one owned notification as read. |
| `POST /api/user/notifications/read-all` | Mark all of the customer's notifications as read. |
| `GET /api/user/vehicles` | List the current business's vehicles and customer-facing pickup/subscription details. |
| `GET /api/user/vehicles/{id}/availability` | Return booked and maintenance dates for a vehicle. |
| `GET /api/user/rentals` | List the authenticated customer's rentals. |
| `POST /api/user/rentals` | Submit a rental request with proof file and optional senior/PWD discount request. |

### Rental admin and staff endpoints (`auth:sanctum`, `admin`, `tenant.subscription`)

| Method and path | Purpose |
| --- | --- |
| `POST /api/admin/logout` | Revoke the current admin/staff token. |
| `GET /api/admin/notifications` | Return recent notifications; may create the business's due-date notice. |
| `POST /api/admin/notifications/{notification}/read` | Mark one owned notification as read. |
| `POST /api/admin/notifications/read-all` | Mark all of the current account's notifications as read. |
| `GET /api/admin/dashboard` | Return tenant vehicle, customer, booking, and subscription summary. |
| `GET /api/admin/rentals` | List the business's rental requests. |
| `POST /api/admin/rentals/{id}/resolve-maintenance` | Resolve a rental/maintenance conflict as implemented by the controller. |
| `POST /api/admin/rentals/verify-qr` | Verify a rental QR payload during vehicle handoff. |
| `PUT /api/admin/rentals/{id}/discount` | Review/verify a discount request. |
| `PUT /api/admin/rentals/{id}/approve` | Approve a rental request. |
| `PUT /api/admin/rentals/{id}/deny` | Deny a rental request. |

The following routes are nested under `client.admin`, so they are available to active rental administrators with the `admin` role, not staff accounts:

| Method and path | Purpose |
| --- | --- |
| `GET /api/admin/vehicles` | List tenant vehicles. |
| `GET /api/admin/vehicles/{id}/availability` | View a vehicle calendar with customer names. |
| `POST /api/admin/vehicles/{id}/maintenance` | Mark a future date as maintenance and report booking conflicts. |
| `DELETE /api/admin/vehicles/{id}/maintenance` | Remove a maintenance date. |
| `GET /api/admin/available-vehicles` | Find vehicles available for a date range. |
| `POST /api/admin/vehicles` | Create a vehicle and upload its image. |
| `PUT /api/admin/vehicles/{id}` | Update tenant vehicle details and optionally replace its image. |
| `DELETE /api/admin/vehicles/{id}` | Delete a tenant vehicle and its image. |
| `GET /api/admin/owners` | List/search the tenant's owner records. |
| `DELETE /api/admin/owners/{id}` | Delete a tenant owner record. |
| `GET /api/admin/business` | Read business contact and pickup details. |
| `PUT /api/admin/business` | Update business contact and pickup details. |
| `GET /api/admin/staff` | List tenant staff accounts. |
| `POST /api/admin/staff` | Create a tenant staff account. |
| `PUT /api/admin/staff/{id}` | Enable or disable a tenant staff account. |

### Platform super-admin endpoints (`auth:sanctum`, `super.admin`)

| Method and path | Purpose |
| --- | --- |
| `POST /api/super-admin/logout` | Revoke the current super-admin token. |
| `GET /api/super-admin/dashboard` | Return platform-wide business, subscription, vehicle, customer, and rental metrics. |
| `GET /api/super-admin/clients` | List businesses with counts, rental status totals, and latest payment. |
| `GET /api/super-admin/clients/{client}/report` | Return one business's status counts and recent rentals. |
| `POST /api/super-admin/clients` | Create a business and its first rental admin. |
| `PUT /api/super-admin/clients/{client}` | Update business name, slug, contact email, plan, and fee. |
| `PUT /api/super-admin/clients/{client}/subscription` | Record a manual payment or suspend the business subscription. |

### Middleware roles

- `auth:sanctum` authenticates API tokens.
- `user` requires an authenticated `User` customer.
- `admin` accepts active `Admin` records with role `admin` or `staff`.
- `client.admin` narrows rental-admin management routes to role `admin`.
- `super.admin` requires the `super_admin` role and a token with the `super-admin` ability.
- `tenant.subscription` links a customer/admin to an active client and enforces subscription state. Inactive businesses receive HTTP 423. Suspended subscriptions can read data but cannot perform write requests; logout is allowed.

The frontend route guards improve navigation but are not authorization boundaries. API middleware and tenant-scoped database queries enforce access on the server.

## 4. Main data model

The current schema is assembled by migrations in timestamp order. These are the main application records and relationships:

| Model/table | Purpose and relationships |
| --- | --- |
| `Client` / `clients` | Tenant business, public slug, pickup/contact data, and subscription dates/status. Has admins, users, vehicles, rentals, and subscription payments. |
| `Admin` / `admins` | Rental administrator, staff member, or platform super-admin. Tenant roles reference a client; super-admin records have no tenant requirement. |
| `User` / `users` | Customer/renter account assigned to one client. |
| `Vehicle` / `vehicles` | Tenant fleet record and image path. Has rentals and maintenance dates. Its `image_url` accessor resolves Supabase or local URLs. |
| `Rental` / `rentals` | Booking request linking one client, customer, and vehicle. Stores rental dates, price snapshot, pickup snapshot, proof path, status, discount review, QR verification, and return time. |
| `VehicleMaintenanceDate` / `vehicle_maintenance_dates` | Date and optional note when a tenant vehicle is unavailable for maintenance. |
| `Owner` / `owners` | Tenant owner/contact record used by the admin owner directory. |
| `SubscriptionPayment` / `subscription_payments` | Manually recorded business subscription payment and period; links the client and recording admin. |
| `SubscriptionReminder` / `subscription_reminders` | Idempotency and delivery record for subscription email/admin reminders. Stores type, due date, sent time, and last error. |
| `notifications` | Laravel database notifications for customer/admin accounts. |

Important isolation rule: business-facing queries should filter records by the authenticated account's `client_id`; route IDs alone do not establish tenant ownership.

## 5. Core workflows

### Booking and availability

`RentalController::store` validates dates, vehicle ownership, proof file, and a 1–30 day duration. It stores the proof in the private Supabase bucket when configured, otherwise on Laravel's public disk. Inside a database transaction, it locks the vehicle row, checks availability and date conflicts through `VehicleAvailabilityCalendar`, snapshots the daily rate and pickup details, and creates a `pending` rental. If creation fails, it attempts to delete the uploaded proof. The business admins/staff are then notified.

Pending and approved rentals occupy dates. The availability helper considers a rental's end time exclusive when mapping dates. Maintenance dates also block a booking. Admin approval, denial, QR handoff verification, return, and discount verification are handled in `RentalController`.

### Subscription status and reminders

`Client::refreshSubscriptionStatus()` moves an active subscription to `past_due` after its due date and sets a seven-day grace end; after the grace end it becomes `suspended`. A suspended tenant becomes read-only through `TenantSubscriptionMiddleware`. A platform super-admin can record a manual payment, which adds one month to the subscription period, or suspend access.

`subscriptions:send-reminders` sends email reminders seven days before the due date, on the due date, and three days before the end of the grace period. The scheduled run is daily at 9:00 AM using `RENTAL_TIMEZONE` (default `Asia/Manila`). Reminder rows prevent successful messages from being sent repeatedly for the same due date and reminder type. Admin dashboard notices for due dates within seven days are created when the admin notification list is requested.

## 6. File storage and environment configuration

`SupabaseStorage` is the server-side adapter for Supabase Storage. Vehicle images use the configured vehicle bucket (default `vehicle-images`, public); rental proof and receipt files use the configured proof bucket (default `rental-proofs`, private). Private proof access uses short-lived signed URLs. If Supabase is not configured, vehicle images use `public/uploads/vehicles` and rental proofs use Laravel's public disk.

Relevant environment settings:

| Variable | Use |
| --- | --- |
| `APP_KEY`, `APP_URL`, `APP_ENV`, `APP_DEBUG` | Laravel application identity and runtime mode. |
| `DB_CONNECTION`, `DB_URL` or `DB_HOST`/`DB_DATABASE`/`DB_USERNAME`/`DB_PASSWORD` | Database connection. The checked-in example defaults to SQLite. |
| `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY` | Server-only Supabase Storage credentials. Never put the key in Vue/mobile variables or source control. |
| `SUPABASE_VEHICLE_BUCKET`, `SUPABASE_PROOF_BUCKET` | Storage bucket names; default to `vehicle-images` and `rental-proofs`. |
| `RENTAL_SENIOR_PWD_DISCOUNT_PERCENT` | Configurable requested discount percentage; defaults to 20. Admin review still applies. |
| `RENTAL_TIMEZONE` | Subscription/reminder time zone; defaults to `Asia/Manila`. |
| `MAIL_MAILER`, `MAIL_HOST`, `MAIL_PORT`, `MAIL_USERNAME`, `MAIL_PASSWORD`, `MAIL_FROM_ADDRESS`, `MAIL_FROM_NAME` | Laravel email transport and sender. The sample configuration logs email rather than delivering it. |
| `VITE_API_BASE_URL`, `VITE_API_ORIGIN` | Optional frontend API base URL/origin. Defaults to same-origin `/api` and current site origin. |

## 7. Local development and builds

Prerequisites: PHP 8.2+, Composer, Node.js/npm, and a database supported by the Laravel configuration. For the default SQLite path:

```powershell
composer install
Copy-Item .env.example .env
php artisan key:generate
New-Item -ItemType File -Force database/database.sqlite
php artisan migrate
npm install
composer run dev
```

`composer run dev` starts Laravel's development server, queue listener, log tail, and Vite server. The test command is `php artisan test`; the repository's test suite is under `tests/`.

Build the browser assets with `npm run build`. Build the customer Android web assets with `npm run build:android-user`, then sync/build the Capacitor Android project as described in `android-user/README.md` and `docs/RENDER_FREE_DEPLOYMENT.md`.

For subscription emails, configure a real mailer and run `php artisan schedule:work` locally. Production scheduling should invoke `php artisan schedule:run` every minute. See [subscription reminder setup](subscription-reminders.md).

## 8. Change guide

- Add or change an HTTP endpoint in `routes/api.php`, validate input in its controller, and keep all tenant reads/writes scoped to `client_id`.
- Put shared business rules used by multiple controllers in a focused service under `app/Support/` or a dedicated application service.
- Add schema changes as a new migration; do not edit an already-applied migration to change a deployed database.
- Add/adjust Eloquent relationships and casts in `app/Models/` when schema or serialization behavior changes.
- For browser screens, update the Vue page and route in `resources/js/router.js`; for the packaged customer app, check the mobile router and Vite mobile entry too.
- Update this document when routes, roles, data relationships, environment variables, or major workflows change.

## 9. Related docs

- [User manual](MobilityHub%20User%20Manual.docx)
- [Render and Supabase deployment guide](RENDER_FREE_DEPLOYMENT.md)
- [Subscription reminder setup](subscription-reminders.md)
- [Full source code listings](source-code-listings.md) — verbatim code snapshots grouped by application area.
