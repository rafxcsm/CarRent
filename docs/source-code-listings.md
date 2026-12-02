# Drivora source code listings

This document contains the current first-party source files used by the Drivora application. Each file is reproduced as a separate code listing, grouped by project area. The listings are a snapshot of the working tree at the time this document was generated.

Dependency packages, generated build output, cached compiled views, binary assets, and private `.env` files are excluded. The example environment file is not included.

## Contents

### Backend application (41 files)
- [app/Console/Commands/SendSubscriptionReminders.php](#source-file-001)
- [app/Http/Controllers/AdminAuthController.php](#source-file-002)
- [app/Http/Controllers/AdminStaffController.php](#source-file-003)
- [app/Http/Controllers/BillingController.php](#source-file-004)
- [app/Http/Controllers/BusinessProfileController.php](#source-file-005)
- [app/Http/Controllers/ClientDirectoryController.php](#source-file-006)
- [app/Http/Controllers/Controller.php](#source-file-007)
- [app/Http/Controllers/DashboardController.php](#source-file-008)
- [app/Http/Controllers/LoginController.php](#source-file-009)
- [app/Http/Controllers/NotificationController.php](#source-file-010)
- [app/Http/Controllers/OwnerController.php](#source-file-011)
- [app/Http/Controllers/ProfileController.php](#source-file-012)
- [app/Http/Controllers/RentalController.php](#source-file-013)
- [app/Http/Controllers/SignupController.php](#source-file-014)
- [app/Http/Controllers/SuperAdminAuthController.php](#source-file-015)
- [app/Http/Controllers/SuperAdminClientController.php](#source-file-016)
- [app/Http/Controllers/SuperAdminDashboardController.php](#source-file-017)
- [app/Http/Controllers/UserController.php](#source-file-018)
- [app/Http/Controllers/UserVehicleController.php](#source-file-019)
- [app/Http/Controllers/VehicleController.php](#source-file-020)
- [app/Http/Kernel.php](#source-file-021)
- [app/Http/Middleware/AdminMiddleware.php](#source-file-022)
- [app/Http/Middleware/ClientAdminMiddleware.php](#source-file-023)
- [app/Http/Middleware/SuperAdminMiddleware.php](#source-file-024)
- [app/Http/Middleware/TenantSubscriptionMiddleware.php](#source-file-025)
- [app/Http/Middleware/UserMiddleware.php](#source-file-026)
- [app/Mail/SubscriptionReminderMail.php](#source-file-027)
- [app/Models/Admin.php](#source-file-028)
- [app/Models/Billing.php](#source-file-029)
- [app/Models/Client.php](#source-file-030)
- [app/Models/Owner.php](#source-file-031)
- [app/Models/Rental.php](#source-file-032)
- [app/Models/SubscriptionPayment.php](#source-file-033)
- [app/Models/SubscriptionReminder.php](#source-file-034)
- [app/Models/User.php](#source-file-035)
- [app/Models/Vehicle.php](#source-file-036)
- [app/Models/VehicleMaintenanceDate.php](#source-file-037)
- [app/Notifications/InAppNotification.php](#source-file-038)
- [app/Providers/AppServiceProvider.php](#source-file-039)
- [app/Support/SupabaseStorage.php](#source-file-040)
- [app/Support/VehicleAvailabilityCalendar.php](#source-file-041)

### Routes and configuration (27 files)
- [artisan](#source-file-042)
- [bootstrap/app.php](#source-file-043)
- [bootstrap/providers.php](#source-file-044)
- [capacitor.config.json](#source-file-045)
- [composer.json](#source-file-046)
- [config/app.php](#source-file-047)
- [config/auth.php](#source-file-048)
- [config/cache.php](#source-file-049)
- [config/cors.php](#source-file-050)
- [config/database.php](#source-file-051)
- [config/filesystems.php](#source-file-052)
- [config/logging.php](#source-file-053)
- [config/mail.php](#source-file-054)
- [config/queue.php](#source-file-055)
- [config/rental.php](#source-file-056)
- [config/sanctum.php](#source-file-057)
- [config/services.php](#source-file-058)
- [config/session.php](#source-file-059)
- [Dockerfile](#source-file-060)
- [package.json](#source-file-061)
- [phpunit.xml](#source-file-062)
- [render.yaml](#source-file-063)
- [routes/api.php](#source-file-064)
- [routes/console.php](#source-file-065)
- [routes/web.php](#source-file-066)
- [vite.config.js](#source-file-067)
- [vite.user.config.js](#source-file-068)

### Database schema (17 files)
- [database/factories/UserFactory.php](#source-file-069)
- [database/migrations/2025_12_08_072419_create_vehicles_table.php](#source-file-070)
- [database/migrations/2025_12_08_095752_create_billings_table.php](#source-file-071)
- [database/migrations/2025_12_10_121501_create_rentals_table.php](#source-file-072)
- [database/migrations/2025_12_10_133713_create_ownerslist_table.php](#source-file-073)
- [database/migrations/2025_12_11_061816_create_users_table.php](#source-file-074)
- [database/migrations/2025_12_14_100823_create_sessions_table.php](#source-file-075)
- [database/migrations/2026_03_17_074740_update_rentals_table_for_booking_flow.php](#source-file-076)
- [database/migrations/2026_03_29_121056_create_admins_table.php](#source-file-077)
- [database/migrations/2026_05_13_033227_create_personal_access_tokens_table.php](#source-file-078)
- [database/migrations/2026_10_05_000001_add_discount_and_qr_verification_to_rentals_table.php](#source-file-079)
- [database/migrations/2026_10_20_000001_add_terms_accepted_at_to_users_table.php](#source-file-080)
- [database/migrations/2026_10_20_000002_create_vehicle_maintenance_dates_table.php](#source-file-081)
- [database/migrations/2026_10_27_000001_create_clients_and_assign_existing_data.php](#source-file-082)
- [database/migrations/2026_11_03_000001_add_client_pickup_staff_rental_dates_and_subscription_reminders.php](#source-file-083)
- [database/migrations/2026_11_10_000001_create_notifications_table.php](#source-file-084)
- [database/seeders/DatabaseSeeder.php](#source-file-085)

### Frontend application (54 files)
- [resources/css/app.css](#source-file-086)
- [resources/css/system-theme.css](#source-file-087)
- [resources/css/user-mobile.css](#source-file-088)
- [resources/js/Admin/business.vue](#source-file-089)
- [resources/js/Admin/dashboard.vue](#source-file-090)
- [resources/js/Admin/login.vue](#source-file-091)
- [resources/js/Admin/ownerslist.vue](#source-file-092)
- [resources/js/Admin/rent.vue](#source-file-093)
- [resources/js/Admin/staff.vue](#source-file-094)
- [resources/js/Admin/vehicles.vue](#source-file-095)
- [resources/js/api.js](#source-file-096)
- [resources/js/app.js](#source-file-097)
- [resources/js/app.vue](#source-file-098)
- [resources/js/bootstrap.js](#source-file-099)
- [resources/js/components/admin/navbar.vue](#source-file-100)
- [resources/js/components/admin/sidebar.vue](#source-file-101)
- [resources/js/components/AvailabilityCalendar.vue](#source-file-102)
- [resources/js/components/BookingModal.vue](#source-file-103)
- [resources/js/components/NotificationBell.vue](#source-file-104)
- [resources/js/components/ThemeToggle.vue](#source-file-105)
- [resources/js/components/user/navbar.vue](#source-file-106)
- [resources/js/components/user/sidebar.vue](#source-file-107)
- [resources/js/components/VehicleCard.vue](#source-file-108)
- [resources/js/composables/useTheme.js](#source-file-109)
- [resources/js/Layouts/AdminLayout.vue](#source-file-110)
- [resources/js/Layouts/UserLayout.vue](#source-file-111)
- [resources/js/router.js](#source-file-112)
- [resources/js/SuperAdmin/clients.vue](#source-file-113)
- [resources/js/SuperAdmin/dashboard.vue](#source-file-114)
- [resources/js/SuperAdmin/login.vue](#source-file-115)
- [resources/js/user-mobile-main.js](#source-file-116)
- [resources/js/user-mobile-router.js](#source-file-117)
- [resources/js/User/login.vue](#source-file-118)
- [resources/js/User/receipts.vue](#source-file-119)
- [resources/js/User/signup.vue](#source-file-120)
- [resources/js/User/vehicles.vue](#source-file-121)
- [resources/views/admin/admin-login.blade.php](#source-file-122)
- [resources/views/admin/admindashboard.blade.php](#source-file-123)
- [resources/views/admin/billings.blade.php](#source-file-124)
- [resources/views/admin/ownerslist.blade.php](#source-file-125)
- [resources/views/admin/rent.blade.php](#source-file-126)
- [resources/views/admin/vehicles.blade.php](#source-file-127)
- [resources/views/app.blade.php](#source-file-128)
- [resources/views/emails/subscription-reminder.blade.php](#source-file-129)
- [resources/views/user/about-us.blade.php](#source-file-130)
- [resources/views/user/contact.blade.php](#source-file-131)
- [resources/views/user/dashboard.blade.php](#source-file-132)
- [resources/views/user/login.blade.php](#source-file-133)
- [resources/views/user/profile.blade.php](#source-file-134)
- [resources/views/user/receipts.blade.php](#source-file-135)
- [resources/views/user/services.blade.php](#source-file-136)
- [resources/views/user/signup.blade.php](#source-file-137)
- [resources/views/user/vehicles.blade.php](#source-file-138)
- [resources/views/welcome.blade.php](#source-file-139)

### Public entry points (21 files)
- [public/assets/css/admindashboard.css](#source-file-140)
- [public/assets/css/adminlogin.css](#source-file-141)
- [public/assets/css/billings.css](#source-file-142)
- [public/assets/css/customers.css](#source-file-143)
- [public/assets/css/ownerslist.css](#source-file-144)
- [public/assets/css/rentturn.css](#source-file-145)
- [public/assets/css/user/about-us.css](#source-file-146)
- [public/assets/css/user/contact.css](#source-file-147)
- [public/assets/css/user/dashboard.css](#source-file-148)
- [public/assets/css/user/login.css](#source-file-149)
- [public/assets/css/user/profile.css](#source-file-150)
- [public/assets/css/user/receipts.css](#source-file-151)
- [public/assets/css/user/services.css](#source-file-152)
- [public/assets/css/user/signup.css](#source-file-153)
- [public/assets/css/user/vehicles.css](#source-file-154)
- [public/assets/css/vehicles.css](#source-file-155)
- [public/assets/js/login.js](#source-file-156)
- [public/assets/js/sidebar.js](#source-file-157)
- [public/assets/js/user/dashboard.js](#source-file-158)
- [public/assets/js/user/login.js](#source-file-159)
- [public/index.php](#source-file-160)

### Android customer app (20 files)
- [android-user/index.html](#source-file-161)
- [android/app/build.gradle](#source-file-162)
- [android/app/src/androidTest/java/com/getcapacitor/myapp/ExampleInstrumentedTest.java](#source-file-163)
- [android/app/src/main/AndroidManifest.xml](#source-file-164)
- [android/app/src/main/java/com/carrent/customer/MainActivity.java](#source-file-165)
- [android/app/src/main/res/drawable-v24/ic_launcher_foreground.xml](#source-file-166)
- [android/app/src/main/res/drawable/ic_launcher_background.xml](#source-file-167)
- [android/app/src/main/res/layout/activity_main.xml](#source-file-168)
- [android/app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml](#source-file-169)
- [android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml](#source-file-170)
- [android/app/src/main/res/values/ic_launcher_background.xml](#source-file-171)
- [android/app/src/main/res/values/strings.xml](#source-file-172)
- [android/app/src/main/res/values/styles.xml](#source-file-173)
- [android/app/src/main/res/xml/config.xml](#source-file-174)
- [android/app/src/main/res/xml/file_paths.xml](#source-file-175)
- [android/app/src/test/java/com/getcapacitor/myapp/ExampleUnitTest.java](#source-file-176)
- [android/build.gradle](#source-file-177)
- [android/gradle.properties](#source-file-178)
- [android/gradle/wrapper/gradle-wrapper.properties](#source-file-179)
- [android/settings.gradle](#source-file-180)

### Tests (3 files)
- [tests/Feature/ExampleTest.php](#source-file-181)
- [tests/TestCase.php](#source-file-182)
- [tests/Unit/ExampleTest.php](#source-file-183)

## Source listings

## Backend application

<a id="source-file-001"></a>
### 001 app/Console/Commands/SendSubscriptionReminders.php

```php
<?php

namespace App\Console\Commands;

use App\Mail\SubscriptionReminderMail;
use App\Models\Client;
use App\Models\SubscriptionReminder;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Mail;
use Throwable;

class SendSubscriptionReminders extends Command
{
    protected $signature = 'subscriptions:send-reminders';

    protected $description = 'Send scheduled subscription renewal reminders to client businesses';

    public function handle(): int
    {
        $timezone = config('rental.timezone', 'Asia/Manila');
        $today = now($timezone)->startOfDay();
        $sent = 0;
        $failed = 0;

        Client::query()
            ->where('status', 'active')
            ->whereNotNull('contact_email')
            ->whereNotNull('subscription_due_at')
            ->orderBy('id')
            ->chunkById(100, function ($clients) use ($today, &$sent, &$failed): void {
                foreach ($clients as $client) {
                    $client->refreshSubscriptionStatus();
                    $dueAtStored = $client->subscription_due_at;
                    if (!$dueAtStored) {
                        continue;
                    }
                    $dueAt = $dueAtStored->copy()->timezone($timezone);
                    $graceEndsAt = $client->grace_ends_at?->copy()->timezone($timezone);

                    $reminderType = null;
                    if ($client->subscription_status === 'active' && $dueAt->isSameDay($today->copy()->addDays(7))) {
                        $reminderType = 'before_due';
                    } elseif ($dueAt->isSameDay($today)) {
                        $reminderType = 'due_today';
                    } elseif (
                        $client->subscription_status === 'past_due'
                        && $graceEndsAt
                        && $graceEndsAt->isSameDay($today->copy()->addDays(3))
                    ) {
                        $reminderType = 'grace_period';
                    }

                    if (!$reminderType) {
                        continue;
                    }

                    $reminder = SubscriptionReminder::firstOrCreate(
                        [
                            'client_id' => $client->id,
                            'subscription_due_at' => $dueAtStored->format('Y-m-d H:i:s'),
                            'reminder_type' => $reminderType,
                        ],
                        ['sent_at' => null]
                    );

                    if ($reminder->sent_at) {
                        continue;
                    }

                    try {
                        Mail::to($client->contact_email)->send(new SubscriptionReminderMail($client, $reminderType));
                        $reminder->update(['sent_at' => now(), 'last_error' => null]);
                        $sent++;
                    } catch (Throwable $exception) {
                        $reminder->update(['last_error' => mb_substr($exception->getMessage(), 0, 5000)]);
                        report($exception);
                        $failed++;
                    }
                }
            });

        $this->info("Subscription reminders sent: {$sent}; failed: {$failed}.");
        return $failed > 0 ? self::FAILURE : self::SUCCESS;
    }
}
```

<a id="source-file-002"></a>
### 002 app/Http/Controllers/AdminAuthController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class AdminAuthController extends Controller
{
    public function login(Request $request)
    {
        $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        $admin = Admin::where('email', $request->email)
            ->whereIn('role', ['admin', 'staff'])
            ->where('is_active', true)
            ->first();

        if (!$admin || !Hash::check($request->password, $admin->password)) {
            return response()->json([
                'message' => 'Invalid email or password.',
            ], 401);
        }

        // 🔑 CREATE TOKEN (IMPORTANT)
        $token = $admin->createToken($admin->role . '-token', ['admin'])->plainTextToken;
        return response()->json([
            'message' => 'Login successful.',
            'token' => $token,
            'admin' => [
                'id' => $admin->id,
                'name' => $admin->name,
                'email' => $admin->email,
                'role' => $admin->role ?? 'admin',
                'client_id' => $admin->client_id,
            ],
            'client' => $admin->client ? [
                'name' => $admin->client->name,
                'slug' => $admin->client->slug,
                'pickup_address' => $admin->client->pickup_address,
                'pickup_phone' => $admin->client->pickup_phone,
                'subscription_status' => $admin->client->refreshSubscriptionStatus()->subscription_status,
                'subscription_due_at' => $admin->client->subscription_due_at,
                'grace_ends_at' => $admin->client->grace_ends_at,
            ] : null,
        ]);
    }

    // OPTIONAL: logout
    public function logout(Request $request)
    {
        if (!($request->user() instanceof Admin)) {
            return response()->json(['message' => 'Admin access required.'], 403);
        }

        $token = $request->user()->currentAccessToken();
        if ($token && method_exists($token, 'delete')) {
            $token->delete();
        }

        return response()->json([
            'message' => 'Logged out successfully'
        ]);
    }
}
```

<a id="source-file-003"></a>
### 003 app/Http/Controllers/AdminStaffController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class AdminStaffController extends Controller
{
    public function index(Request $request)
    {
        $staff = Admin::query()
            ->where('client_id', $request->user()->client_id)
            ->where('role', 'staff')
            ->orderBy('name')
            ->get(['id', 'name', 'email', 'is_active', 'created_at']);

        return response()->json(['success' => true, 'staff' => $staff]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:160'],
            'email' => ['required', 'email', 'max:255', Rule::unique('admins', 'email')],
            'password' => ['required', 'string', 'min:12', 'confirmed'],
        ]);

        $staff = Admin::create([
            'client_id' => $request->user()->client_id,
            'name' => trim($validated['name']),
            'email' => strtolower($validated['email']),
            'password' => Hash::make($validated['password']),
            'role' => 'staff',
            'is_active' => true,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Staff account created. Share the login details with the staff member securely.',
            'staff' => $staff->only(['id', 'name', 'email', 'is_active', 'created_at']),
        ], 201);
    }

    public function update(Request $request, int $id)
    {
        $validated = $request->validate(['is_active' => ['required', 'boolean']]);
        $staff = Admin::query()
            ->where('client_id', $request->user()->client_id)
            ->where('role', 'staff')
            ->findOrFail($id);

        if (!$validated['is_active']) {
            $staff->tokens()->delete();
        }

        $staff->update(['is_active' => $validated['is_active']]);

        return response()->json([
            'success' => true,
            'message' => $staff->is_active ? 'Staff account enabled.' : 'Staff account disabled and signed out.',
            'staff' => $staff->only(['id', 'name', 'email', 'is_active', 'created_at']),
        ]);
    }
}
```

<a id="source-file-004"></a>
### 004 app/Http/Controllers/BillingController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Billing;
use Illuminate\Http\Request;

class BillingController extends Controller
{
    public function index()
    {
        $billings = Billing::orderBy('id', 'desc')->get();
        return view('admin.billings', compact('billings'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'customer' => 'required|string|max:255',
            'vehicle' => 'required|string|max:255',
            'total_amount' => 'required|numeric',
            'bill_date' => 'required|date',
        ]);

        Billing::create($request->all());
        return redirect()->route('billing.index')->with('success', 'Billing added successfully.');
    }

    public function destroy($billing)
{
    if (!$billing instanceof \App\Models\Billing) {
        $billing = \App\Models\Billing::findOrFail($billing);
    }

    $billing->delete();

    return redirect()->back()->with('success', 'Billing deleted!');
}

}
```

<a id="source-file-005"></a>
### 005 app/Http/Controllers/BusinessProfileController.php

```php
<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class BusinessProfileController extends Controller
{
    public function show(Request $request)
    {
        return response()->json(['success' => true, 'business' => $this->publicDetails($request->user()->client)]);
    }

    public function update(Request $request)
    {
        $validated = $request->validate([
            'contact_email' => ['required', 'email', 'max:255'],
            'pickup_address' => ['required', 'string', 'max:255'],
            'pickup_phone' => ['required', 'string', 'max:50'],
            'pickup_instructions' => ['nullable', 'string', 'max:2000'],
        ]);

        $client = $request->user()->client;
        $client->update([
            'contact_email' => strtolower($validated['contact_email']),
            'pickup_address' => trim($validated['pickup_address']),
            'pickup_phone' => trim($validated['pickup_phone']),
            'pickup_instructions' => isset($validated['pickup_instructions'])
                ? trim($validated['pickup_instructions']) ?: null
                : null,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Business pickup and contact details saved.',
            'business' => $this->publicDetails($client->fresh()),
        ]);
    }

    private function publicDetails($client): array
    {
        return [
            'name' => $client->name,
            'contact_email' => $client->contact_email,
            'pickup_address' => $client->pickup_address,
            'pickup_phone' => $client->pickup_phone,
            'pickup_instructions' => $client->pickup_instructions,
        ];
    }
}
```

<a id="source-file-006"></a>
### 006 app/Http/Controllers/ClientDirectoryController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Client;

class ClientDirectoryController extends Controller
{
    public function index()
    {
        $clients = Client::where('status', 'active')
            ->orderBy('name')
            ->get(['name', 'slug', 'pickup_address', 'pickup_phone']);

        return response()->json(['success' => true, 'clients' => $clients]);
    }
}
```

<a id="source-file-007"></a>
### 007 app/Http/Controllers/Controller.php

```php
<?php

namespace App\Http\Controllers;

abstract class Controller
{
    //
}
```

<a id="source-file-008"></a>
### 008 app/Http/Controllers/DashboardController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Vehicle;
use App\Models\Rental;
use App\Models\User;
use Illuminate\Support\Facades\DB;

class DashboardController extends Controller
{
    public function index(\Illuminate\Http\Request $request)
    {
        $clientId = $request->user()->client_id;
        $client = $request->user()->client;

        // Vehicle stats
        $totalCars = Vehicle::where('client_id', $clientId)->count();
        $availableCars = Vehicle::where('client_id', $clientId)->whereRaw('LOWER(status) = ?', ['available'])->count();
        $rentedCars = Vehicle::where('client_id', $clientId)->whereRaw('LOWER(status) = ?', ['rented'])->count();

        // Customer stats
        $totalCustomers = User::where('client_id', $clientId)->count();

        // Booking stats
        $bookingCountsRaw = Rental::where('client_id', $clientId)
            ->selectRaw('LOWER(status) as status, COUNT(*) as count')
            ->groupBy(DB::raw('LOWER(status)'))
            ->get();

        // Ensure all statuses exist, default to 0
        $bookingCounts = [
            'approved' => 0,
            'pending'  => 0,
            'denied'   => 0,
        ];

        foreach ($bookingCountsRaw as $row) {
            $status = strtolower($row->status);
            if (array_key_exists($status, $bookingCounts)) {
                $bookingCounts[$status] = $row->count;
            }
        }

        return response()->json([
            'success' => true,
            'data' => [
                'client' => [
                    'name' => $client->name,
                    'pickup_address' => $client->pickup_address,
                    'pickup_phone' => $client->pickup_phone,
                    'subscription_status' => $client->refreshSubscriptionStatus()->subscription_status,
                    'subscription_due_at' => $client->subscription_due_at,
                    'grace_ends_at' => $client->grace_ends_at,
                ],
                // Top 4 stats for boxes
                'stats' => [
                    ['title' => 'Total Cars', 'value' => $totalCars],
                    ['title' => 'Available Cars', 'value' => $availableCars],
                    ['title' => 'Rented Cars', 'value' => $rentedCars],
                    ['title' => 'Total Customers', 'value' => $totalCustomers],
                ],

                // Booking status for pie chart
                'bookings' => $bookingCounts,
            ],
        ]);
    }
}
```

<a id="source-file-009"></a>
### 009 app/Http/Controllers/LoginController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class LoginController extends Controller
{
    public function login(Request $request)
    {
        $validated = $request->validate([
            'email' => 'required|email',
            'password' => 'required|string',
        ]);

        $user = User::where('email', $validated['email'])->first();

        if (!$user || !Hash::check($validated['password'], $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid email or password.',
            ], 401);
        }

        return response()->json([
            'success' => true,
            'message' => 'Login successful.',
            'redirect' => '/user/vehicles',
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
            ],
        ]);
    }
}
```

<a id="source-file-010"></a>
### 010 app/Http/Controllers/NotificationController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use App\Models\SubscriptionReminder;
use App\Notifications\InAppNotification;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class NotificationController extends Controller
{
    public function index(Request $request)
    {
        $actor = $request->user();

        if ($actor instanceof Admin) {
            $this->createSubscriptionDueNotice($actor);
        }

        $notifications = $actor->notifications()
            ->latest('created_at')
            ->limit(30)
            ->get()
            ->map(fn ($notification) => [
                'id' => $notification->id,
                'data' => $notification->data,
                'read_at' => $notification->read_at,
                'created_at' => $notification->created_at,
            ]);

        return response()->json([
            'success' => true,
            'notifications' => $notifications,
            'unread_count' => $actor->unreadNotifications()->count(),
        ]);
    }

    public function markRead(Request $request, string $notification)
    {
        $item = $request->user()->notifications()->whereKey($notification)->firstOrFail();
        $item->markAsRead();

        return response()->json(['success' => true]);
    }

    public function markAllRead(Request $request)
    {
        $request->user()->unreadNotifications()->update(['read_at' => now()]);

        return response()->json(['success' => true]);
    }

    private function createSubscriptionDueNotice(Admin $viewer): void
    {
        $client = $viewer->client;
        if (!$client || $client->status !== 'active' || !$client->subscription_due_at) {
            return;
        }

        $timezone = config('rental.timezone', 'Asia/Manila');
        $today = now($timezone)->startOfDay();
        $dueDate = $client->subscription_due_at->copy()->timezone($timezone)->startOfDay();

        if ($dueDate->lt($today) || $dueDate->gt($today->copy()->addDays(7))) {
            return;
        }

        $daysUntilDue = (int) $today->diffInDays($dueDate);
        $reminder = SubscriptionReminder::firstOrCreate(
            [
                'client_id' => $client->id,
                'subscription_due_at' => $client->subscription_due_at->format('Y-m-d H:i:s'),
                'reminder_type' => 'admin_due_'.$daysUntilDue.'d',
            ],
            ['sent_at' => null]
        );

        if ($reminder->sent_at) {
            return;
        }

        DB::transaction(function () use ($client, $daysUntilDue, $reminder, $dueDate): void {
            $lockedReminder = SubscriptionReminder::query()
                ->whereKey($reminder->getKey())
                ->lockForUpdate()
                ->first();

            if (!$lockedReminder || $lockedReminder->sent_at) {
                return;
            }

            $daysText = $daysUntilDue === 0
                ? 'today'
                : 'in '.$daysUntilDue.' '.($daysUntilDue === 1 ? 'day' : 'days');
            $dueLabel = $dueDate->format('F j, Y');

            Admin::query()
                ->where('client_id', $client->id)
                ->where('role', 'admin')
                ->where('is_active', true)
                ->get()
                ->each(fn (Admin $admin) => $admin->notify(new InAppNotification([
                    'type' => 'subscription_due',
                    'title' => 'Subscription due '.$daysText,
                    'message' => 'Your '.$client->plan.' subscription for '.$client->name.' is due '.$daysText.' ('.$dueLabel.').',
                    'url' => '/admin/business',
                ])));

            $lockedReminder->update(['sent_at' => now(), 'last_error' => null]);
        });
    }
}
```

<a id="source-file-011"></a>
### 011 app/Http/Controllers/OwnerController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;

class OwnerController extends Controller
{
    // Get all customers / owners
    public function index(Request $request)
    {
        $search = $request->query('search', '');

        $owners = User::where('client_id', $request->user()->client_id)
            ->when($search, function ($query) use ($search) {
                $query->where(function ($searchQuery) use ($search) {
                    $searchQuery->where('name', 'like', "%{$search}%")
                        ->orWhere('email', 'like', "%{$search}%")
                        ->orWhere('license', 'like', "%{$search}%")
                        ->orWhere('contact', 'like', "%{$search}%");
                });
            })
            ->select('id', 'name as full_name', 'contact as contact_no', 'address', 'license as license_no', 'created_at')
            ->orderBy('id', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $owners
        ]);
    }

    // Delete an owner
    public function destroy(Request $request, $id)
    {
        $owner = User::where('client_id', $request->user()->client_id)->find($id);
        if (!$owner) {
            return response()->json(['success' => false, 'message' => 'Owner not found'], 404);
        }

        $owner->delete();

        return response()->json(['success' => true, 'message' => 'Owner deleted successfully']);
    }
}
```

<a id="source-file-012"></a>
### 012 app/Http/Controllers/ProfileController.php

```php
<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Owner;
use App\Models\Rental;
use App\Models\Vehicle;
use Illuminate\Support\Facades\Auth;

class ProfileController extends Controller
{
    // SHOW PROFILE PAGE
   public function index(Request $request)
    {
        $vehicle = null;

        if ($request->has('vehicle_id')) {
            $vehicle = Vehicle::find($request->vehicle_id);
        }

        return view('user.profile', compact('vehicle'));
    }

    // SAVE PROFILE + BOOKING
    public function storeAndBook(Request $request)
    {
        // Validate inputs including vehicle_id
        $request->validate([
            'first_name'     => 'required|string|max:255',
            'middle_name'    => 'nullable|string|max:255',
            'last_name'      => 'required|string|max:255',
            'gender'         => 'required|in:M,F',
            'birthdate'      => 'required|date',
            'address'        => 'required|string|max:500',
            'contact'        => 'required|string|max:20',
            'license_number' => 'nullable|string|max:50',
            'vehicle_id'     => 'required|exists:vehicles,id',
            'pickup_date'    => 'required|date',
            'pickup_time'    => 'required',
            'rental_type'    => 'required|string',
        ]);

        // Create owner
        $owner = Owner::create([
            'full_name'   => trim($request->first_name . ' ' . $request->middle_name . ' ' . $request->last_name),
            'gender'      => $request->gender,
            'birthdate'   => $request->birthdate,
            'address'     => $request->address,
            'contact_no'  => $request->contact,
            'license_no'  => $request->license_number,
            'status'      => 'Pending',
        ]);

        // Combine pickup date and time into datetime string for rental_start
        $rentalStart = $request->pickup_date . ' ' . $request->pickup_time . ':00';

        // Create rental
        Rental::create([
            'customer_id'  => $owner->id,
            'vehicle_id'   => $request->vehicle_id,
            'rental_type'  => $request->rental_type,
            'rental_start' => $rentalStart,
            'status'       => 'pending',
        ]);

        return back()->with('success', true);
    }
}
```

<a id="source-file-013"></a>
### 013 app/Http/Controllers/RentalController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Rental;
use App\Models\Admin;
use App\Models\User;
use App\Models\Vehicle;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Carbon;
use Illuminate\Validation\ValidationException;
use Illuminate\Validation\Rule;
use App\Support\VehicleAvailabilityCalendar;
use App\Support\SupabaseStorage;
use App\Notifications\InAppNotification;
use Illuminate\Support\Str;
use Throwable;

class RentalController extends Controller
{
    /* ================= CREATE RENTAL ================= */
    public function store(Request $request)
    {
        $user = $request->user();
        if (!$user) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 401);
        }

        $validated = $request->validate([
            'vehicle_id' => ['required', 'integer', Rule::exists('vehicles', 'id')->where('client_id', $user->client_id)],
            'rental_start' => ['required', 'date', 'after_or_equal:today'],
            'rental_end' => ['required', 'date', 'after:rental_start'],
            'proof_file' => 'required|file|mimes:jpg,jpeg,png,pdf,doc,docx|max:10240',
            'discount_type' => 'nullable|in:senior,pwd',
        ]);

        $start = Carbon::parse($validated['rental_start']);
        $end = Carbon::parse($validated['rental_end']);
        $durationDays = (int) $start->copy()->startOfDay()->diffInDays($end->copy()->startOfDay());
        if ($durationDays < 1 || $durationDays > 30) {
            throw ValidationException::withMessages(['rental_end' => 'Choose a rental duration from 1 to 30 days.']);
        }

        $proofFile = $request->file('proof_file');
        $storage = app(SupabaseStorage::class);
        if ($storage->configured()) {
            $proofPath = 'proofs/'.$user->client_id.'/'.$user->id.'/'.Str::uuid().'.'.$proofFile->getClientOriginalExtension();
            $storage->upload($proofFile, config('services.supabase.proof_bucket'), $proofPath);
        } else {
            $proofPath = $proofFile->store('rental_receipts', 'public');
        }
        try {
            $rental = DB::transaction(function () use ($user, $validated, $start, $end, $durationDays, $proofPath) {
                $vehicle = Vehicle::where('client_id', $user->client_id)
                    ->whereKey($validated['vehicle_id'])
                    ->lockForUpdate()
                    ->firstOrFail();

                if (strcasecmp($vehicle->status, 'Available') !== 0) {
                    throw ValidationException::withMessages(['vehicle_id' => 'This vehicle is not available for booking.']);
                }

                $availability = app(VehicleAvailabilityCalendar::class);
                if ($availability->hasMaintenanceConflict($vehicle, $start, $end)) {
                    throw ValidationException::withMessages(['rental_start' => 'This vehicle has maintenance during the selected rental dates. Choose another date or duration.']);
                }
                if ($availability->hasBookingConflict($user->client_id, $vehicle->id, $start, $end)) {
                    throw ValidationException::withMessages(['rental_start' => 'This vehicle is already booked during part of the selected rental dates. Choose another date or duration.']);
                }

                $client = $user->client;
                $dailyRate = (float) $vehicle->rate;
                return Rental::create([
                    'client_id' => $user->client_id,
                    'user_id' => $user->id,
                    'vehicle_id' => $vehicle->id,
                    'rental_start' => $start,
                    'rental_end' => $end,
                    'daily_rate' => $dailyRate,
                    'total_amount' => round($dailyRate * $durationDays, 2),
                    'pickup_address' => $client?->pickup_address,
                    'pickup_phone' => $client?->pickup_phone,
                    'pickup_instructions' => $client?->pickup_instructions,
                    'proof_file' => $proofPath,
                    'status' => 'pending',
                    'discount_type' => $validated['discount_type'] ?? null,
                    'discount_status' => !empty($validated['discount_type']) ? 'pending' : 'none',
                    'discount_percent' => !empty($validated['discount_type'])
                        ? max(0, min(100, (float) config('rental.senior_pwd_discount_percent', 20)))
                        : 0,
                ]);
            });
        } catch (Throwable $exception) {
            if ($storage->configured()) {
                try {
                    $storage->delete(config('services.supabase.proof_bucket'), $proofPath);
                } catch (Throwable $cleanupException) {
                    report($cleanupException);
                }
            } else {
                Storage::disk('public')->delete($proofPath);
            }
            throw $exception;
        }

        $this->notifyBusinessTeamOfBooking($rental);

        return response()->json([
            'success' => true,
            'message' => 'Rental submitted successfully',
            'rental' => $rental
        ]);
    }

    /* ================= USER RENTALS ================= */
    public function userRentals(Request $request)
    {
        $user = $request->user();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized'
            ], 401);
        }

        $rentals = Rental::with('vehicle')
            ->where('client_id', $user->client_id)
            ->where('user_id', $user->id)
            ->latest()
            ->get();

        return response()->json([
            'success' => true,
            'rentals' => $rentals->map(function ($rental) {

                $dateObj = $rental->rental_start
                    ? Carbon::parse($rental->rental_start)
                    : null;

                return [
                    'id' => $rental->id,

                    // vehicle info
                    'vehicle' => trim(
                        ($rental->vehicle->brand ?? '') . ' ' .
                        ($rental->vehicle->model ?? '')
                    ),

                    'rate' => (float) ($rental->daily_rate ?? $rental->vehicle->rate ?? 0),
                    'rental_end' => $rental->rental_end,
                    'days' => $this->rentalDays($rental),
                    'total_amount' => $this->rentalTotal($rental),
                    'final_amount' => $this->rentalFinalTotal($rental),
                    'pickup_address' => $rental->pickup_address,
                    'pickup_phone' => $rental->pickup_phone,
                    'pickup_instructions' => $rental->pickup_instructions,
                    'status' => $rental->status,
                    'discount_type' => $rental->discount_type,
                    'discount_status' => $rental->discount_status,
                    'discount_percent' => (float) $rental->discount_percent,
                    'discount_amount' => (float) $rental->discount_amount,
                    'estimated_discount_per_day' => $rental->discount_type
                        && $rental->discount_status === 'pending'
                            ? round(
                                (float) ($rental->daily_rate ?? $rental->vehicle->rate ?? 0)
                                    * ((float) $rental->discount_percent / 100),
                                2
                            )
                            : (float) $rental->discount_amount,
                    'qr_payload' => $rental->status === 'approved' && !$rental->returned_at
                        ? $this->makeQrPayload($rental)
                        : null,
                    'qr_verified_at' => $rental->qr_verified_at,
                    'returned_at' => $rental->returned_at,

                    // proof file
                    'proof_file' => $rental->proof_file
                        ? basename($rental->proof_file)
                        : null,

                    'proof_url' => $this->proofUrl($rental->proof_file),

                    // formatted date/time
                    'date' => $dateObj ? $dateObj->format('Y-m-d') : null,
                    'time' => $dateObj ? $dateObj->format('H:i') : null,

                    'rental_start' => $rental->rental_start,
                ];
            }),
        ]);
    }

    public function adminRentals(Request $request)
{
    $rentals = Rental::where('client_id', $request->user()->client_id)->with(['user', 'vehicle'])->latest()->get();

    return response()->json([
        'success' => true,
        'rentals' => $rentals->map(function ($rental) {
            return [
                'id' => $rental->id,

                'customer' => $rental->user->name ?? 'N/A',

                'vehicle' => trim(
                    ($rental->vehicle->brand ?? '') . ' ' .
                    ($rental->vehicle->model ?? '')
                ),

                'rental_start' => $rental->rental_start,
                'vehicle_id' => $rental->vehicle_id,
                'maintenance_conflict' => $rental->vehicle
                    ? app(VehicleAvailabilityCalendar::class)->hasMaintenanceConflict(
                        $rental->vehicle,
                        Carbon::parse($rental->rental_start),
                        Carbon::parse($rental->rental_end ?? Carbon::parse($rental->rental_start)->copy()->addDay())
                    )
                    : false,
                'status' => $rental->status,
                'rate' => (float) ($rental->daily_rate ?? $rental->vehicle->rate ?? 0),
                'rental_end' => $rental->rental_end,
                'days' => $this->rentalDays($rental),
                'total_amount' => $this->rentalTotal($rental),
                'pickup_address' => $rental->pickup_address,
                'pickup_phone' => $rental->pickup_phone,
                'pickup_instructions' => $rental->pickup_instructions,
                'discount_type' => $rental->discount_type,
                'discount_status' => $rental->discount_status,
                'discount_percent' => (float) $rental->discount_percent,
                'discount_amount' => (float) $rental->discount_amount,
                'qr_verified_at' => $rental->qr_verified_at,
                'returned_at' => $rental->returned_at,

                'proof_file' => $rental->proof_file
                    ? basename($rental->proof_file)
                    : null,

                'proof_url' => $this->proofUrl($rental->proof_file),
            ];
        }),
    ]);
}
    /* ================= APPROVE RENTAL ================= */
    public function approve(Request $request, $id)
    {
        $clientId = $request->user()->client_id;
        $rental = DB::transaction(function () use ($clientId, $id) {
            $rental = Rental::where('client_id', $clientId)->lockForUpdate()->findOrFail($id);
            if ($rental->status !== 'pending') {
                throw ValidationException::withMessages(['rental' => 'Only pending bookings can be approved.']);
            }

            $vehicle = Vehicle::where('client_id', $clientId)->whereKey($rental->vehicle_id)->lockForUpdate()->first();
            $start = Carbon::parse($rental->rental_start);
            $end = Carbon::parse($rental->rental_end ?? $start->copy()->addDay());
            $availability = app(VehicleAvailabilityCalendar::class);
            if (!$vehicle || strcasecmp($vehicle->status, 'Available') !== 0
                || $availability->hasMaintenanceConflict($vehicle, $start, $end)) {
                throw ValidationException::withMessages(['rental' => 'This booking conflicts with vehicle availability or maintenance. Resolve the conflict first.']);
            }
            if ($availability->hasBookingConflict($clientId, $vehicle->id, $start, $end, $rental->id)) {
                throw ValidationException::withMessages(['rental' => 'Another active booking overlaps these dates. Resolve the conflict first.']);
            }

            $rental->update(['status' => 'approved']);
            return $rental->fresh(['user', 'vehicle']);
        });

        $vehicleName = trim(($rental->vehicle?->brand ?? '').' '.($rental->vehicle?->model ?? '')) ?: 'your vehicle';
        $this->notifyCustomerOfBookingChange(
            $rental,
            'booking_approved',
            'Booking approved',
            'Your booking for '.$vehicleName.' has been approved.',
        );

        return response()->json([
            'success' => true,
            'message' => 'Rental approved'
        ]);
    }

    public function resolveMaintenance(Request $request, $id)
    {
        if (!($request->user() instanceof Admin)) {
            return response()->json(['message' => 'Admin access required.'], 403);
        }

        $validated = $request->validate([
            'action' => 'required|in:reschedule,reassign,cancel',
            'customer_acknowledged' => 'nullable|accepted',
            'customer_notified' => 'nullable|accepted',
            'rental_start' => 'required_if:action,reschedule|nullable|date|after_or_equal:today',
            'vehicle_id' => 'required_if:action,reassign|nullable|exists:vehicles,id',
        ]);
        if (in_array($validated['action'], ['reschedule', 'reassign'], true) && !$request->boolean('customer_acknowledged')) {
            throw ValidationException::withMessages(['customer_acknowledged' => 'Confirm the customer agreed to this change.']);
        }
        if ($validated['action'] === 'cancel' && !$request->boolean('customer_notified')) {
            throw ValidationException::withMessages(['customer_notified' => 'Confirm the customer has been notified before cancelling.']);
        }

        $clientId = $request->user()->client_id;
        $rental = DB::transaction(function () use ($validated, $id, $clientId) {
            $rental = Rental::where('client_id', $clientId)->with('vehicle')->lockForUpdate()->findOrFail($id);
            if (!in_array($rental->status, ['pending', 'approved'], true) || $rental->qr_verified_at || $rental->returned_at) {
                throw ValidationException::withMessages(['rental' => 'Only bookings awaiting pickup can be resolved this way.']);
            }
            $availability = app(VehicleAvailabilityCalendar::class);
            $oldStart = Carbon::parse($rental->rental_start);
            $oldEnd = Carbon::parse($rental->rental_end ?? $oldStart->copy()->addDay());
            if (!$rental->vehicle || !$availability->hasMaintenanceConflict($rental->vehicle, $oldStart, $oldEnd)) {
                throw ValidationException::withMessages(['rental' => 'This booking no longer conflicts with a maintenance date. Refresh the list.']);
            }

            if ($validated['action'] === 'cancel') {
                $rental->update(['status' => 'denied']);
                return $rental->fresh(['vehicle']);
            }

            if ($validated['action'] === 'reschedule') {
                $newDateTime = Carbon::parse($validated['rental_start']);
                $vehicleId = $rental->vehicle_id;
            } else {
                $newDateTime = Carbon::parse($rental->rental_start);
                $vehicleId = (int) $validated['vehicle_id'];
            }

            $target = Vehicle::where('client_id', $clientId)->whereKey($vehicleId)->lockForUpdate()->firstOrFail();
            $durationSeconds = max(1, (int) $oldStart->diffInSeconds($oldEnd));
            $newEnd = $newDateTime->copy()->addSeconds($durationSeconds);
            if (strcasecmp($target->status, 'Available') !== 0
                || $availability->hasMaintenanceConflict($target, $newDateTime, $newEnd)
                || $availability->hasBookingConflict($clientId, $target->id, $newDateTime, $newEnd, $rental->id)) {
                throw ValidationException::withMessages(['vehicle_id' => 'That vehicle is not available on the selected date.']);
            }

            $rental->update(['vehicle_id' => $target->id, 'rental_start' => $newDateTime, 'rental_end' => $newEnd]);
            return $rental->fresh(['vehicle']);
        });

        if ($validated['action'] === 'cancel') {
            $this->notifyCustomerOfBookingChange(
                $rental,
                'booking_denied',
                'Booking cancelled',
                'Your booking was cancelled because of a vehicle maintenance conflict. Please contact the rental business if you need help.',
            );
        } else {
            $vehicleName = trim(($rental->vehicle?->brand ?? '').' '.($rental->vehicle?->model ?? '')) ?: 'your replacement vehicle';
            $newDate = Carbon::parse($rental->rental_start)->format('M j, Y g:i A');
            $this->notifyCustomerOfBookingChange(
                $rental,
                'booking_changed',
                'Booking updated',
                'Your booking has been updated to '.$vehicleName.' on '.$newDate.'.',
            );
        }

        return response()->json(['success' => true, 'message' => 'Maintenance conflict resolved.', 'rental_id' => $rental->id]);
    }

    /* ================= DENY RENTAL ================= */
    public function deny(Request $request, $id)
    {
        $clientId = $request->user()->client_id;
        $rental = DB::transaction(function () use ($clientId, $id) {
            $rental = Rental::where('client_id', $clientId)
                ->lockForUpdate()
                ->with(['user', 'vehicle'])
                ->findOrFail($id);

            if ($rental->status !== 'pending') {
                throw ValidationException::withMessages(['rental' => 'Only pending booking requests can be denied.']);
            }

            $rental->update(['status' => 'denied']);

            return $rental->fresh(['user', 'vehicle']);
        });

        $vehicleName = trim(($rental->vehicle?->brand ?? '').' '.($rental->vehicle?->model ?? '')) ?: 'your vehicle';
        $this->notifyCustomerOfBookingChange(
            $rental,
            'booking_denied',
            'Booking not approved',
            'Your booking request for '.$vehicleName.' was not approved. Please contact the rental business if you need more information.',
        );

        return response()->json([
            'success' => true,
            'message' => 'Rental denied'
        ]);
    }

    private function notifyBusinessTeamOfBooking(Rental $rental): void
    {
        try {
            $rental->loadMissing(['user', 'vehicle']);
            $customerName = $rental->user?->name ?? 'A customer';
            $vehicleName = trim(($rental->vehicle?->brand ?? '').' '.($rental->vehicle?->model ?? '')) ?: 'a vehicle';
            $start = Carbon::parse($rental->rental_start)->format('M j, Y');
            $end = Carbon::parse($rental->rental_end ?? $rental->rental_start)->format('M j, Y');

            Admin::query()
                ->where('client_id', $rental->client_id)
                ->whereIn('role', ['admin', 'staff'])
                ->where('is_active', true)
                ->get()
                ->each(fn (Admin $admin) => $admin->notify(new InAppNotification([
                    'type' => 'booking_request',
                    'title' => 'New booking request',
                    'message' => $customerName.' requested '.$vehicleName.' from '.$start.' to '.$end.'.',
                    'url' => '/admin/rent',
                    'rental_id' => $rental->id,
                ])));
        } catch (Throwable $exception) {
            report($exception);
        }
    }

    private function notifyCustomerOfBookingChange(
        Rental $rental,
        string $type,
        string $title,
        string $message,
    ): void {
        try {
            $customer = $rental->user ?? User::where('client_id', $rental->client_id)->find($rental->user_id);
            $customer?->notify(new InAppNotification([
                'type' => $type,
                'title' => $title,
                'message' => $message,
                'url' => '/user/receipts',
                'rental_id' => $rental->id,
            ]));
        } catch (Throwable $exception) {
            report($exception);
        }
    }

    /* ================= ADMIN QR PICKUP VERIFICATION ================= */
    public function verifyQr(Request $request)
    {
        if (!($request->user() instanceof Admin)) {
            return response()->json(['message' => 'Admin access required.'], 403);
        }

        $validated = $request->validate([
            'qr_payload' => 'required|string|max:180',
            'action' => 'required|in:pickup,return',
        ]);

        $parts = explode(':', $validated['qr_payload']);
        if (count($parts) !== 3 || $parts[0] !== 'CARRENT-BOOKING' || !ctype_digit($parts[1])) {
            return response()->json(['message' => 'This QR code is not a valid CarRent booking code.'], 422);
        }

        $rental = Rental::where('client_id', $request->user()->client_id)
            ->with(['user', 'vehicle'])
            ->find((int) $parts[1]);
        if (!$rental) {
            return response()->json(['message' => 'Booking not found.'], 404);
        }

        $expectedSignature = hash_hmac(
            'sha256',
            $rental->id . '|' . $rental->user_id,
            (string) config('app.key')
        );

        if (!hash_equals($expectedSignature, $parts[2])) {
            return response()->json(['message' => 'This QR code is invalid.'], 422);
        }

        if ($rental->status !== 'approved') {
            return response()->json([
                'message' => 'Only approved bookings can be scanned for pickup or return.',
            ], 422);
        }

        if ($validated['action'] === 'pickup') {
            $alreadyVerified = (bool) $rental->qr_verified_at;
            if (!$alreadyVerified) {
                $rental->qr_verified_at = now();
                $rental->save();
            }
        } else {
            if (!$rental->qr_verified_at) {
                return response()->json([
                    'message' => 'Record pickup verification before recording the vehicle return.',
                ], 422);
            }

            $alreadyVerified = (bool) $rental->returned_at;
            if (!$alreadyVerified) {
                $rental->returned_at = now();
                $rental->save();
            }
        }

        return response()->json([
            'success' => true,
            'already_verified' => $alreadyVerified,
            'rental' => [
                'id' => $rental->id,
                'customer' => $rental->user->name ?? 'N/A',
                'vehicle' => trim(($rental->vehicle->brand ?? '') . ' ' . ($rental->vehicle->model ?? '')),
                'rental_start' => $rental->rental_start,
                'status' => $rental->status,
                'rate' => (float) ($rental->daily_rate ?? $rental->vehicle->rate ?? 0),
                'discount_type' => $rental->discount_type,
                'discount_status' => $rental->discount_status,
                'discount_percent' => (float) $rental->discount_percent,
                'discount_amount' => (float) $rental->discount_amount,
                'qr_verified_at' => $rental->qr_verified_at,
                'returned_at' => $rental->returned_at,
            ],
        ]);
    }

    /* ================= ADMIN DISCOUNT ID DECISION ================= */
    public function verifyDiscount(Request $request, $id)
    {
        if (!($request->user() instanceof Admin)) {
            return response()->json(['message' => 'Admin access required.'], 403);
        }

        $validated = $request->validate([
            'decision' => 'required|in:verified,rejected',
        ]);

        $rental = Rental::where('client_id', $request->user()->client_id)->with('vehicle')->findOrFail($id);

        if ($rental->status !== 'approved' || !$rental->qr_verified_at) {
            return response()->json([
                'message' => 'Scan the approved booking QR at pickup before deciding the discount.',
            ], 422);
        }

        if (!$rental->discount_type || $rental->discount_status !== 'pending') {
            return response()->json([
                'message' => 'This booking has no pending discount request.',
            ], 422);
        }

        if ($validated['decision'] === 'verified') {
            $percent = max(0, min(100, (float) config('rental.senior_pwd_discount_percent', 20)));
            $dailyRate = (float) ($rental->daily_rate ?? $rental->vehicle->rate ?? 0);

            $rental->discount_status = 'verified';
            $rental->discount_percent = $percent;
            $rental->discount_amount = round($dailyRate * ($percent / 100), 2);
        } else {
            $rental->discount_status = 'rejected';
            $rental->discount_percent = 0;
            $rental->discount_amount = 0;
        }

        $rental->save();

        return response()->json([
            'success' => true,
            'message' => $rental->discount_status === 'verified'
                ? 'Discount verified and applied to the daily rate.'
                : 'Discount request rejected.',
            'discount_status' => $rental->discount_status,
            'discount_percent' => (float) $rental->discount_percent,
            'discount_amount' => (float) $rental->discount_amount,
        ]);
    }

    private function rentalDays(Rental $rental): int
    {
        $start = Carbon::parse($rental->rental_start)->startOfDay();
        $end = Carbon::parse($rental->rental_end ?? Carbon::parse($rental->rental_start)->addDay())->startOfDay();
        return max(1, (int) $start->diffInDays($end));
    }

    private function rentalTotal(Rental $rental): float
    {
        $rate = (float) ($rental->daily_rate ?? $rental->vehicle?->rate ?? 0);
        return (float) ($rental->total_amount ?? round($rate * $this->rentalDays($rental), 2));
    }

    private function rentalFinalTotal(Rental $rental): float
    {
        if ($rental->discount_status !== 'verified') {
            return $this->rentalTotal($rental);
        }

        $rate = (float) ($rental->daily_rate ?? $rental->vehicle?->rate ?? 0);
        return round(max(0, $rate - (float) $rental->discount_amount) * $this->rentalDays($rental), 2);
    }

    private function proofUrl(?string $path): ?string
    {
        if (!filled($path)) {
            return null;
        }

        $storage = app(SupabaseStorage::class);
        if ($storage->configured()) {
            return $storage->signedUrl(
                config('services.supabase.proof_bucket'),
                $storage->privateObjectPath($path),
                900
            );
        }

        return asset('storage/'.$path);
    }

    private function makeQrPayload(Rental $rental): string
    {
        $signature = hash_hmac(
            'sha256',
            $rental->id . '|' . $rental->user_id,
            (string) config('app.key')
        );

        return 'CARRENT-BOOKING:' . $rental->id . ':' . $signature;
    }
}
```

<a id="source-file-014"></a>
### 014 app/Http/Controllers/SignupController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Client;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class SignupController extends Controller
{
    public function store(Request $request)
    {
        $clientSelection = $request->validate([
            'client_slug' => ['required', 'string', 'max:80'],
        ]);
        $client = Client::where('slug', $clientSelection['client_slug'])
            ->where('status', 'active')
            ->first();

        if (!$client) {
            return response()->json(['message' => 'Choose a valid rental business.'], 422);
        }

        $client->refreshSubscriptionStatus();
        if ($client->isReadOnly()) {
            return response()->json(['message' => 'This rental business is currently in read-only mode and is not accepting new accounts.'], 423);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => ['required', 'email', 'max:255', Rule::unique('users', 'email')->where('client_id', $client->id)],
            'contact' => 'required|string|max:20',
            'license' => ['required', 'string', 'max:50', Rule::unique('users', 'license')->where('client_id', $client->id)],
            'address' => 'required|string|max:255',
            'password' => 'required|string|min:6|confirmed',
            'accepted_terms' => 'required|accepted',
        ]);

        $user = User::create([
            'name' => $validated['name'],
            'client_id' => $client->id,
            'email' => $validated['email'],
            'contact' => $validated['contact'],
            'license' => $validated['license'],
            'address' => $validated['address'],
            'password' => Hash::make($validated['password']),
            'terms_accepted_at' => now(),
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Account created successfully.',
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
                'client_slug' => $client->slug,
            ],
        ], 201);
    }

    public function index(Request $request)
{
    $search = $request->search;

    $clientId = $request->user()?->client_id;
    $users = User::query()->where('client_id', $clientId)
        ->when($search, function ($query) use ($search) {
            $query->where(function ($searchQuery) use ($search) {
                $searchQuery->where('name', 'like', "%{$search}%")
                    ->orWhere('contact', 'like', "%{$search}%")
                    ->orWhere('address', 'like', "%{$search}%")
                    ->orWhere('license', 'like', "%{$search}%");
            });
        })
        ->get(['id', 'name', 'contact', 'address', 'license']);

    return response()->json([
        'success' => true,
        'data' => $users,
    ]);
}

public function destroy(Request $request, $id)
{
    $user = User::where('client_id', $request->user()?->client_id)->findOrFail($id);
    $user->delete();

    return response()->json([
        'success' => true,
        'message' => 'User deleted successfully.',
    ]);
}
}
```

<a id="source-file-015"></a>
### 015 app/Http/Controllers/SuperAdminAuthController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class SuperAdminAuthController extends Controller
{
    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        $superAdmin = Admin::where('email', $credentials['email'])
            ->where('role', 'super_admin')
            ->where('is_active', true)
            ->first();

        if (!$superAdmin || !Hash::check($credentials['password'], $superAdmin->password)) {
            return response()->json(['message' => 'Invalid email or password.'], 401);
        }

        $token = $superAdmin->createToken('super-admin-token', ['super-admin'])->plainTextToken;

        return response()->json([
            'message' => 'Login successful.',
            'token' => $token,
            'super_admin' => [
                'id' => $superAdmin->id,
                'name' => $superAdmin->name,
                'email' => $superAdmin->email,
                'role' => $superAdmin->role,
            ],
        ]);
    }

    public function logout(Request $request)
    {
        $token = $request->user()?->currentAccessToken();
        if ($token && method_exists($token, 'delete')) {
            $token->delete();
        }

        return response()->json(['message' => 'Logged out successfully.']);
    }
}
```

<a id="source-file-016"></a>
### 016 app/Http/Controllers/SuperAdminClientController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use App\Models\Client;
use App\Models\Rental;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class SuperAdminClientController extends Controller
{
    public function index()
    {
        Client::query()->get()->each->refreshSubscriptionStatus();

        $clients = Client::query()
            ->withCount([
                'admins as admin_accounts_count' => fn ($query) => $query->where('role', 'admin'),
                'users',
                'vehicles',
                'rentals',
                'rentals as rentals_this_month_count' => fn ($query) => $query->where('created_at', '>=', now()->startOfMonth()),
            ])
            ->with('latestPayment')
            ->orderBy('name')
            ->get();

        $rentalStatuses = \App\Models\Rental::query()
            ->selectRaw('client_id, LOWER(status) as status, COUNT(*) as total')
            ->whereNotNull('client_id')
            ->groupBy('client_id', DB::raw('LOWER(status)'))
            ->get()
            ->groupBy('client_id');

        $clients->each(function (Client $client) use ($rentalStatuses) {
            $client->setAttribute(
                'rental_statuses',
                $rentalStatuses->get($client->id, collect())->mapWithKeys(fn ($row) => [$row->status => (int) $row->total])
            );
        });

        return response()->json(['success' => true, 'clients' => $clients]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:160'],
            'slug' => ['nullable', 'string', 'max:80', 'alpha_dash', Rule::unique('clients', 'slug')],
            'contact_email' => ['required', 'email', 'max:255'],
            'plan' => ['required', 'string', 'max:80'],
            'monthly_fee' => ['required', 'numeric', 'min:0', 'max:99999999.99'],
            'admin_name' => ['required', 'string', 'max:160'],
            'admin_email' => ['required', 'email', 'max:255', Rule::unique('admins', 'email')],
            'admin_password' => ['required', 'string', 'min:12', 'confirmed'],
        ]);

        $slug = trim((string) ($validated['slug'] ?? '')) ?: Str::slug($validated['name']);
        if ($slug === '') {
            $slug = 'client-' . Str::lower(Str::random(8));
        }

        $baseSlug = $slug;
        $suffix = 2;
        while (Client::where('slug', $slug)->exists()) {
            if (!empty($validated['slug'])) {
                return response()->json(['message' => 'That client code is already in use.'], 422);
            }
            $slug = $baseSlug . '-' . $suffix++;
        }

        $client = DB::transaction(function () use ($validated, $slug) {
            $client = Client::create([
                'name' => $validated['name'],
                'slug' => $slug,
                'contact_email' => $validated['contact_email'] ?? null,
                'status' => 'active',
                'plan' => $validated['plan'],
                'monthly_fee' => $validated['monthly_fee'],
                'subscription_status' => 'active',
                'subscription_started_at' => now(),
                'subscription_due_at' => now()->addMonthNoOverflow(),
            ]);

            Admin::create([
                'name' => $validated['admin_name'],
                'email' => strtolower($validated['admin_email']),
                'password' => Hash::make($validated['admin_password']),
                'role' => 'admin',
                'client_id' => $client->id,
            ]);

            return $client;
        });

        return response()->json([
            'success' => true,
            'message' => 'Client and first rental admin created.',
            'client' => $client->loadCount(['users', 'vehicles', 'rentals']),
            'rental_admin' => ['name' => $validated['admin_name'], 'email' => strtolower($validated['admin_email'])],
        ], 201);
    }

    public function update(Request $request, Client $client)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:160'],
            'slug' => ['required', 'string', 'max:80', 'alpha_dash', Rule::unique('clients', 'slug')->ignore($client->id)],
            'contact_email' => ['nullable', 'email', 'max:255'],
            'plan' => ['required', 'string', 'max:80'],
            'monthly_fee' => ['required', 'numeric', 'min:0', 'max:99999999.99'],
        ]);

        $client->update($validated);

        return response()->json(['success' => true, 'message' => 'Client details updated.', 'client' => $client->fresh()]);
    }

    public function report(Client $client)
    {
        $client->refreshSubscriptionStatus();
        $statuses = $client->rentals()
            ->selectRaw('LOWER(status) as status, COUNT(*) as total')
            ->groupBy(DB::raw('LOWER(status)'))
            ->pluck('total', 'status');

        $transactions = Rental::where('client_id', $client->id)
            ->with(['user:id,name', 'vehicle:id,brand,model'])
            ->latest()
            ->limit(20)
            ->get()
            ->map(fn (Rental $rental) => [
                'id' => $rental->id,
                'customer' => $rental->user?->name ?? 'Customer',
                'vehicle' => trim(($rental->vehicle?->brand ?? '') . ' ' . ($rental->vehicle?->model ?? '')),
                'rental_start' => $rental->rental_start,
                'status' => $rental->status,
                'created_at' => $rental->created_at,
            ]);

        return response()->json([
            'success' => true,
            'client' => [
                'id' => $client->id,
                'name' => $client->name,
                'slug' => $client->slug,
                'subscription_status' => $client->subscription_status,
                'subscription_due_at' => $client->subscription_due_at,
                'counts' => [
                    'admins' => $client->admins()->where('role', 'admin')->count(),
                    'customers' => $client->users()->count(),
                    'vehicles' => $client->vehicles()->count(),
                    'rentals' => $client->rentals()->count(),
                    'rentals_this_month' => $client->rentals()->where('created_at', '>=', now()->startOfMonth())->count(),
                ],
                'rental_statuses' => $statuses,
            ],
            'transactions' => $transactions,
        ]);
    }

    public function updateSubscription(Request $request, Client $client)
    {
        $validated = $request->validate([
            'action' => ['required', Rule::in(['mark_paid', 'suspend'])],
            'reference' => ['nullable', 'string', 'max:120'],
        ]);

        if ($validated['action'] === 'suspend') {
            $client->update(['subscription_status' => 'suspended']);
            $message = 'Subscription suspended. Client accounts are read-only.';
        } else {
            DB::transaction(function () use ($client, $request, $validated) {
                $lockedClient = Client::whereKey($client->id)->lockForUpdate()->firstOrFail();
                $dueAt = $lockedClient->subscription_due_at;
                $periodStart = $dueAt && $dueAt->isFuture() ? $dueAt->copy() : now();
                $periodEnd = $periodStart->copy()->addMonthNoOverflow();

                $lockedClient->payments()->create([
                    'recorded_by_admin_id' => $request->user()->id,
                    'amount' => $lockedClient->monthly_fee,
                    'period_start' => $periodStart,
                    'period_end' => $periodEnd,
                    'payment_method' => 'manual',
                    'reference' => $validated['reference'] ?? null,
                ]);

                $lockedClient->update([
                    'subscription_status' => 'active',
                    'subscription_due_at' => $periodEnd,
                    'subscription_started_at' => $lockedClient->subscription_started_at ?: now(),
                    'grace_ends_at' => null,
                    'last_paid_at' => now(),
                ]);
            });
            $message = 'Payment recorded and one month of access added.';
        }

        return response()->json([
            'success' => true,
            'message' => $message,
            'client' => $client->fresh(),
        ]);
    }
}
```

<a id="source-file-017"></a>
### 017 app/Http/Controllers/SuperAdminDashboardController.php

```php
<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use App\Models\Client;
use App\Models\Rental;
use App\Models\User;
use App\Models\Vehicle;
use Illuminate\Support\Facades\DB;

class SuperAdminDashboardController extends Controller
{
    public function index()
    {
        Client::query()->get()->each->refreshSubscriptionStatus();

        $rentalStatuses = Rental::query()
            ->selectRaw('LOWER(status) as status, COUNT(*) as total')
            ->groupBy(DB::raw('LOWER(status)'))
            ->pluck('total', 'status');

        return response()->json([
            'success' => true,
            'data' => [
                'generated_at' => now()->toIso8601String(),
                'metrics' => [
                    'clients' => Client::where('status', 'active')->count(),
                    'past_due_clients' => Client::where('subscription_status', 'past_due')->count(),
                    'suspended_clients' => Client::where('subscription_status', 'suspended')->count(),
                    'active_monthly_value' => Client::where('status', 'active')
                        ->where('subscription_status', 'active')
                        ->sum('monthly_fee'),
                    'admin_accounts' => Admin::where('role', 'admin')->count(),
                    'customers' => User::count(),
                    'vehicles' => Vehicle::count(),
                    'rentals' => Rental::count(),
                    'rentals_this_month' => Rental::where('created_at', '>=', now()->startOfMonth())->count(),
                ],
                'rental_statuses' => $rentalStatuses,
            ],
        ]);
    }
}
```

<a id="source-file-018"></a>
### 018 app/Http/Controllers/UserController.php

```php
<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use App\Models\Vehicle;
use App\Models\Client;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    // ✅ LOGIN (API - returns token)
    public function login(Request $request)
    {
        $request->validate([
            'client_slug' => ['required', 'string', 'max:80'],
            'email' => ['required', 'email'],
            'password' => ['required'],
        ]);

        $client = Client::where('slug', $request->client_slug)->where('status', 'active')->first();
        $user = $client
            ? User::where('client_id', $client->id)->where('email', $request->email)->first()
            : null;

        if (!$user || !Hash::check($request->password, $user->password)) {
            return response()->json([
                'message' => 'Invalid credentials'
            ], 401);
        }

        // 🔑 Create token
        $token = $user->createToken('user-token')->plainTextToken;

        return response()->json([
            'user' => $user,
            'token' => $token,
            'client' => [
                'name' => $client->name,
                'slug' => $client->slug,
                'subscription_status' => $client->refreshSubscriptionStatus()->subscription_status,
                'subscription_due_at' => $client->subscription_due_at,
                'grace_ends_at' => $client->grace_ends_at,
            ],
        ]);
    }

    // ✅ GET VEHICLES (Protected)
    public function vehicles()
    {
        $vehicles = Vehicle::where('client_id', auth()->user()->client_id)->get();

        return response()->json([
            'vehicles' => $vehicles
        ]);
    }

    // ✅ LOGOUT (optional but recommended)
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'message' => 'Logged out successfully'
        ]);
    }

    public function profile(Request $request)
{
    return response()->json([
        'success' => true,
        'user' => $request->user()
    ]);
}
}
```

<a id="source-file-019"></a>
### 019 app/Http/Controllers/UserVehicleController.php

```php
<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Vehicle;
use App\Models\Rental;
use Illuminate\Support\Carbon;
use App\Support\VehicleAvailabilityCalendar;

class UserVehicleController extends Controller
{
    public function index(Request $request)
    {
        $client = $request->user()->client;
        $vehicles = Vehicle::where('client_id', $client->id)->latest()->get();

        return response()->json([
            'success' => true,
            'vehicles' => $vehicles,
            'client' => [
                'name' => $client->name,
                'contact_email' => $client->contact_email,
                'pickup_address' => $client->pickup_address,
                'pickup_phone' => $client->pickup_phone,
                'pickup_instructions' => $client->pickup_instructions,
            ],
            'client_subscription' => [
                'status' => $client->refreshSubscriptionStatus()->subscription_status,
                'due_at' => $client->subscription_due_at,
                'grace_ends_at' => $client->grace_ends_at,
            ],
        ]);
    }

    public function availability(Request $request, $id)
    {
        $validated = $request->validate([
            'month' => ['nullable', 'date_format:Y-m'],
            'from' => ['nullable', 'date_format:Y-m-d', 'required_with:to'],
            'to' => ['nullable', 'date_format:Y-m-d', 'required_with:from', 'after_or_equal:from'],
        ]);
        if (!empty($validated['from'])) {
            $start = Carbon::parse($validated['from'])->toDateString();
            $end = Carbon::parse($validated['to'])->toDateString();
            if (Carbon::parse($start)->diffInDays(Carbon::parse($end)) > 100) {
                return response()->json(['message' => 'Availability range is too large.'], 422);
            }
        } else {
            $month = Carbon::createFromFormat('Y-m', $validated['month'] ?? now()->format('Y-m'));
            $start = $month->copy()->startOfMonth()->toDateString();
            $end = $month->copy()->endOfMonth()->toDateString();
        }
        $vehicle = Vehicle::where('client_id', $request->user()->client_id)->findOrFail($id);
        $entries = app(VehicleAvailabilityCalendar::class)->entries($vehicle, $start, $end);

        return response()->json(['success' => true, 'vehicle_status' => $vehicle->status, 'entries' => $entries]);
    }

    public function update(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'contact' => 'nullable|string|max:50',
            'address' => 'nullable|string|max:255',
        ]);

        $user = auth()->user();

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not authenticated.',
            ], 401);
        }

        $user->update([
            'name' => $request->name,
            'contact' => $request->contact,
            'address' => $request->address,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Profile updated successfully.',
            'user' => $user,
        ]);
    }
}
```

<a id="source-file-020"></a>
### 020 app/Http/Controllers/VehicleController.php

```php
<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Vehicle;
use App\Models\Rental;
use App\Support\SupabaseStorage;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;
use App\Support\VehicleAvailabilityCalendar;
use Illuminate\Validation\ValidationException;
use Illuminate\Validation\Rule;

class VehicleController extends Controller
{
    public function index(Request $request)
    {
        $vehicles = Vehicle::where('client_id', $request->user()->client_id)->latest()->get();

        return response()->json([
            'success' => true,
            'vehicles' => $vehicles,
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'reg_no' => ['required', Rule::unique('vehicles', 'reg_no')->where('client_id', $request->user()->client_id)],
            'brand'  => 'required',
            'color'  => 'required',
            'model'  => 'required',
            'rate'   => 'required|numeric',
            'status' => 'required|in:Available,Rented,Under Maintenance',
            'image'  => 'required|image|mimes:jpg,jpeg,png,webp|max:2048',
        ]);

        $data['client_id'] = $request->user()->client_id;
        $storedImage = $this->storeVehicleImage($request, $data['client_id']);
        $data['image'] = $storedImage;

        try {
            $vehicle = Vehicle::create($data);
        } catch (\Throwable $exception) {
            $this->deleteVehicleImage($storedImage);
            throw $exception;
        }

        return response()->json([
            'success' => true,
            'message' => 'Vehicle added successfully.',
            'vehicle' => $vehicle,
        ], 201);
    }

    public function update(Request $request, $id)
    {
        $vehicle = Vehicle::where('client_id', $request->user()->client_id)->findOrFail($id);

        $data = $request->validate([
            'reg_no' => ['required', Rule::unique('vehicles', 'reg_no')->where('client_id', $request->user()->client_id)->ignore($vehicle->id)],
            'brand'  => 'required',
            'color'  => 'required',
            'model'  => 'required',
            'rate'   => 'required|numeric',
            'status' => 'required|in:Available,Rented,Under Maintenance',
            'image'  => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
        ]);

        $oldImage = $vehicle->getRawOriginal('image');
        $newImage = $request->hasFile('image')
            ? $this->storeVehicleImage($request, $request->user()->client_id)
            : null;
        if ($newImage) {
            $data['image'] = $newImage;
        }

        try {
            $vehicle->update($data);
        } catch (\Throwable $exception) {
            if ($newImage) {
                $this->deleteVehicleImage($newImage);
            }
            throw $exception;
        }

        if ($newImage) {
            $this->deleteVehicleImage($oldImage);
        }

        return response()->json([
            'success' => true,
            'message' => 'Vehicle updated successfully.',
            'vehicle' => $vehicle->fresh(),
        ]);
    }

    public function destroy(Request $request, $id)
    {
        $vehicle = Vehicle::where('client_id', $request->user()->client_id)->findOrFail($id);

        $image = $vehicle->getRawOriginal('image');
        $vehicle->delete();
        $this->deleteVehicleImage($image);

        return response()->json([
            'success' => true,
            'message' => 'Vehicle deleted successfully.',
        ]);
    }

    public function availability(Request $request, $id)
    {
        $validated = $request->validate([
            'month' => ['nullable', 'date_format:Y-m'],
            'from' => ['nullable', 'date_format:Y-m-d', 'required_with:to'],
            'to' => ['nullable', 'date_format:Y-m-d', 'required_with:from', 'after_or_equal:from'],
        ]);
        if (!empty($validated['from'])) {
            $start = Carbon::parse($validated['from'])->toDateString();
            $end = Carbon::parse($validated['to'])->toDateString();
            if (Carbon::parse($start)->diffInDays(Carbon::parse($end)) > 100) {
                return response()->json(['message' => 'Availability range is too large.'], 422);
            }
        } else {
            $month = Carbon::createFromFormat('Y-m', $validated['month'] ?? now()->format('Y-m'));
            $start = $month->copy()->startOfMonth()->toDateString();
            $end = $month->copy()->endOfMonth()->toDateString();
        }
        $vehicle = Vehicle::where('client_id', $request->user()->client_id)->findOrFail($id);
        $entries = app(VehicleAvailabilityCalendar::class)->entries($vehicle, $start, $end, true);

        return response()->json(['success' => true, 'vehicle_status' => $vehicle->status, 'entries' => $entries]);
    }

    private function storeVehicleImage(Request $request, int|string $clientId): string
    {
        $file = $request->file('image');
        $fileName = Str::uuid().'.'.$file->getClientOriginalExtension();
        $storage = app(SupabaseStorage::class);

        if ($storage->configured()) {
            $path = 'vehicles/'.$clientId.'/'.$fileName;
            $storage->upload($file, config('services.supabase.vehicle_bucket'), $path);

            return $path;
        }

        $directory = public_path('uploads/vehicles');
        File::ensureDirectoryExists($directory);
        $file->move($directory, $fileName);

        return $fileName;
    }

    private function deleteVehicleImage(?string $image): void
    {
        if (!filled($image)) {
            return;
        }

        $storage = app(SupabaseStorage::class);
        if ($storage->configured()) {
            $path = str_starts_with($image, 'vehicles/') ? $image : 'vehicles/'.basename($image);
            try {
                $storage->delete(config('services.supabase.vehicle_bucket'), $path);
            } catch (\Throwable $exception) {
                report($exception);
            }
        }

        $localPath = public_path('uploads/vehicles/'.basename($image));
        if (File::exists($localPath)) {
            File::delete($localPath);
        }
    }

    public function saveMaintenance(Request $request, $id)
    {
        $validated = $request->validate(['date' => 'required|date_format:Y-m-d|after_or_equal:today']);
        $vehicle = Vehicle::where('client_id', $request->user()->client_id)->findOrFail($id);
        $date = $validated['date'];

        $dateStart = Carbon::parse($date)->startOfDay();
        $dateEnd = $dateStart->copy()->addDay();
        if (Rental::where('client_id', $request->user()->client_id)->where('vehicle_id', $vehicle->id)
            ->where('rental_start', '<', $dateEnd)
            ->where('rental_end', '>', $dateStart->toDateTimeString())
            ->whereNotNull('qr_verified_at')->whereNull('returned_at')->exists()) {
            throw ValidationException::withMessages(['date' => 'This vehicle has already been picked up for that date and cannot be scheduled for maintenance.']);
        }

        $maintenance = $vehicle->maintenanceDates()->updateOrCreate(
            ['maintenance_date' => $date], ['note' => 'Under maintenance']
        );
        $conflicts = Rental::with('user')->where('client_id', $request->user()->client_id)->where('vehicle_id', $vehicle->id)
            ->where('rental_start', '<', $dateEnd)
            ->where('rental_end', '>', $dateStart->toDateTimeString())
            ->whereIn('status', ['pending', 'approved'])
            ->get(['id', 'user_id', 'rental_start', 'status']);

        return response()->json([
            'success' => true, 'maintenance' => $maintenance,
            'conflicts' => $conflicts->map(fn ($rental) => ['id' => $rental->id, 'customer' => $rental->user->name ?? 'Customer', 'status' => $rental->status]),
        ]);
    }

    public function deleteMaintenance(Request $request, $id)
    {
        $validated = $request->validate(['date' => 'required|date_format:Y-m-d']);
        $vehicle = Vehicle::where('client_id', $request->user()->client_id)->findOrFail($id);
        $deleted = $vehicle->maintenanceDates()->whereDate('maintenance_date', $validated['date'])->delete();
        return response()->json(['success' => true, 'deleted' => $deleted > 0]);
    }

    public function availableForDate(Request $request)
    {
        $validated = $request->validate([
            'date' => 'required|date_format:Y-m-d|after_or_equal:today',
            'end_date' => 'nullable|date_format:Y-m-d|after_or_equal:date',
            'exclude_vehicle_id' => 'nullable|integer',
        ]);
        $date = $validated['date'];
        $dateStart = Carbon::parse($date)->startOfDay();
        $dateEnd = Carbon::parse($validated['end_date'] ?? $date)->startOfDay()->addDay();
        $vehicles = Vehicle::query()->where('client_id', $request->user()->client_id)->where('status', 'Available')
            ->when($request->filled('exclude_vehicle_id'), fn ($query) => $query->where('id', '!=', $request->exclude_vehicle_id))
            ->whereDoesntHave('maintenanceDates', fn ($query) => $query->whereDate('maintenance_date', $date))
            ->whereDoesntHave('rentals', fn ($query) => $query
                ->where('client_id', $request->user()->client_id)
                ->where('rental_start', '<', $dateEnd)
                ->where('rental_end', '>', $dateStart->toDateTimeString())
                ->whereIn('status', ['pending', 'approved']))
            ->orderBy('brand')->orderBy('model')->get(['id', 'reg_no', 'brand', 'model', 'rate']);

        return response()->json(['success' => true, 'vehicles' => $vehicles]);
    }
}
```

<a id="source-file-021"></a>
### 021 app/Http/Kernel.php

```php
<?php

namespace App\Http;

use Illuminate\Foundation\Http\Kernel as HttpKernel;

class Kernel extends HttpKernel
{
    /**
     * The application's global HTTP middleware stack.
     */
    protected $middleware = [
        \App\Http\Middleware\TrustProxies::class,
        \Illuminate\Http\Middleware\HandleCors::class,
        \App\Http\Middleware\PreventRequestsDuringMaintenance::class,
        \Illuminate\Foundation\Http\Middleware\ValidatePostSize::class,
        \App\Http\Middleware\TrimStrings::class,
        \Illuminate\Foundation\Http\Middleware\ConvertEmptyStringsToNull::class,
    ];

    /**
     * The application's route middleware groups.
     */
    protected $middlewareGroups = [

        'web' => [
            \App\Http\Middleware\EncryptCookies::class,
            \Illuminate\Cookie\Middleware\AddQueuedCookiesToResponse::class,
            \Illuminate\Session\Middleware\StartSession::class,
            \Illuminate\View\Middleware\ShareErrorsFromSession::class,
            \App\Http\Middleware\VerifyCsrfToken::class,
            \Illuminate\Routing\Middleware\SubstituteBindings::class,
        ],

        // ✅ THIS IS THE IMPORTANT FIX (SANCTUM API SUPPORT)
        'api' => [
            \Laravel\Sanctum\Http\Middleware\EnsureFrontendRequestsAreStateful::class,
            'throttle:api',
            \Illuminate\Routing\Middleware\SubstituteBindings::class,
        ],
    ];

    /**
     * The application's route middleware aliases.
     */
    protected $middlewareAliases = [

        'auth' => \App\Http\Middleware\Authenticate::class,
        'auth.basic' => \Illuminate\Auth\Middleware\AuthenticateWithBasicAuth::class,
        'auth.session' => \Illuminate\Session\Middleware\AuthenticateSession::class,

        'cache.headers' => \Illuminate\Http\Middleware\SetCacheHeaders::class,
        'can' => \Illuminate\Auth\Middleware\Authorize::class,

        'guest' => \App\Http\Middleware\RedirectIfAuthenticated::class,
        'password.confirm' => \Illuminate\Auth\Middleware\RequirePassword::class,

        'signed' => \App\Http\Middleware\ValidateSignature::class,
        'throttle' => \Illuminate\Routing\Middleware\ThrottleRequests::class,
        'verified' => \Illuminate\Auth\Middleware\EnsureEmailIsVerified::class,

        // ✅ YOUR CUSTOM MIDDLEWARE (KEEP THESE)
        'admin' => \App\Http\Middleware\AdminMiddleware::class,
        'user' => \App\Http\Middleware\UserMiddleware::class,
    ];
}
```

<a id="source-file-022"></a>
### 022 app/Http/Middleware/AdminMiddleware.php

```php
<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use App\Models\Admin;
use Illuminate\Support\Facades\Auth;

class AdminMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        $user = $request->user();

        if (!($user instanceof Admin) || !in_array($user->role, ['admin', 'staff'], true) || !$user->is_active) {
            return response()->json([
                'message' => 'Unauthorized admin access'
            ], 403);
        }

        return $next($request);
    }
}
```

<a id="source-file-023"></a>
### 023 app/Http/Middleware/ClientAdminMiddleware.php

```php
<?php

namespace App\Http\Middleware;

use App\Models\Admin;
use Closure;
use Illuminate\Http\Request;

class ClientAdminMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        $user = $request->user();
        if (!($user instanceof Admin) || $user->role !== 'admin') {
            return response()->json(['message' => 'Rental administrator access required.'], 403);
        }

        return $next($request);
    }
}
```

<a id="source-file-024"></a>
### 024 app/Http/Middleware/SuperAdminMiddleware.php

```php
<?php

namespace App\Http\Middleware;

use App\Models\Admin;
use Closure;
use Illuminate\Http\Request;

class SuperAdminMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        $actor = $request->user();
        $token = $actor?->currentAccessToken();

        if (
            !($actor instanceof Admin)
            || $actor->role !== 'super_admin'
            || !$token
            || !method_exists($token, 'can')
            || !$token->can('super-admin')
        ) {
            return response()->json(['message' => 'Super admin access required.'], 403);
        }

        return $next($request);
    }
}
```

<a id="source-file-025"></a>
### 025 app/Http/Middleware/TenantSubscriptionMiddleware.php

```php
<?php

namespace App\Http\Middleware;

use App\Models\Admin;
use App\Models\User;
use Closure;
use Illuminate\Http\Request;

class TenantSubscriptionMiddleware
{
    public function handle(Request $request, Closure $next)
    {
        if (str_ends_with($request->path(), '/logout')) {
            return $next($request);
        }

        $actor = $request->user();
        if (!($actor instanceof Admin) && !($actor instanceof User)) {
            return response()->json(['message' => 'A client account is required.'], 403);
        }

        $client = $actor->client;
        if (!$client) {
            return response()->json(['message' => 'This account is not linked to a client business.'], 403);
        }

        $client->refreshSubscriptionStatus();

        if ($client->status !== 'active') {
            return response()->json(['message' => 'This rental business account is inactive. Contact platform support.'], 423);
        }

        if ($client->isReadOnly() && !in_array($request->method(), ['GET', 'HEAD', 'OPTIONS'], true)) {
            return response()->json([
                'message' => 'This rental account is in read-only mode because its subscription is suspended. Contact the platform administrator to renew access.',
                'subscription_status' => $client->subscription_status,
            ], 423);
        }

        return $next($request);
    }
}
```

<a id="source-file-026"></a>
### 026 app/Http/Middleware/UserMiddleware.php

```php
<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class UserMiddleware
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle($request, Closure $next)
{
    $user = $request->user();

    if (!$user || !($user instanceof \App\Models\User)) {
        return response()->json(['message' => 'User only'], 403);
    }

    return $next($request);
}
}
```

<a id="source-file-027"></a>
### 027 app/Mail/SubscriptionReminderMail.php

```php
<?php

namespace App\Mail;

use App\Models\Client;
use Illuminate\Bus\Queueable;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class SubscriptionReminderMail extends Mailable
{
    use Queueable, SerializesModels;

    public function __construct(
        public Client $client,
        public string $reminderType,
    ) {}

    public function build(): self
    {
        $subjectLine = match ($this->reminderType) {
            'due_today' => 'Subscription payment is due today',
            'grace_period' => 'Subscription renewal reminder',
            default => 'Upcoming subscription payment',
        };

        return $this->subject($subjectLine . ' — ' . $this->client->name)
            ->view('emails.subscription-reminder')
            ->with([
                'client' => $this->client,
                'reminderType' => $this->reminderType,
                'dueDate' => $this->client->subscription_due_at?->timezone(config('rental.timezone'))->format('F j, Y'),
                'graceEndDate' => $this->client->grace_ends_at?->timezone(config('rental.timezone'))->format('F j, Y'),
                'monthlyFee' => number_format((float) $this->client->monthly_fee, 2),
            ]);
    }
}
```

<a id="source-file-028"></a>
### 028 app/Models/Admin.php

```php
<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class Admin extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $fillable = [
        'name',
        'email',
        'password',
        'role',
        'client_id',
        'is_active',
    ];

    protected $hidden = [
        'password',
    ];

    protected function casts(): array
    {
        return ['is_active' => 'boolean'];
    }

    public function client()
    {
        return $this->belongsTo(Client::class);
    }
}
```

<a id="source-file-029"></a>
### 029 app/Models/Billing.php

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Billing extends Model
{
    use SoftDeletes; // ⭐ THIS IS THE KEY

    protected $fillable = [
        'customer',
        'vehicle',
        'total_amount',
        'bill_date',
    ];
}
```

<a id="source-file-030"></a>
### 030 app/Models/Client.php

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Client extends Model
{
    protected $fillable = [
        'name',
        'slug',
        'contact_email',
        'pickup_address',
        'pickup_phone',
        'pickup_instructions',
        'status',
        'plan',
        'monthly_fee',
        'subscription_status',
        'subscription_started_at',
        'subscription_due_at',
        'grace_ends_at',
        'last_paid_at',
    ];

    protected function casts(): array
    {
        return [
            'monthly_fee' => 'decimal:2',
            'subscription_started_at' => 'datetime',
            'subscription_due_at' => 'datetime',
            'grace_ends_at' => 'datetime',
            'last_paid_at' => 'datetime',
        ];
    }

    public function admins()
    {
        return $this->hasMany(Admin::class);
    }

    public function users()
    {
        return $this->hasMany(User::class);
    }

    public function vehicles()
    {
        return $this->hasMany(Vehicle::class);
    }

    public function rentals()
    {
        return $this->hasMany(Rental::class);
    }

    public function payments()
    {
        return $this->hasMany(SubscriptionPayment::class);
    }

    public function latestPayment()
    {
        return $this->hasOne(SubscriptionPayment::class)->latestOfMany();
    }

    public function refreshSubscriptionStatus(): self
    {
        if ($this->status !== 'active') {
            return $this;
        }

        $now = now();

        if (
            $this->subscription_status === 'active'
            && $this->subscription_due_at
            && $now->greaterThan($this->subscription_due_at)
        ) {
            $dueAt = $this->subscription_due_at->copy();
            $this->update([
                'subscription_status' => 'past_due',
                'grace_ends_at' => $dueAt->addDays(7),
            ]);
        }

        if (
            $this->subscription_status === 'past_due'
            && $this->grace_ends_at
            && $now->greaterThan($this->grace_ends_at)
        ) {
            $this->update(['subscription_status' => 'suspended']);
        }

        return $this->refresh();
    }

    public function isReadOnly(): bool
    {
        return $this->status !== 'active' || $this->subscription_status === 'suspended';
    }
}
```

<a id="source-file-031"></a>
### 031 app/Models/Owner.php

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Owner extends Model
{
    use HasFactory;

      protected $fillable = [
        'full_name',
        'gender',
        'birthdate',
        'address',
        'contact_no',
        'license_no',
        'status',
        'client_id',
    ];

   

    public function rentals()
    {
        return $this->hasMany(Rental::class);
    }

}
```

<a id="source-file-032"></a>
### 032 app/Models/Rental.php

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Rental extends Model
{
  protected $fillable = [
    'user_id',
    'vehicle_id',
    'rental_start',
    'rental_end',
    'daily_rate',
    'total_amount',
    'pickup_address',
    'pickup_phone',
    'pickup_instructions',
    'proof_file',
    'status',
    'discount_type',
    'discount_status',
    'discount_percent',
    'discount_amount',
    'qr_verified_at',
    'returned_at',
    'client_id',
];

  protected function casts(): array
  {
    return [
      'daily_rate' => 'decimal:2',
      'total_amount' => 'decimal:2',
    ];
  }

    public function client()
    {
        return $this->belongsTo(Client::class);
    }

    public function user()
{
    return $this->belongsTo(User::class, 'user_id');
}

    public function vehicle()
    {
        return $this->belongsTo(Vehicle::class, 'vehicle_id');
    }
}
```

<a id="source-file-033"></a>
### 033 app/Models/SubscriptionPayment.php

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SubscriptionPayment extends Model
{
    protected $fillable = [
        'client_id',
        'recorded_by_admin_id',
        'amount',
        'period_start',
        'period_end',
        'payment_method',
        'reference',
        'notes',
    ];

    protected function casts(): array
    {
        return [
            'amount' => 'decimal:2',
            'period_start' => 'datetime',
            'period_end' => 'datetime',
        ];
    }

    public function client()
    {
        return $this->belongsTo(Client::class);
    }

    public function recordedBy()
    {
        return $this->belongsTo(Admin::class, 'recorded_by_admin_id');
    }
}
```

<a id="source-file-034"></a>
### 034 app/Models/SubscriptionReminder.php

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SubscriptionReminder extends Model
{
    protected $fillable = [
        'client_id',
        'subscription_due_at',
        'reminder_type',
        'sent_at',
        'last_error',
    ];

    protected function casts(): array
    {
        return [
            'subscription_due_at' => 'datetime',
            'sent_at' => 'datetime',
        ];
    }
}
```

<a id="source-file-035"></a>
### 035 app/Models/User.php

```php
<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use Notifiable, HasApiTokens;

    protected $fillable = [
        'name',
        'email',
        'contact',
        'license',
        'address',
        'password',
        'terms_accepted_at',
        'client_id',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    public function client()
    {
        return $this->belongsTo(Client::class);
    }
}
```

<a id="source-file-036"></a>
### 036 app/Models/Vehicle.php

```php
<?php

namespace App\Models;

use App\Support\SupabaseStorage;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class Vehicle extends Model
{
      protected $appends = ['image_url'];

      protected $fillable = [
        'reg_no', 'brand', 'color', 'model', 'rate', 'status', 'image', 'client_id'
    ];

    public function client()
    {
        return $this->belongsTo(Client::class);
    }

    public function maintenanceDates()
    {
        return $this->hasMany(VehicleMaintenanceDate::class);
    }

    public function rentals()
    {
        return $this->hasMany(Rental::class);
    }

    public function getImageUrlAttribute(): ?string
    {
        $image = $this->getRawOriginal('image');
        if (!filled($image)) {
            return null;
        }

        if (Str::startsWith($image, ['http://', 'https://'])) {
            return $image;
        }

        $storage = app(SupabaseStorage::class);
        if ($storage->configured()) {
            $path = Str::startsWith($image, 'vehicles/') ? $image : 'vehicles/'.basename($image);

            return $storage->publicUrl(config('services.supabase.vehicle_bucket'), $path);
        }

        return asset('uploads/vehicles/'.basename($image));
    }
}
```

<a id="source-file-037"></a>
### 037 app/Models/VehicleMaintenanceDate.php

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class VehicleMaintenanceDate extends Model
{
    protected $fillable = [
        'vehicle_id',
        'maintenance_date',
        'note',
    ];

    protected $casts = [
        'maintenance_date' => 'date:Y-m-d',
    ];

    public function vehicle()
    {
        return $this->belongsTo(Vehicle::class);
    }
}
```

<a id="source-file-038"></a>
### 038 app/Notifications/InAppNotification.php

```php
<?php

namespace App\Notifications;

use Illuminate\Bus\Queueable;
use Illuminate\Notifications\Notification;

class InAppNotification extends Notification
{
    use Queueable;

    public function __construct(private readonly array $payload)
    {
    }

    public function via(object $notifiable): array
    {
        return ['database'];
    }

    public function toDatabase(object $notifiable): array
    {
        return $this->payload;
    }

    public function toArray(object $notifiable): array
    {
        return $this->payload;
    }
}
```

<a id="source-file-039"></a>
### 039 app/Providers/AppServiceProvider.php

```php
<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Schema;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\RateLimiter;


class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
    Schema::defaultStringLength(191);
    }

    /**
     * Bootstrap any application services.
     */
public function boot(): void
{
    RateLimiter::for('api', function (Request $request) {
        $actor = $request->user();
        $key = $actor
            ? $actor->getMorphClass().':'.$actor->getAuthIdentifier()
            : (string) $request->ip();

        return Limit::perMinute(120)->by($key);
    });
}

}
```

<a id="source-file-040"></a>
### 040 app/Support/SupabaseStorage.php

```php
<?php

namespace App\Support;

use Illuminate\Http\Client\PendingRequest;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Str;
use RuntimeException;

class SupabaseStorage
{
    public function configured(): bool
    {
        return filled(config('services.supabase.url'))
            && filled(config('services.supabase.service_role_key'));
    }

    public function upload(UploadedFile $file, string $bucket, string $path): void
    {
        $this->request()
            ->withHeaders([
                'Content-Type' => $file->getMimeType() ?: 'application/octet-stream',
                'x-upsert' => 'true',
            ])
            ->withBody(file_get_contents($file->getRealPath()), $file->getMimeType() ?: 'application/octet-stream')
            ->post($this->objectUrl($bucket, $path))
            ->throw();
    }

    public function delete(string $bucket, ?string $path): void
    {
        if (!filled($path)) {
            return;
        }

        $this->request()
            ->delete($this->storageUrl('/object/'.rawurlencode($bucket)), [
                'prefixes' => [$path],
            ])
            ->throw();
    }

    public function publicUrl(string $bucket, string $path): string
    {
        $baseUrl = rtrim((string) config('services.supabase.url'), '/');

        return $baseUrl.'/storage/v1/object/public/'.rawurlencode($bucket).'/'.$this->encodePath($path);
    }

    public function signedUrl(string $bucket, string $path, int $expiresIn = 900): string
    {
        $response = $this->request()
            ->post($this->storageUrl('/object/sign/'.rawurlencode($bucket).'/'.$this->encodePath($path)), [
                'expiresIn' => $expiresIn,
            ])
            ->throw()
            ->json();

        $signedUrl = $response['signedURL'] ?? $response['signedUrl'] ?? null;
        if (!is_string($signedUrl) || $signedUrl === '') {
            throw new RuntimeException('Supabase did not return a signed file URL.');
        }

        if (Str::startsWith($signedUrl, ['http://', 'https://'])) {
            return $signedUrl;
        }

        $baseUrl = rtrim((string) config('services.supabase.url'), '/');
        if (Str::startsWith($signedUrl, '/storage/v1/')) {
            return $baseUrl.$signedUrl;
        }

        return $baseUrl.'/storage/v1'.(Str::startsWith($signedUrl, '/') ? '' : '/').$signedUrl;
    }

    public function privateObjectPath(string $path): string
    {
        // Older records contain paths from Laravel's public disk. Keep those
        // paths stable so they can be copied into the private bucket as-is.
        return ltrim(str_replace('\\', '/', $path), '/');
    }

    private function request(): PendingRequest
    {
        $key = (string) config('services.supabase.service_role_key');
        $headers = ['apikey' => $key];

        // Supabase's new secret keys are API keys, not JWTs. Legacy service_role
        // keys still need the Bearer header, so send it only for legacy keys.
        if (!Str::startsWith($key, 'sb_secret_')) {
            $headers['Authorization'] = 'Bearer '.$key;
        }

        return Http::acceptJson()
            ->timeout(30)
            ->withHeaders($headers);
    }

    private function objectUrl(string $bucket, string $path): string
    {
        return $this->storageUrl('/object/'.rawurlencode($bucket).'/'.$this->encodePath($path));
    }

    private function storageUrl(string $path): string
    {
        return rtrim((string) config('services.supabase.url'), '/').'/storage/v1'.$path;
    }

    private function encodePath(string $path): string
    {
        return implode('/', array_map('rawurlencode', explode('/', trim(str_replace('\\', '/', $path), '/'))));
    }
}
```

<a id="source-file-041"></a>
### 041 app/Support/VehicleAvailabilityCalendar.php

```php
<?php

namespace App\Support;

use App\Models\Rental;
use App\Models\Vehicle;
use Illuminate\Support\Carbon;
use Illuminate\Support\Collection;

class VehicleAvailabilityCalendar
{
    public function entries(Vehicle $vehicle, string $from, string $to, bool $includeCustomer = false): Collection
    {
        $fromDate = Carbon::parse($from)->startOfDay();
        $toDate = Carbon::parse($to)->startOfDay();
        $toExclusive = $toDate->copy()->addDay();
        $entries = [];

        $rentals = Rental::query()
            ->where('client_id', $vehicle->client_id)
            ->where('vehicle_id', $vehicle->id)
            ->whereIn('status', ['pending', 'approved'])
            ->where('rental_start', '<', $toExclusive)
            ->where('rental_end', '>', $fromDate->toDateTimeString())
            ->when($includeCustomer, fn ($query) => $query->with('user:id,name'))
            ->get();

        foreach ($rentals as $rental) {
            $rentalStart = Carbon::parse($rental->rental_start);
            $rentalEnd = $rental->rental_end
                ? Carbon::parse($rental->rental_end)
                : $rentalStart->copy()->addDay();
            $lastOccupiedDate = $rentalEnd->copy()->subSecond()->startOfDay();
            $day = $rentalStart->copy()->startOfDay()->max($fromDate);

            while ($day->lte($lastOccupiedDate) && $day->lte($toDate)) {
                $date = $day->toDateString();
                $entries[$date] = [
                    'date' => $date,
                    'type' => 'booked',
                    'label' => 'Booked',
                    'status' => $rental->status,
                    ...($includeCustomer ? ['customer' => $rental->user?->name ?? 'Customer'] : []),
                ];
                $day->addDay();
            }
        }

        $maintenanceDates = $vehicle->maintenanceDates()
            ->whereBetween('maintenance_date', [$fromDate->toDateString(), $toDate->toDateString()])
            ->get(['maintenance_date', 'note']);

        foreach ($maintenanceDates as $maintenance) {
            $date = Carbon::parse($maintenance->maintenance_date)->toDateString();
            $entries[$date] = [
                'date' => $date,
                'type' => 'maintenance',
                'label' => $maintenance->note ?: 'Under maintenance',
            ];
        }

        ksort($entries);
        return collect(array_values($entries));
    }

    public function hasMaintenanceConflict(Vehicle $vehicle, Carbon $start, Carbon $end): bool
    {
        return $vehicle->maintenanceDates()
            ->whereBetween('maintenance_date', [$start->toDateString(), $end->copy()->subSecond()->toDateString()])
            ->exists();
    }

    public function hasBookingConflict(int $clientId, int $vehicleId, Carbon $start, Carbon $end, ?int $exceptRentalId = null): bool
    {
        return Rental::query()
            ->where('client_id', $clientId)
            ->where('vehicle_id', $vehicleId)
            ->whereIn('status', ['pending', 'approved'])
            ->where('rental_start', '<', $end)
            ->where('rental_end', '>', $start->toDateTimeString())
            ->when($exceptRentalId, fn ($query) => $query->where('id', '!=', $exceptRentalId))
            ->exists();
    }
}
```

## Routes and configuration

<a id="source-file-042"></a>
### 042 artisan

```php
#!/usr/bin/env php
<?php

use Illuminate\Foundation\Application;
use Symfony\Component\Console\Input\ArgvInput;

define('LARAVEL_START', microtime(true));

// Register the Composer autoloader...
require __DIR__.'/vendor/autoload.php';

// Bootstrap Laravel and handle the command...
/** @var Application $app */
$app = require_once __DIR__.'/bootstrap/app.php';

$status = $app->handleCommand(new ArgvInput);

exit($status);
```

<a id="source-file-043"></a>
### 043 bootstrap/app.php

```php
<?php

use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__.'/../routes/web.php',
        api: __DIR__.'/../routes/api.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware): void {
        $middleware->alias([
            'admin' => \App\Http\Middleware\AdminMiddleware::class,
            'client.admin' => \App\Http\Middleware\ClientAdminMiddleware::class,
            'user' => \App\Http\Middleware\UserMiddleware::class,
            'super.admin' => \App\Http\Middleware\SuperAdminMiddleware::class,
            'tenant.subscription' => \App\Http\Middleware\TenantSubscriptionMiddleware::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions): void {
        //
    })->create();
```

<a id="source-file-044"></a>
### 044 bootstrap/providers.php

```php
<?php

return [
    App\Providers\AppServiceProvider::class,
];
```

<a id="source-file-045"></a>
### 045 capacitor.config.json

```json
{
  "appId": "com.carrent.customer",
  "appName": "Drivora",
  "webDir": "android-user/www",
  "server": {
    "hostname": "carrent.localhost",
    "androidScheme": "http",
    "cleartext": true
  },
  "android": {
    "backgroundColor": "#0c1625"
  }
}
```

<a id="source-file-046"></a>
### 046 composer.json

```json
{
    "$schema": "https://getcomposer.org/schema.json",
    "name": "laravel/laravel",
    "type": "project",
    "description": "The skeleton application for the Laravel framework.",
    "keywords": ["laravel", "framework"],
    "license": "MIT",
    "require": {
        "php": "^8.2",
        "inertiajs/inertia-laravel": "^2.0",
        "laravel/framework": "^12.0",
        "laravel/sanctum": "^4.3",
        "laravel/tinker": "^2.10.1"
    },
    "require-dev": {
        "fakerphp/faker": "^1.23",
        "laravel/pail": "^1.2.2",
        "laravel/pint": "^1.24",
        "laravel/sail": "^1.41",
        "mockery/mockery": "^1.6",
        "nunomaduro/collision": "^8.6",
        "phpunit/phpunit": "^11.5.3"
    },
    "autoload": {
        "psr-4": {
            "App\\": "app/",
            "Database\\Factories\\": "database/factories/",
            "Database\\Seeders\\": "database/seeders/"
        }
    },
    "autoload-dev": {
        "psr-4": {
            "Tests\\": "tests/"
        }
    },
    "scripts": {
        "setup": [
            "composer install",
            "@php -r \"file_exists('.env') || copy('.env.example', '.env');\"",
            "@php artisan key:generate",
            "@php artisan migrate --force",
            "npm install",
            "npm run build"
        ],
        "dev": [
            "Composer\\Config::disableProcessTimeout",
            "npx concurrently -c \"#93c5fd,#c4b5fd,#fb7185,#fdba74\" \"php artisan serve\" \"php artisan queue:listen --tries=1\" \"php artisan pail --timeout=0\" \"npm run dev\" --names=server,queue,logs,vite --kill-others"
        ],
        "test": [
            "@php artisan config:clear --ansi",
            "@php artisan test"
        ],
        "post-autoload-dump": [
            "Illuminate\\Foundation\\ComposerScripts::postAutoloadDump",
            "@php artisan package:discover --ansi"
        ],
        "post-update-cmd": [
            "@php artisan vendor:publish --tag=laravel-assets --ansi --force"
        ],
        "post-root-package-install": [
            "@php -r \"file_exists('.env') || copy('.env.example', '.env');\""
        ],
        "post-create-project-cmd": [
            "@php artisan key:generate --ansi",
            "@php -r \"file_exists('database/database.sqlite') || touch('database/database.sqlite');\"",
            "@php artisan migrate --graceful --ansi"
        ],
        "pre-package-uninstall": [
            "Illuminate\\Foundation\\ComposerScripts::prePackageUninstall"
        ]
    },
    "extra": {
        "laravel": {
            "dont-discover": []
        }
    },
    "config": {
        "optimize-autoloader": true,
        "preferred-install": "dist",
        "sort-packages": true,
        "allow-plugins": {
            "pestphp/pest-plugin": true,
            "php-http/discovery": true
        }
    },
    "minimum-stability": "stable",
    "prefer-stable": true
}
```

<a id="source-file-047"></a>
### 047 config/app.php

```php
<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Application Name
    |--------------------------------------------------------------------------
    |
    | This value is the name of your application, which will be used when the
    | framework needs to place the application's name in a notification or
    | other UI elements where an application name needs to be displayed.
    |
    */

    'name' => env('APP_NAME', 'Laravel'),

    /*
    |--------------------------------------------------------------------------
    | Application Environment
    |--------------------------------------------------------------------------
    |
    | This value determines the "environment" your application is currently
    | running in. This may determine how you prefer to configure various
    | services the application utilizes. Set this in your ".env" file.
    |
    */

    'env' => env('APP_ENV', 'production'),

    /*
    |--------------------------------------------------------------------------
    | Application Debug Mode
    |--------------------------------------------------------------------------
    |
    | When your application is in debug mode, detailed error messages with
    | stack traces will be shown on every error that occurs within your
    | application. If disabled, a simple generic error page is shown.
    |
    */

    'debug' => (bool) env('APP_DEBUG', false),

    /*
    |--------------------------------------------------------------------------
    | Application URL
    |--------------------------------------------------------------------------
    |
    | This URL is used by the console to properly generate URLs when using
    | the Artisan command line tool. You should set this to the root of
    | the application so that it's available within Artisan commands.
    |
    */

    'url' => env('APP_URL', 'http://localhost'),

    /*
    |--------------------------------------------------------------------------
    | Application Timezone
    |--------------------------------------------------------------------------
    |
    | Here you may specify the default timezone for your application, which
    | will be used by the PHP date and date-time functions. The timezone
    | is set to "UTC" by default as it is suitable for most use cases.
    |
    */

    'timezone' => 'UTC',

    /*
    |--------------------------------------------------------------------------
    | Application Locale Configuration
    |--------------------------------------------------------------------------
    |
    | The application locale determines the default locale that will be used
    | by Laravel's translation / localization methods. This option can be
    | set to any locale for which you plan to have translation strings.
    |
    */

    'locale' => env('APP_LOCALE', 'en'),

    'fallback_locale' => env('APP_FALLBACK_LOCALE', 'en'),

    'faker_locale' => env('APP_FAKER_LOCALE', 'en_US'),

    /*
    |--------------------------------------------------------------------------
    | Encryption Key
    |--------------------------------------------------------------------------
    |
    | This key is utilized by Laravel's encryption services and should be set
    | to a random, 32 character string to ensure that all encrypted values
    | are secure. You should do this prior to deploying the application.
    |
    */

    'cipher' => 'AES-256-CBC',

    'key' => env('APP_KEY'),

    'previous_keys' => [
        ...array_filter(
            explode(',', (string) env('APP_PREVIOUS_KEYS', ''))
        ),
    ],

    /*
    |--------------------------------------------------------------------------
    | Maintenance Mode Driver
    |--------------------------------------------------------------------------
    |
    | These configuration options determine the driver used to determine and
    | manage Laravel's "maintenance mode" status. The "cache" driver will
    | allow maintenance mode to be controlled across multiple machines.
    |
    | Supported drivers: "file", "cache"
    |
    */

    'maintenance' => [
        'driver' => env('APP_MAINTENANCE_DRIVER', 'file'),
        'store' => env('APP_MAINTENANCE_STORE', 'database'),
    ],

];
```

<a id="source-file-048"></a>
### 048 config/auth.php

```php
<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Authentication Defaults
    |--------------------------------------------------------------------------
    */

    'defaults' => [
        'guard' => 'web',
        'passwords' => 'users',
    ],

    /*
    |--------------------------------------------------------------------------
    | Authentication Guards
    |--------------------------------------------------------------------------
    */

    'guards' => [

        // Web (not used in Expo, but keep it)
        'web' => [
            'driver' => 'session',
            'provider' => 'users',
        ],

        // API (USED BY EXPO USERS)
        'api' => [
            'driver' => 'sanctum',
            'provider' => 'users',
        ],

         'admin' => [
        'driver' => 'sanctum',
        'provider' => 'admins',
    ],
    ],

    /*
    |--------------------------------------------------------------------------
    | User Providers
    |--------------------------------------------------------------------------
    */

    'providers' => [

        // Users (Expo app)
        'users' => [
            'driver' => 'eloquent',
            'model' => App\Models\User::class,
        ],
    ],

    /*
    |--------------------------------------------------------------------------
    | Resetting Passwords
    |--------------------------------------------------------------------------
    */

    'passwords' => [

        'users' => [
            'provider' => 'users',
            'table' => 'password_reset_tokens',
            'expire' => 60,
            'throttle' => 60,
        ],

        'admins' => [
            'provider' => 'admins',
            'table' => 'password_reset_tokens',
            'expire' => 60,
            'throttle' => 60,
        ],
    ],

    /*
    |--------------------------------------------------------------------------
    | Password Confirmation Timeout
    |--------------------------------------------------------------------------
    */

    'password_timeout' => 10800,

];
```

<a id="source-file-049"></a>
### 049 config/cache.php

```php
<?php

use Illuminate\Support\Str;

return [

    /*
    |--------------------------------------------------------------------------
    | Default Cache Store
    |--------------------------------------------------------------------------
    |
    | This option controls the default cache store that will be used by the
    | framework. This connection is utilized if another isn't explicitly
    | specified when running a cache operation inside the application.
    |
    */

    'default' => env('CACHE_STORE', 'database'),

    /*
    |--------------------------------------------------------------------------
    | Cache Stores
    |--------------------------------------------------------------------------
    |
    | Here you may define all of the cache "stores" for your application as
    | well as their drivers. You may even define multiple stores for the
    | same cache driver to group types of items stored in your caches.
    |
    | Supported drivers: "array", "database", "file", "memcached",
    |                    "redis", "dynamodb", "octane",
    |                    "failover", "null"
    |
    */

    'stores' => [

        'array' => [
            'driver' => 'array',
            'serialize' => false,
        ],

        'database' => [
            'driver' => 'database',
            'connection' => env('DB_CACHE_CONNECTION'),
            'table' => env('DB_CACHE_TABLE', 'cache'),
            'lock_connection' => env('DB_CACHE_LOCK_CONNECTION'),
            'lock_table' => env('DB_CACHE_LOCK_TABLE'),
        ],

        'file' => [
            'driver' => 'file',
            'path' => storage_path('framework/cache/data'),
            'lock_path' => storage_path('framework/cache/data'),
        ],

        'memcached' => [
            'driver' => 'memcached',
            'persistent_id' => env('MEMCACHED_PERSISTENT_ID'),
            'sasl' => [
                env('MEMCACHED_USERNAME'),
                env('MEMCACHED_PASSWORD'),
            ],
            'options' => [
                // Memcached::OPT_CONNECT_TIMEOUT => 2000,
            ],
            'servers' => [
                [
                    'host' => env('MEMCACHED_HOST', '127.0.0.1'),
                    'port' => env('MEMCACHED_PORT', 11211),
                    'weight' => 100,
                ],
            ],
        ],

        'redis' => [
            'driver' => 'redis',
            'connection' => env('REDIS_CACHE_CONNECTION', 'cache'),
            'lock_connection' => env('REDIS_CACHE_LOCK_CONNECTION', 'default'),
        ],

        'dynamodb' => [
            'driver' => 'dynamodb',
            'key' => env('AWS_ACCESS_KEY_ID'),
            'secret' => env('AWS_SECRET_ACCESS_KEY'),
            'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
            'table' => env('DYNAMODB_CACHE_TABLE', 'cache'),
            'endpoint' => env('DYNAMODB_ENDPOINT'),
        ],

        'octane' => [
            'driver' => 'octane',
        ],

        'failover' => [
            'driver' => 'failover',
            'stores' => [
                'database',
                'array',
            ],
        ],

    ],

    /*
    |--------------------------------------------------------------------------
    | Cache Key Prefix
    |--------------------------------------------------------------------------
    |
    | When utilizing the APC, database, memcached, Redis, and DynamoDB cache
    | stores, there might be other applications using the same cache. For
    | that reason, you may prefix every cache key to avoid collisions.
    |
    */

    'prefix' => env('CACHE_PREFIX', Str::slug((string) env('APP_NAME', 'laravel')).'-cache-'),

];
```

<a id="source-file-050"></a>
### 050 config/cors.php

```php
<?php

return [
    'paths' => ['api/*', 'sanctum/csrf-cookie'],
    'allowed_methods' => ['*'],
    'allowed_origins' => ['http://carrent.localhost'],
    'allowed_origins_patterns' => [],
    'allowed_headers' => ['*'],
    'exposed_headers' => [],
    'max_age' => 0,
    'supports_credentials' => true,
];
```

<a id="source-file-051"></a>
### 051 config/database.php

```php
<?php

use Illuminate\Support\Str;

return [

    /*
    |--------------------------------------------------------------------------
    | Default Database Connection Name
    |--------------------------------------------------------------------------
    |
    | Here you may specify which of the database connections below you wish
    | to use as your default connection for database operations. This is
    | the connection which will be utilized unless another connection
    | is explicitly specified when you execute a query / statement.
    |
    */

    'default' => env('DB_CONNECTION', 'sqlite'),

    /*
    |--------------------------------------------------------------------------
    | Database Connections
    |--------------------------------------------------------------------------
    |
    | Below are all of the database connections defined for your application.
    | An example configuration is provided for each database system which
    | is supported by Laravel. You're free to add / remove connections.
    |
    */

    'connections' => [

        'sqlite' => [
            'driver' => 'sqlite',
            'url' => env('DB_URL'),
            'database' => env('DB_DATABASE', database_path('database.sqlite')),
            'prefix' => '',
            'foreign_key_constraints' => env('DB_FOREIGN_KEYS', true),
            'busy_timeout' => null,
            'journal_mode' => null,
            'synchronous' => null,
            'transaction_mode' => 'DEFERRED',
        ],

        'mysql' => [
            'driver' => 'mysql',
            'url' => env('DB_URL'),
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '3306'),
            'database' => env('DB_DATABASE', 'laravel'),
            'username' => env('DB_USERNAME', 'root'),
            'password' => env('DB_PASSWORD', ''),
            'unix_socket' => env('DB_SOCKET', ''),
            'charset' => env('DB_CHARSET', 'utf8mb4'),
            'collation' => env('DB_COLLATION', 'utf8mb4_unicode_ci'),
            'prefix' => '',
            'prefix_indexes' => true,
            'strict' => true,
            'engine' => null,
            'options' => extension_loaded('pdo_mysql') ? array_filter([
                PDO::MYSQL_ATTR_SSL_CA => env('MYSQL_ATTR_SSL_CA'),
            ]) : [],
        ],

        'mariadb' => [
            'driver' => 'mariadb',
            'url' => env('DB_URL'),
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '3306'),
            'database' => env('DB_DATABASE', 'laravel'),
            'username' => env('DB_USERNAME', 'root'),
            'password' => env('DB_PASSWORD', ''),
            'unix_socket' => env('DB_SOCKET', ''),
            'charset' => env('DB_CHARSET', 'utf8mb4'),
            'collation' => env('DB_COLLATION', 'utf8mb4_unicode_ci'),
            'prefix' => '',
            'prefix_indexes' => true,
            'strict' => true,
            'engine' => null,
            'options' => extension_loaded('pdo_mysql') ? array_filter([
                PDO::MYSQL_ATTR_SSL_CA => env('MYSQL_ATTR_SSL_CA'),
            ]) : [],
        ],

        'pgsql' => [
            'driver' => 'pgsql',
            'url' => env('DB_URL'),
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '5432'),
            'database' => env('DB_DATABASE', 'laravel'),
            'username' => env('DB_USERNAME', 'root'),
            'password' => env('DB_PASSWORD', ''),
            'charset' => env('DB_CHARSET', 'utf8'),
            'prefix' => '',
            'prefix_indexes' => true,
            'search_path' => 'public',
            'sslmode' => env('DB_SSLMODE', 'prefer'),
        ],

        'sqlsrv' => [
            'driver' => 'sqlsrv',
            'url' => env('DB_URL'),
            'host' => env('DB_HOST', 'localhost'),
            'port' => env('DB_PORT', '1433'),
            'database' => env('DB_DATABASE', 'laravel'),
            'username' => env('DB_USERNAME', 'root'),
            'password' => env('DB_PASSWORD', ''),
            'charset' => env('DB_CHARSET', 'utf8'),
            'prefix' => '',
            'prefix_indexes' => true,
            // 'encrypt' => env('DB_ENCRYPT', 'yes'),
            // 'trust_server_certificate' => env('DB_TRUST_SERVER_CERTIFICATE', 'false'),
        ],

    ],

    /*
    |--------------------------------------------------------------------------
    | Migration Repository Table
    |--------------------------------------------------------------------------
    |
    | This table keeps track of all the migrations that have already run for
    | your application. Using this information, we can determine which of
    | the migrations on disk haven't actually been run on the database.
    |
    */

    'migrations' => [
        'table' => 'migrations',
        'update_date_on_publish' => true,
    ],

    /*
    |--------------------------------------------------------------------------
    | Redis Databases
    |--------------------------------------------------------------------------
    |
    | Redis is an open source, fast, and advanced key-value store that also
    | provides a richer body of commands than a typical key-value system
    | such as Memcached. You may define your connection settings here.
    |
    */

    'redis' => [

        'client' => env('REDIS_CLIENT', 'phpredis'),

        'options' => [
            'cluster' => env('REDIS_CLUSTER', 'redis'),
            'prefix' => env('REDIS_PREFIX', Str::slug((string) env('APP_NAME', 'laravel')).'-database-'),
            'persistent' => env('REDIS_PERSISTENT', false),
        ],

        'default' => [
            'url' => env('REDIS_URL'),
            'host' => env('REDIS_HOST', '127.0.0.1'),
            'username' => env('REDIS_USERNAME'),
            'password' => env('REDIS_PASSWORD'),
            'port' => env('REDIS_PORT', '6379'),
            'database' => env('REDIS_DB', '0'),
            'max_retries' => env('REDIS_MAX_RETRIES', 3),
            'backoff_algorithm' => env('REDIS_BACKOFF_ALGORITHM', 'decorrelated_jitter'),
            'backoff_base' => env('REDIS_BACKOFF_BASE', 100),
            'backoff_cap' => env('REDIS_BACKOFF_CAP', 1000),
        ],

        'cache' => [
            'url' => env('REDIS_URL'),
            'host' => env('REDIS_HOST', '127.0.0.1'),
            'username' => env('REDIS_USERNAME'),
            'password' => env('REDIS_PASSWORD'),
            'port' => env('REDIS_PORT', '6379'),
            'database' => env('REDIS_CACHE_DB', '1'),
            'max_retries' => env('REDIS_MAX_RETRIES', 3),
            'backoff_algorithm' => env('REDIS_BACKOFF_ALGORITHM', 'decorrelated_jitter'),
            'backoff_base' => env('REDIS_BACKOFF_BASE', 100),
            'backoff_cap' => env('REDIS_BACKOFF_CAP', 1000),
        ],

    ],

];
```

<a id="source-file-052"></a>
### 052 config/filesystems.php

```php
<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Default Filesystem Disk
    |--------------------------------------------------------------------------
    |
    | Here you may specify the default filesystem disk that should be used
    | by the framework. The "local" disk, as well as a variety of cloud
    | based disks are available to your application for file storage.
    |
    */

    'default' => env('FILESYSTEM_DISK', 'local'),

    /*
    |--------------------------------------------------------------------------
    | Filesystem Disks
    |--------------------------------------------------------------------------
    |
    | Below you may configure as many filesystem disks as necessary, and you
    | may even configure multiple disks for the same driver. Examples for
    | most supported storage drivers are configured here for reference.
    |
    | Supported drivers: "local", "ftp", "sftp", "s3"
    |
    */

    'disks' => [

        'local' => [
            'driver' => 'local',
            'root' => storage_path('app/private'),
            'serve' => true,
            'throw' => false,
            'report' => false,
        ],

        'public' => [
            'driver' => 'local',
            'root' => storage_path('app/public'),
            'url' => env('APP_URL').'/storage',
            'visibility' => 'public',
            'throw' => false,
            'report' => false,
        ],

        's3' => [
            'driver' => 's3',
            'key' => env('AWS_ACCESS_KEY_ID'),
            'secret' => env('AWS_SECRET_ACCESS_KEY'),
            'region' => env('AWS_DEFAULT_REGION'),
            'bucket' => env('AWS_BUCKET'),
            'url' => env('AWS_URL'),
            'endpoint' => env('AWS_ENDPOINT'),
            'use_path_style_endpoint' => env('AWS_USE_PATH_STYLE_ENDPOINT', false),
            'throw' => false,
            'report' => false,
        ],

    ],

    /*
    |--------------------------------------------------------------------------
    | Symbolic Links
    |--------------------------------------------------------------------------
    |
    | Here you may configure the symbolic links that will be created when the
    | `storage:link` Artisan command is executed. The array keys should be
    | the locations of the links and the values should be their targets.
    |
    */

    'links' => [
        public_path('storage') => storage_path('app/public'),
    ],

];
```

<a id="source-file-053"></a>
### 053 config/logging.php

```php
<?php

use Monolog\Handler\NullHandler;
use Monolog\Handler\StreamHandler;
use Monolog\Handler\SyslogUdpHandler;
use Monolog\Processor\PsrLogMessageProcessor;

return [

    /*
    |--------------------------------------------------------------------------
    | Default Log Channel
    |--------------------------------------------------------------------------
    |
    | This option defines the default log channel that is utilized to write
    | messages to your logs. The value provided here should match one of
    | the channels present in the list of "channels" configured below.
    |
    */

    'default' => env('LOG_CHANNEL', 'stack'),

    /*
    |--------------------------------------------------------------------------
    | Deprecations Log Channel
    |--------------------------------------------------------------------------
    |
    | This option controls the log channel that should be used to log warnings
    | regarding deprecated PHP and library features. This allows you to get
    | your application ready for upcoming major versions of dependencies.
    |
    */

    'deprecations' => [
        'channel' => env('LOG_DEPRECATIONS_CHANNEL', 'null'),
        'trace' => env('LOG_DEPRECATIONS_TRACE', false),
    ],

    /*
    |--------------------------------------------------------------------------
    | Log Channels
    |--------------------------------------------------------------------------
    |
    | Here you may configure the log channels for your application. Laravel
    | utilizes the Monolog PHP logging library, which includes a variety
    | of powerful log handlers and formatters that you're free to use.
    |
    | Available drivers: "single", "daily", "slack", "syslog",
    |                    "errorlog", "monolog", "custom", "stack"
    |
    */

    'channels' => [

        'stack' => [
            'driver' => 'stack',
            'channels' => explode(',', (string) env('LOG_STACK', 'single')),
            'ignore_exceptions' => false,
        ],

        'single' => [
            'driver' => 'single',
            'path' => storage_path('logs/laravel.log'),
            'level' => env('LOG_LEVEL', 'debug'),
            'replace_placeholders' => true,
        ],

        'daily' => [
            'driver' => 'daily',
            'path' => storage_path('logs/laravel.log'),
            'level' => env('LOG_LEVEL', 'debug'),
            'days' => env('LOG_DAILY_DAYS', 14),
            'replace_placeholders' => true,
        ],

        'slack' => [
            'driver' => 'slack',
            'url' => env('LOG_SLACK_WEBHOOK_URL'),
            'username' => env('LOG_SLACK_USERNAME', 'Laravel Log'),
            'emoji' => env('LOG_SLACK_EMOJI', ':boom:'),
            'level' => env('LOG_LEVEL', 'critical'),
            'replace_placeholders' => true,
        ],

        'papertrail' => [
            'driver' => 'monolog',
            'level' => env('LOG_LEVEL', 'debug'),
            'handler' => env('LOG_PAPERTRAIL_HANDLER', SyslogUdpHandler::class),
            'handler_with' => [
                'host' => env('PAPERTRAIL_URL'),
                'port' => env('PAPERTRAIL_PORT'),
                'connectionString' => 'tls://'.env('PAPERTRAIL_URL').':'.env('PAPERTRAIL_PORT'),
            ],
            'processors' => [PsrLogMessageProcessor::class],
        ],

        'stderr' => [
            'driver' => 'monolog',
            'level' => env('LOG_LEVEL', 'debug'),
            'handler' => StreamHandler::class,
            'handler_with' => [
                'stream' => 'php://stderr',
            ],
            'formatter' => env('LOG_STDERR_FORMATTER'),
            'processors' => [PsrLogMessageProcessor::class],
        ],

        'syslog' => [
            'driver' => 'syslog',
            'level' => env('LOG_LEVEL', 'debug'),
            'facility' => env('LOG_SYSLOG_FACILITY', LOG_USER),
            'replace_placeholders' => true,
        ],

        'errorlog' => [
            'driver' => 'errorlog',
            'level' => env('LOG_LEVEL', 'debug'),
            'replace_placeholders' => true,
        ],

        'null' => [
            'driver' => 'monolog',
            'handler' => NullHandler::class,
        ],

        'emergency' => [
            'path' => storage_path('logs/laravel.log'),
        ],

    ],

];
```

<a id="source-file-054"></a>
### 054 config/mail.php

```php
<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Default Mailer
    |--------------------------------------------------------------------------
    |
    | This option controls the default mailer that is used to send all email
    | messages unless another mailer is explicitly specified when sending
    | the message. All additional mailers can be configured within the
    | "mailers" array. Examples of each type of mailer are provided.
    |
    */

    'default' => env('MAIL_MAILER', 'log'),

    /*
    |--------------------------------------------------------------------------
    | Mailer Configurations
    |--------------------------------------------------------------------------
    |
    | Here you may configure all of the mailers used by your application plus
    | their respective settings. Several examples have been configured for
    | you and you are free to add your own as your application requires.
    |
    | Laravel supports a variety of mail "transport" drivers that can be used
    | when delivering an email. You may specify which one you're using for
    | your mailers below. You may also add additional mailers if needed.
    |
    | Supported: "smtp", "sendmail", "mailgun", "ses", "ses-v2",
    |            "postmark", "resend", "log", "array",
    |            "failover", "roundrobin"
    |
    */

    'mailers' => [

        'smtp' => [
            'transport' => 'smtp',
            'scheme' => env('MAIL_SCHEME'),
            'url' => env('MAIL_URL'),
            'host' => env('MAIL_HOST', '127.0.0.1'),
            'port' => env('MAIL_PORT', 2525),
            'username' => env('MAIL_USERNAME'),
            'password' => env('MAIL_PASSWORD'),
            'timeout' => null,
            'local_domain' => env('MAIL_EHLO_DOMAIN', parse_url((string) env('APP_URL', 'http://localhost'), PHP_URL_HOST)),
        ],

        'ses' => [
            'transport' => 'ses',
        ],

        'postmark' => [
            'transport' => 'postmark',
            // 'message_stream_id' => env('POSTMARK_MESSAGE_STREAM_ID'),
            // 'client' => [
            //     'timeout' => 5,
            // ],
        ],

        'resend' => [
            'transport' => 'resend',
        ],

        'sendmail' => [
            'transport' => 'sendmail',
            'path' => env('MAIL_SENDMAIL_PATH', '/usr/sbin/sendmail -bs -i'),
        ],

        'log' => [
            'transport' => 'log',
            'channel' => env('MAIL_LOG_CHANNEL'),
        ],

        'array' => [
            'transport' => 'array',
        ],

        'failover' => [
            'transport' => 'failover',
            'mailers' => [
                'smtp',
                'log',
            ],
            'retry_after' => 60,
        ],

        'roundrobin' => [
            'transport' => 'roundrobin',
            'mailers' => [
                'ses',
                'postmark',
            ],
            'retry_after' => 60,
        ],

    ],

    /*
    |--------------------------------------------------------------------------
    | Global "From" Address
    |--------------------------------------------------------------------------
    |
    | You may wish for all emails sent by your application to be sent from
    | the same address. Here you may specify a name and address that is
    | used globally for all emails that are sent by your application.
    |
    */

    'from' => [
        'address' => env('MAIL_FROM_ADDRESS', 'hello@example.com'),
        'name' => env('MAIL_FROM_NAME', 'Example'),
    ],

];
```

<a id="source-file-055"></a>
### 055 config/queue.php

```php
<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Default Queue Connection Name
    |--------------------------------------------------------------------------
    |
    | Laravel's queue supports a variety of backends via a single, unified
    | API, giving you convenient access to each backend using identical
    | syntax for each. The default queue connection is defined below.
    |
    */

    'default' => env('QUEUE_CONNECTION', 'database'),

    /*
    |--------------------------------------------------------------------------
    | Queue Connections
    |--------------------------------------------------------------------------
    |
    | Here you may configure the connection options for every queue backend
    | used by your application. An example configuration is provided for
    | each backend supported by Laravel. You're also free to add more.
    |
    | Drivers: "sync", "database", "beanstalkd", "sqs", "redis",
    |          "deferred", "background", "failover", "null"
    |
    */

    'connections' => [

        'sync' => [
            'driver' => 'sync',
        ],

        'database' => [
            'driver' => 'database',
            'connection' => env('DB_QUEUE_CONNECTION'),
            'table' => env('DB_QUEUE_TABLE', 'jobs'),
            'queue' => env('DB_QUEUE', 'default'),
            'retry_after' => (int) env('DB_QUEUE_RETRY_AFTER', 90),
            'after_commit' => false,
        ],

        'beanstalkd' => [
            'driver' => 'beanstalkd',
            'host' => env('BEANSTALKD_QUEUE_HOST', 'localhost'),
            'queue' => env('BEANSTALKD_QUEUE', 'default'),
            'retry_after' => (int) env('BEANSTALKD_QUEUE_RETRY_AFTER', 90),
            'block_for' => 0,
            'after_commit' => false,
        ],

        'sqs' => [
            'driver' => 'sqs',
            'key' => env('AWS_ACCESS_KEY_ID'),
            'secret' => env('AWS_SECRET_ACCESS_KEY'),
            'prefix' => env('SQS_PREFIX', 'https://sqs.us-east-1.amazonaws.com/your-account-id'),
            'queue' => env('SQS_QUEUE', 'default'),
            'suffix' => env('SQS_SUFFIX'),
            'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
            'after_commit' => false,
        ],

        'redis' => [
            'driver' => 'redis',
            'connection' => env('REDIS_QUEUE_CONNECTION', 'default'),
            'queue' => env('REDIS_QUEUE', 'default'),
            'retry_after' => (int) env('REDIS_QUEUE_RETRY_AFTER', 90),
            'block_for' => null,
            'after_commit' => false,
        ],

        'deferred' => [
            'driver' => 'deferred',
        ],

        'background' => [
            'driver' => 'background',
        ],

        'failover' => [
            'driver' => 'failover',
            'connections' => [
                'database',
                'deferred',
            ],
        ],

    ],

    /*
    |--------------------------------------------------------------------------
    | Job Batching
    |--------------------------------------------------------------------------
    |
    | The following options configure the database and table that store job
    | batching information. These options can be updated to any database
    | connection and table which has been defined by your application.
    |
    */

    'batching' => [
        'database' => env('DB_CONNECTION', 'sqlite'),
        'table' => 'job_batches',
    ],

    /*
    |--------------------------------------------------------------------------
    | Failed Queue Jobs
    |--------------------------------------------------------------------------
    |
    | These options configure the behavior of failed queue job logging so you
    | can control how and where failed jobs are stored. Laravel ships with
    | support for storing failed jobs in a simple file or in a database.
    |
    | Supported drivers: "database-uuids", "dynamodb", "file", "null"
    |
    */

    'failed' => [
        'driver' => env('QUEUE_FAILED_DRIVER', 'database-uuids'),
        'database' => env('DB_CONNECTION', 'sqlite'),
        'table' => 'failed_jobs',
    ],

];
```

<a id="source-file-056"></a>
### 056 config/rental.php

```php
<?php

return [
    // Capstone policy default. Change this value if the project policy changes.
    'senior_pwd_discount_percent' => (float) env('RENTAL_SENIOR_PWD_DISCOUNT_PERCENT', 20),
    'timezone' => env('RENTAL_TIMEZONE', 'Asia/Manila'),
];
```

<a id="source-file-057"></a>
### 057 config/sanctum.php

```php
<?php

use Illuminate\Cookie\Middleware\EncryptCookies;
use Illuminate\Foundation\Http\Middleware\ValidateCsrfToken;
use Laravel\Sanctum\Http\Middleware\AuthenticateSession;
use Laravel\Sanctum\Sanctum;

return [

    /*
    |--------------------------------------------------------------------------
    | Stateful Domains
    |--------------------------------------------------------------------------
    |
    | Requests from the following domains / hosts will receive stateful API
    | authentication cookies. Typically, these should include your local
    | and production domains which access your API via a frontend SPA.
    |
    */

    'stateful' => explode(',', env('SANCTUM_STATEFUL_DOMAINS', sprintf(
        '%s%s',
        'localhost,localhost:3000,127.0.0.1,127.0.0.1:8000,::1',
        Sanctum::currentApplicationUrlWithPort(),
        // Sanctum::currentRequestHost(),
    ))),

    /*
    |--------------------------------------------------------------------------
    | Sanctum Guards
    |--------------------------------------------------------------------------
    |
    | This array contains the authentication guards that will be checked when
    | Sanctum is trying to authenticate a request. If none of these guards
    | are able to authenticate the request, Sanctum will use the bearer
    | token that's present on an incoming request for authentication.
    |
    */

    'guard' => ['web'],

    /*
    |--------------------------------------------------------------------------
    | Expiration Minutes
    |--------------------------------------------------------------------------
    |
    | This value controls the number of minutes until an issued token will be
    | considered expired. This will override any values set in the token's
    | "expires_at" attribute, but first-party sessions are not affected.
    |
    */

    'expiration' => null,

    /*
    |--------------------------------------------------------------------------
    | Token Prefix
    |--------------------------------------------------------------------------
    |
    | Sanctum can prefix new tokens in order to take advantage of numerous
    | security scanning initiatives maintained by open source platforms
    | that notify developers if they commit tokens into repositories.
    |
    | See: https://docs.github.com/en/code-security/secret-scanning/about-secret-scanning
    |
    */

    'token_prefix' => env('SANCTUM_TOKEN_PREFIX', ''),

    /*
    |--------------------------------------------------------------------------
    | Sanctum Middleware
    |--------------------------------------------------------------------------
    |
    | When authenticating your first-party SPA with Sanctum you may need to
    | customize some of the middleware Sanctum uses while processing the
    | request. You may change the middleware listed below as required.
    |
    */

    'middleware' => [
        'authenticate_session' => AuthenticateSession::class,
        'encrypt_cookies' => EncryptCookies::class,
        'validate_csrf_token' => ValidateCsrfToken::class,
    ],

];
```

<a id="source-file-058"></a>
### 058 config/services.php

```php
<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Third Party Services
    |--------------------------------------------------------------------------
    |
    | This file is for storing the credentials for third party services such
    | as Mailgun, Postmark, AWS and more. This file provides the de facto
    | location for this type of information, allowing packages to have
    | a conventional file to locate the various service credentials.
    |
    */

    'postmark' => [
        'key' => env('POSTMARK_API_KEY'),
    ],

    'resend' => [
        'key' => env('RESEND_API_KEY'),
    ],

    'supabase' => [
        'url' => env('SUPABASE_URL'),
        'service_role_key' => env('SUPABASE_SERVICE_ROLE_KEY'),
        'vehicle_bucket' => env('SUPABASE_VEHICLE_BUCKET', 'vehicle-images'),
        'proof_bucket' => env('SUPABASE_PROOF_BUCKET', 'rental-proofs'),
    ],

    'ses' => [
        'key' => env('AWS_ACCESS_KEY_ID'),
        'secret' => env('AWS_SECRET_ACCESS_KEY'),
        'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
    ],

    'slack' => [
        'notifications' => [
            'bot_user_oauth_token' => env('SLACK_BOT_USER_OAUTH_TOKEN'),
            'channel' => env('SLACK_BOT_USER_DEFAULT_CHANNEL'),
        ],
    ],

];
```

<a id="source-file-059"></a>
### 059 config/session.php

```php
<?php

use Illuminate\Support\Str;

return [

    /*
    |--------------------------------------------------------------------------
    | Default Session Driver
    |--------------------------------------------------------------------------
    |
    | This option determines the default session driver that is utilized for
    | incoming requests. Laravel supports a variety of storage options to
    | persist session data. Database storage is a great default choice.
    |
    | Supported: "file", "cookie", "database", "memcached",
    |            "redis", "dynamodb", "array"
    |
    */

    'driver' => env('SESSION_DRIVER', 'database'),

    /*
    |--------------------------------------------------------------------------
    | Session Lifetime
    |--------------------------------------------------------------------------
    |
    | Here you may specify the number of minutes that you wish the session
    | to be allowed to remain idle before it expires. If you want them
    | to expire immediately when the browser is closed then you may
    | indicate that via the expire_on_close configuration option.
    |
    */

    'lifetime' => (int) env('SESSION_LIFETIME', 120),

    'expire_on_close' => env('SESSION_EXPIRE_ON_CLOSE', false),

    /*
    |--------------------------------------------------------------------------
    | Session Encryption
    |--------------------------------------------------------------------------
    |
    | This option allows you to easily specify that all of your session data
    | should be encrypted before it's stored. All encryption is performed
    | automatically by Laravel and you may use the session like normal.
    |
    */

    'encrypt' => env('SESSION_ENCRYPT', false),

    /*
    |--------------------------------------------------------------------------
    | Session File Location
    |--------------------------------------------------------------------------
    |
    | When utilizing the "file" session driver, the session files are placed
    | on disk. The default storage location is defined here; however, you
    | are free to provide another location where they should be stored.
    |
    */

    'files' => storage_path('framework/sessions'),

    /*
    |--------------------------------------------------------------------------
    | Session Database Connection
    |--------------------------------------------------------------------------
    |
    | When using the "database" or "redis" session drivers, you may specify a
    | connection that should be used to manage these sessions. This should
    | correspond to a connection in your database configuration options.
    |
    */

    'connection' => env('SESSION_CONNECTION'),

    /*
    |--------------------------------------------------------------------------
    | Session Database Table
    |--------------------------------------------------------------------------
    |
    | When using the "database" session driver, you may specify the table to
    | be used to store sessions. Of course, a sensible default is defined
    | for you; however, you're welcome to change this to another table.
    |
    */

    'table' => env('SESSION_TABLE', 'sessions'),

    /*
    |--------------------------------------------------------------------------
    | Session Cache Store
    |--------------------------------------------------------------------------
    |
    | When using one of the framework's cache driven session backends, you may
    | define the cache store which should be used to store the session data
    | between requests. This must match one of your defined cache stores.
    |
    | Affects: "dynamodb", "memcached", "redis"
    |
    */

    'store' => env('SESSION_STORE'),

    /*
    |--------------------------------------------------------------------------
    | Session Sweeping Lottery
    |--------------------------------------------------------------------------
    |
    | Some session drivers must manually sweep their storage location to get
    | rid of old sessions from storage. Here are the chances that it will
    | happen on a given request. By default, the odds are 2 out of 100.
    |
    */

    'lottery' => [2, 100],

    /*
    |--------------------------------------------------------------------------
    | Session Cookie Name
    |--------------------------------------------------------------------------
    |
    | Here you may change the name of the session cookie that is created by
    | the framework. Typically, you should not need to change this value
    | since doing so does not grant a meaningful security improvement.
    |
    */

    'cookie' => env(
        'SESSION_COOKIE',
        Str::slug((string) env('APP_NAME', 'laravel')).'-session'
    ),

    /*
    |--------------------------------------------------------------------------
    | Session Cookie Path
    |--------------------------------------------------------------------------
    |
    | The session cookie path determines the path for which the cookie will
    | be regarded as available. Typically, this will be the root path of
    | your application, but you're free to change this when necessary.
    |
    */

    'path' => env('SESSION_PATH', '/'),

    /*
    |--------------------------------------------------------------------------
    | Session Cookie Domain
    |--------------------------------------------------------------------------
    |
    | This value determines the domain and subdomains the session cookie is
    | available to. By default, the cookie will be available to the root
    | domain and all subdomains. Typically, this shouldn't be changed.
    |
    */

    'domain' => env('SESSION_DOMAIN'),

    /*
    |--------------------------------------------------------------------------
    | HTTPS Only Cookies
    |--------------------------------------------------------------------------
    |
    | By setting this option to true, session cookies will only be sent back
    | to the server if the browser has a HTTPS connection. This will keep
    | the cookie from being sent to you when it can't be done securely.
    |
    */

    'secure' => env('SESSION_SECURE_COOKIE'),

    /*
    |--------------------------------------------------------------------------
    | HTTP Access Only
    |--------------------------------------------------------------------------
    |
    | Setting this value to true will prevent JavaScript from accessing the
    | value of the cookie and the cookie will only be accessible through
    | the HTTP protocol. It's unlikely you should disable this option.
    |
    */

    'http_only' => env('SESSION_HTTP_ONLY', true),

    /*
    |--------------------------------------------------------------------------
    | Same-Site Cookies
    |--------------------------------------------------------------------------
    |
    | This option determines how your cookies behave when cross-site requests
    | take place, and can be used to mitigate CSRF attacks. By default, we
    | will set this value to "lax" to permit secure cross-site requests.
    |
    | See: https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Set-Cookie#samesitesamesite-value
    |
    | Supported: "lax", "strict", "none", null
    |
    */

    'same_site' => env('SESSION_SAME_SITE', 'lax'),

    /*
    |--------------------------------------------------------------------------
    | Partitioned Cookies
    |--------------------------------------------------------------------------
    |
    | Setting this value to true will tie the cookie to the top-level site for
    | a cross-site context. Partitioned cookies are accepted by the browser
    | when flagged "secure" and the Same-Site attribute is set to "none".
    |
    */

    'partitioned' => env('SESSION_PARTITIONED_COOKIE', false),

];
```

<a id="source-file-060"></a>
### 060 Dockerfile

```dockerfile
FROM node:22-alpine AS frontend
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM php:8.3-apache

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        libicu-dev \
        libcurl4-openssl-dev \
        libonig-dev \
        libpq-dev \
        libxml2-dev \
        libzip-dev \
        unzip \
    && CFLAGS="-I/usr/src/php" docker-php-ext-install -j"$(nproc)" bcmath curl dom intl mbstring pdo_pgsql simplexml xml xmlreader xmlwriter zip opcache \
    && a2enmod rewrite headers \
    && printf 'upload_max_filesize=12M\npost_max_size=14M\n' > /usr/local/etc/php/conf.d/uploads.ini \
    && rm -rf /var/lib/apt/lists/*

ENV APACHE_DOCUMENT_ROOT=/var/www/html/public
RUN sed -ri "s!/var/www/html!${APACHE_DOCUMENT_ROOT}!g" \
        /etc/apache2/sites-available/*.conf \
        /etc/apache2/apache2.conf \
    && printf 'ServerName localhost\n' >> /etc/apache2/apache2.conf \
    && printf '<IfModule mpm_prefork_module>\nStartServers 2\nMinSpareServers 2\nMaxSpareServers 4\nMaxRequestWorkers 10\nMaxConnectionsPerChild 500\n</IfModule>\n' \
        > /etc/apache2/conf-available/drivora-prefork.conf \
    && a2enconf drivora-prefork

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
WORKDIR /var/www/html
COPY . .
COPY --from=frontend /app/public/build ./public/build

RUN composer install --no-dev --no-interaction --prefer-dist --optimize-autoloader \
    && mkdir -p storage/framework/cache/data storage/framework/sessions storage/framework/views storage/logs bootstrap/cache public/uploads/vehicles \
    && chown -R www-data:www-data storage bootstrap/cache public/uploads

COPY docker/entrypoint.sh /usr/local/bin/drivora-entrypoint
RUN chmod +x /usr/local/bin/drivora-entrypoint

EXPOSE 80
ENTRYPOINT ["/usr/local/bin/drivora-entrypoint"]
CMD ["apache2-foreground"]
```

<a id="source-file-061"></a>
### 061 package.json

```json
{
    "$schema": "https://www.schemastore.org/package.json",
    "private": true,
    "type": "module",
    "scripts": {
        "build": "vite build",
        "dev": "vite",
        "build:android-user": "vite build --config vite.user.config.js --mode mobile",
        "build:android-user:usb": "vite build --config vite.user.config.js --mode usb"
    },
    "devDependencies": {
        "@capacitor/android": "^8.5.3",
        "@capacitor/cli": "^8.5.3",
        "@capacitor/core": "^8.5.3",
        "@tailwindcss/vite": "^4.0.0",
        "@vitejs/plugin-vue": "^6.0.5",
        "axios": "^1.13.6",
        "concurrently": "^9.0.1",
        "laravel-vite-plugin": "^2.0.0",
        "tailwindcss": "^4.0.0",
        "vite": "^7.0.7"
    },
    "dependencies": {
        "@inertiajs/vue3": "^2.3.18",
        "chart.js": "^4.5.1",
        "chartjs-plugin-datalabels": "^2.2.0",
        "html5-qrcode": "^2.3.8",
        "qrcode": "^1.5.4",
        "vue": "^3.5.30",
        "vue-router": "^4.6.4"
    }
}
```

<a id="source-file-062"></a>
### 062 phpunit.xml

```xml
<?xml version="1.0" encoding="UTF-8"?>
<phpunit xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:noNamespaceSchemaLocation="vendor/phpunit/phpunit/phpunit.xsd"
         bootstrap="vendor/autoload.php"
         colors="true"
>
    <testsuites>
        <testsuite name="Unit">
            <directory>tests/Unit</directory>
        </testsuite>
        <testsuite name="Feature">
            <directory>tests/Feature</directory>
        </testsuite>
    </testsuites>
    <source>
        <include>
            <directory>app</directory>
        </include>
    </source>
    <php>
        <env name="APP_ENV" value="testing"/>
        <env name="APP_MAINTENANCE_DRIVER" value="file"/>
        <env name="BCRYPT_ROUNDS" value="4"/>
        <env name="BROADCAST_CONNECTION" value="null"/>
        <env name="CACHE_STORE" value="array"/>
        <env name="DB_CONNECTION" value="sqlite"/>
        <env name="DB_DATABASE" value=":memory:"/>
        <env name="MAIL_MAILER" value="array"/>
        <env name="QUEUE_CONNECTION" value="sync"/>
        <env name="SESSION_DRIVER" value="array"/>
        <env name="PULSE_ENABLED" value="false"/>
        <env name="TELESCOPE_ENABLED" value="false"/>
        <env name="NIGHTWATCH_ENABLED" value="false"/>
    </php>
</phpunit>
```

<a id="source-file-063"></a>
### 063 render.yaml

```yaml
services:
  - type: web
    name: drivora-web
    runtime: docker
    plan: free
    region: singapore
    dockerfilePath: ./Dockerfile
    dockerContext: .
    autoDeploy: false
    healthCheckPath: /up
    envVars:
      - key: APP_ENV
        value: production
      - key: APP_DEBUG
        value: "false"
      - key: LOG_CHANNEL
        value: stderr
      - key: APP_KEY
        sync: false
      - key: DB_CONNECTION
        value: pgsql
      - key: DB_SSLMODE
        value: require
      - key: DB_URL
        sync: false
      - key: SESSION_DRIVER
        value: database
      - key: SESSION_SECURE_COOKIE
        value: "true"
      - key: CACHE_STORE
        value: file
      - key: QUEUE_CONNECTION
        value: sync
      - key: MAIL_MAILER
        value: log
      - key: SUPABASE_URL
        sync: false
      - key: SUPABASE_SERVICE_ROLE_KEY
        sync: false
```

<a id="source-file-064"></a>
### 064 routes/api.php

```php
<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\SignupController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\UserVehicleController;
use App\Http\Controllers\AdminAuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\VehicleController;
use App\Http\Controllers\RentalController;
use App\Http\Controllers\OwnerController;
use App\Http\Controllers\SuperAdminAuthController;
use App\Http\Controllers\SuperAdminDashboardController;
use App\Http\Controllers\ClientDirectoryController;
use App\Http\Controllers\SuperAdminClientController;
use App\Http\Controllers\AdminStaffController;
use App\Http\Controllers\BusinessProfileController;
use App\Http\Controllers\NotificationController;

/*
|--------------------------------------------------------------------------
| PUBLIC ROUTES
|--------------------------------------------------------------------------
*/

Route::post('/signup', [SignupController::class, 'store'])->middleware('throttle:5,1');
Route::post('/login', [UserController::class, 'login'])->middleware('throttle:5,1');
Route::post('/admin/login', [AdminAuthController::class, 'login'])->middleware('throttle:5,1');
Route::post('/super-admin/login', [SuperAdminAuthController::class, 'login'])->middleware('throttle:5,1');
Route::get('/clients', [ClientDirectoryController::class, 'index']);

/*
|--------------------------------------------------------------------------
| USER ROUTES (EXPO)
|--------------------------------------------------------------------------
*/

Route::middleware(['auth:sanctum', 'user', 'tenant.subscription'])->group(function () {

    Route::get('/user/profile', [UserController::class, 'profile']);
    Route::get('/user/notifications', [NotificationController::class, 'index']);
    Route::post('/user/notifications/{notification}/read', [NotificationController::class, 'markRead']);
    Route::post('/user/notifications/read-all', [NotificationController::class, 'markAllRead']);

    Route::get('/user/vehicles', [UserVehicleController::class, 'index']);
    Route::get('/user/vehicles/{id}/availability', [UserVehicleController::class, 'availability']);
 Route::get('/user/rentals', [RentalController::class, 'userRentals']);
    Route::post('/user/rentals', [RentalController::class, 'store']);
});

/*
|--------------------------------------------------------------------------
| ADMIN ROUTES (VUE ADMIN)
|--------------------------------------------------------------------------
*/

Route::prefix('admin')->middleware(['auth:sanctum', 'admin', 'tenant.subscription'])->group(function () {
    Route::post('/logout', [AdminAuthController::class, 'logout']);
    Route::get('/notifications', [NotificationController::class, 'index']);
    Route::post('/notifications/{notification}/read', [NotificationController::class, 'markRead']);
    Route::post('/notifications/read-all', [NotificationController::class, 'markAllRead']);
    Route::get('/dashboard', [DashboardController::class, 'index']);

    Route::get('/rentals', [RentalController::class, 'adminRentals']);
    Route::post('/rentals/{id}/resolve-maintenance', [RentalController::class, 'resolveMaintenance']);
    Route::post('/rentals/verify-qr', [RentalController::class, 'verifyQr']);
    Route::put('/rentals/{id}/discount', [RentalController::class, 'verifyDiscount']);
    Route::put('/rentals/{id}/approve', [RentalController::class, 'approve']);
    Route::put('/rentals/{id}/deny', [RentalController::class, 'deny']);

    Route::middleware('client.admin')->group(function () {
        Route::get('/vehicles', [VehicleController::class, 'index']);
        Route::get('/vehicles/{id}/availability', [VehicleController::class, 'availability']);
        Route::post('/vehicles/{id}/maintenance', [VehicleController::class, 'saveMaintenance']);
        Route::delete('/vehicles/{id}/maintenance', [VehicleController::class, 'deleteMaintenance']);
        Route::get('/available-vehicles', [VehicleController::class, 'availableForDate']);
        Route::post('/vehicles', [VehicleController::class, 'store']);
        Route::put('/vehicles/{id}', [VehicleController::class, 'update']);
        Route::delete('/vehicles/{id}', [VehicleController::class, 'destroy']);
        Route::get('/owners', [OwnerController::class, 'index']);
        Route::delete('/owners/{id}', [OwnerController::class, 'destroy']);
        Route::get('/business', [BusinessProfileController::class, 'show']);
        Route::put('/business', [BusinessProfileController::class, 'update']);
        Route::get('/staff', [AdminStaffController::class, 'index']);
        Route::post('/staff', [AdminStaffController::class, 'store']);
        Route::put('/staff/{id}', [AdminStaffController::class, 'update']);
    });
});

/*
|--------------------------------------------------------------------------
| PLATFORM SUPER ADMIN ROUTES
|--------------------------------------------------------------------------
*/
Route::prefix('super-admin')->middleware(['auth:sanctum', 'super.admin'])->group(function () {
    Route::post('/logout', [SuperAdminAuthController::class, 'logout']);
    Route::get('/dashboard', [SuperAdminDashboardController::class, 'index']);
    Route::get('/clients', [SuperAdminClientController::class, 'index']);
    Route::get('/clients/{client}/report', [SuperAdminClientController::class, 'report']);
    Route::post('/clients', [SuperAdminClientController::class, 'store']);
    Route::put('/clients/{client}', [SuperAdminClientController::class, 'update']);
    Route::put('/clients/{client}/subscription', [SuperAdminClientController::class, 'updateSubscription']);
});
```

<a id="source-file-065"></a>
### 065 routes/console.php

```php
<?php

use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;
use App\Models\Admin;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schedule;
use App\Support\SupabaseStorage;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

Artisan::command('super-admin:create', function () {
    $name = trim((string) $this->ask('Super admin name'));
    if ($name === '') {
        $this->error('A name is required.');
        return 1;
    }

    $email = strtolower(trim((string) $this->ask('Super admin email')));
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $this->error('Enter a valid email address.');
        return 1;
    }

    if (Admin::where('email', $email)->exists()) {
        $this->error('That email is already used by an admin account. Choose another email.');
        return 1;
    }

    $password = (string) $this->secret('Password (at least 12 characters)');
    $confirmation = (string) $this->secret('Confirm password');
    if (strlen($password) < 12 || !hash_equals($password, $confirmation)) {
        $this->error('The password must be at least 12 characters and both entries must match.');
        return 1;
    }

    Admin::create([
        'name' => $name,
        'email' => $email,
        'password' => Hash::make($password),
        'role' => 'super_admin',
    ]);

    $this->info('Super admin created. Sign in at /super-admin/login.');
    return 0;
})->purpose('Create a private platform super admin account');

Artisan::command('supabase:sync-legacy-uploads {--dry-run}', function () {
    $storage = app(SupabaseStorage::class);
    if (!$storage->configured()) {
        $this->error('Set SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY before syncing files.');
        return 1;
    }

    $sources = [
        [public_path('uploads/vehicles'), config('services.supabase.vehicle_bucket'), 'vehicles'],
        [public_path('uploads/proofs'), config('services.supabase.proof_bucket'), 'uploads/proofs'],
        [storage_path('app/public/rental_receipts'), config('services.supabase.proof_bucket'), 'rental_receipts'],
    ];
    $synced = 0;

    foreach ($sources as [$directory, $bucket, $prefix]) {
        if (!File::isDirectory($directory)) {
            continue;
        }

        foreach (File::allFiles($directory) as $file) {
            $relativePath = Str::replace('\\', '/', Str::after($file->getPathname(), $directory.DIRECTORY_SEPARATOR));
            $remotePath = $prefix.'/'.$relativePath;
            if ($this->option('dry-run')) {
                $this->line("Would copy {$file->getFilename()} to {$bucket}/{$remotePath}");
                $synced++;
                continue;
            }

            $mimeType = mime_content_type($file->getPathname()) ?: 'application/octet-stream';
            $upload = new UploadedFile($file->getPathname(), $file->getFilename(), $mimeType, null, true);
            $storage->upload($upload, $bucket, $remotePath);
            $this->line("Copied {$file->getFilename()} to {$bucket}/{$remotePath}");
            $synced++;
        }
    }

    $this->info($this->option('dry-run')
        ? "Dry run complete: {$synced} file(s) found."
        : "Upload complete: {$synced} file(s) copied. Local files were left in place.");
    return 0;
})->purpose('Copy legacy vehicle photos and rental proofs into Supabase Storage without deleting local files');

Schedule::command('subscriptions:send-reminders')
    ->dailyAt('09:00')
    ->timezone(config('rental.timezone', 'Asia/Manila'))
    ->withoutOverlapping();
```

<a id="source-file-066"></a>
### 066 routes/web.php

```php
<?php

use Illuminate\Support\Facades\Route;

Route::view('/{any?}', 'app')->where('any', '.*');
```

<a id="source-file-067"></a>
### 067 vite.config.js

```javascript
import { defineConfig } from 'vite'
import laravel from 'laravel-vite-plugin'
import vue from '@vitejs/plugin-vue'

export default defineConfig({
  plugins: [
    laravel(['resources/js/app.js']),
    vue(),
  ],
})
```

<a id="source-file-068"></a>
### 068 vite.user.config.js

```javascript
import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import { fileURLToPath, URL } from 'node:url'

export default defineConfig({
  root: fileURLToPath(new URL('./android-user', import.meta.url)),
  envDir: fileURLToPath(new URL('.', import.meta.url)),
  base: './',
  publicDir: false,
  plugins: [vue()],
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./resources/js', import.meta.url)),
    },
  },
  build: {
    outDir: 'www',
    emptyOutDir: true,
    rollupOptions: {
      input: fileURLToPath(new URL('./android-user/index.html', import.meta.url)),
    },
  },
})
```

## Database schema

<a id="source-file-069"></a>
### 069 database/factories/UserFactory.php

```php
<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\User>
 */
class UserFactory extends Factory
{
    /**
     * The current password being used by the factory.
     */
    protected static ?string $password;

    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'name' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'email_verified_at' => now(),
            'password' => static::$password ??= Hash::make('password'),
            'remember_token' => Str::random(10),
        ];
    }

    /**
     * Indicate that the model's email address should be unverified.
     */
    public function unverified(): static
    {
        return $this->state(fn (array $attributes) => [
            'email_verified_at' => null,
        ]);
    }
}
```

<a id="source-file-070"></a>
### 070 database/migrations/2025_12_08_072419_create_vehicles_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
      Schema::create('vehicles', function (Blueprint $table) {
    $table->id();
    $table->string('reg_no')->unique();
    $table->string('brand');
    $table->string('color');
    $table->string('model');
    $table->decimal('rate', 10, 2);
    $table->string('status');
    $table->string('image'); // <-- ADD THIS
    $table->timestamps();
});


    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('vehicles');
    }
};
```

<a id="source-file-071"></a>
### 071 database/migrations/2025_12_08_095752_create_billings_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('billings', function (Blueprint $table) {
        $table->id();
        $table->string('customer');
        $table->string('vehicle');
        $table->decimal('total_amount', 10, 2);
        $table->date('bill_date');
        $table->timestamps();
    });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('billing');
    }
};
```

<a id="source-file-072"></a>
### 072 database/migrations/2025_12_10_121501_create_rentals_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('rentals', function (Blueprint $table) {
    $table->id();
    $table->unsignedBigInteger('user_id');
    $table->unsignedBigInteger('vehicle_id');
    $table->dateTime('rental_start');
    $table->string('proof_file')->nullable();
    $table->string('status')->default('pending');
    $table->timestamps();
});
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('rentals');
    }
};
```

<a id="source-file-073"></a>
### 073 database/migrations/2025_12_10_133713_create_ownerslist_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
     Schema::create('owners', function (Blueprint $table) {
    $table->id();
    $table->string('full_name');
    $table->date('birthdate');
    $table->string('contact_no');
    $table->string('address');
    $table->string('status')->default('Active');
    $table->timestamps();
});
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('ownerslist');
    }
};
```

<a id="source-file-074"></a>
### 074 database/migrations/2025_12_11_061816_create_users_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('email')->unique();
            $table->string('contact', 20);
            $table->string('license', 50)->unique();
            $table->string('address');
            $table->string('password');
            $table->rememberToken();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('users');
    }
};

//use App\Models\Admin;
//Admin::create([
 //'name' => 'Admin',
   //  'email' => 'admin@gmail.com',
     //'password' => Hash::make('admin123')
 //]);
```

<a id="source-file-075"></a>
### 075 database/migrations/2025_12_14_100823_create_sessions_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('sessions', function (Blueprint $table) {
            $table->string('id')->primary();
            $table->foreignId('user_id')->nullable()->index();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->longText('payload');
            $table->integer('last_activity')->index();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('sessions');
    }
};
```

<a id="source-file-076"></a>
### 076 database/migrations/2026_03_17_074740_update_rentals_table_for_booking_flow.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('rentals', function (Blueprint $table) {
            if (Schema::hasColumn('rentals', 'rental_type')) {
                $table->dropColumn('rental_type');
            }

            if (Schema::hasColumn('rentals', 'rental_end')) {
                $table->dropColumn('rental_end');
            }

            if (Schema::hasColumn('rentals', 'duration')) {
                $table->dropColumn('duration');
            }

            if (!Schema::hasColumn('rentals', 'proof_file')) {
                $table->string('proof_file')->nullable()->after('rental_start');
            }
        });
    }

    public function down(): void
    {
        Schema::table('rentals', function (Blueprint $table) {
            if (!Schema::hasColumn('rentals', 'rental_type')) {
                $table->string('rental_type')->nullable();
            }

            if (!Schema::hasColumn('rentals', 'rental_end')) {
                $table->dateTime('rental_end')->nullable();
            }

            if (!Schema::hasColumn('rentals', 'duration')) {
                $table->string('duration')->nullable();
            }

            if (Schema::hasColumn('rentals', 'proof_file')) {
                $table->dropColumn('proof_file');
            }
        });
    }
};
```

<a id="source-file-077"></a>
### 077 database/migrations/2026_03_29_121056_create_admins_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('admins', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('email')->unique();
            $table->string('password');
            $table->string('role')->default('admin');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('admins');
    }
};
```

<a id="source-file-078"></a>
### 078 database/migrations/2026_05_13_033227_create_personal_access_tokens_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('personal_access_tokens', function (Blueprint $table) {
            $table->id();
            $table->morphs('tokenable');
            $table->text('name');
            $table->string('token', 64)->unique();
            $table->text('abilities')->nullable();
            $table->timestamp('last_used_at')->nullable();
            $table->timestamp('expires_at')->nullable()->index();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('personal_access_tokens');
    }
};
```

<a id="source-file-079"></a>
### 079 database/migrations/2026_10_05_000001_add_discount_and_qr_verification_to_rentals_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('rentals', function (Blueprint $table) {
            $table->string('discount_type')->nullable();
            $table->string('discount_status')->default('none');
            $table->decimal('discount_percent', 5, 2)->default(0);
            $table->decimal('discount_amount', 10, 2)->default(0);
            $table->timestamp('qr_verified_at')->nullable();
            $table->timestamp('returned_at')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('rentals', function (Blueprint $table) {
            $table->dropColumn([
                'discount_type',
                'discount_status',
                'discount_percent',
                'discount_amount',
                'qr_verified_at',
                'returned_at',
            ]);
        });
    }
};
```

<a id="source-file-080"></a>
### 080 database/migrations/2026_10_20_000001_add_terms_accepted_at_to_users_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->timestamp('terms_accepted_at')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('terms_accepted_at');
        });
    }
};
```

<a id="source-file-081"></a>
### 081 database/migrations/2026_10_20_000002_create_vehicle_maintenance_dates_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('vehicle_maintenance_dates', function (Blueprint $table) {
            $table->id();
            $table->foreignId('vehicle_id')->constrained()->cascadeOnDelete();
            $table->date('maintenance_date');
            $table->string('note', 255)->nullable();
            $table->timestamps();
            $table->unique(['vehicle_id', 'maintenance_date']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('vehicle_maintenance_dates');
    }
};
```

<a id="source-file-082"></a>
### 082 database/migrations/2026_10_27_000001_create_clients_and_assign_existing_data.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('clients', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('slug')->unique();
            $table->string('contact_email')->nullable();
            $table->string('status')->default('active');
            $table->string('plan')->default('Monthly');
            $table->decimal('monthly_fee', 10, 2)->default(0);
            $table->string('subscription_status')->default('active');
            $table->timestamp('subscription_started_at')->nullable();
            $table->timestamp('subscription_due_at')->nullable();
            $table->timestamp('grace_ends_at')->nullable();
            $table->timestamp('last_paid_at')->nullable();
            $table->timestamps();
        });

        $clientId = DB::table('clients')->insertGetId([
            'name' => 'Rafakijay Car Rental',
            'slug' => 'rafakijay',
            'status' => 'active',
            'plan' => 'Monthly',
            'monthly_fee' => 0,
            'subscription_status' => 'active',
            'subscription_started_at' => now(),
            'subscription_due_at' => now()->addMonthNoOverflow(),
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        foreach (['admins', 'users', 'vehicles', 'rentals', 'owners'] as $tableName) {
            Schema::table($tableName, function (Blueprint $table) {
                $table->foreignId('client_id')->nullable()->constrained('clients')->restrictOnDelete();
            });

            $query = DB::table($tableName)->whereNull('client_id');
            if ($tableName === 'admins') {
                $query->where('role', 'admin');
            }
            $query->update(['client_id' => $clientId]);
        }

        // User identity and vehicle registration numbers are unique per rental business.
        Schema::table('users', function (Blueprint $table) {
            $table->dropUnique('users_email_unique');
            $table->dropUnique('users_license_unique');
            $table->unique(['client_id', 'email']);
            $table->unique(['client_id', 'license']);
        });

        Schema::table('vehicles', function (Blueprint $table) {
            $table->dropUnique('vehicles_reg_no_unique');
            $table->unique(['client_id', 'reg_no']);
        });

        Schema::create('subscription_payments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('client_id')->constrained('clients')->restrictOnDelete();
            $table->foreignId('recorded_by_admin_id')->constrained('admins')->restrictOnDelete();
            $table->decimal('amount', 10, 2);
            $table->timestamp('period_start');
            $table->timestamp('period_end');
            $table->string('payment_method')->default('manual');
            $table->string('reference')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('subscription_payments');

        Schema::table('vehicles', function (Blueprint $table) {
            $table->dropUnique(['client_id', 'reg_no']);
            $table->unique('reg_no');
        });

        Schema::table('users', function (Blueprint $table) {
            $table->dropUnique(['client_id', 'email']);
            $table->dropUnique(['client_id', 'license']);
            $table->unique('email');
            $table->unique('license');
        });

        foreach (['owners', 'rentals', 'vehicles', 'users', 'admins'] as $tableName) {
            Schema::table($tableName, function (Blueprint $table) {
                $table->dropConstrainedForeignId('client_id');
            });
        }

        Schema::dropIfExists('clients');
    }
};
```

<a id="source-file-083"></a>
### 083 database/migrations/2026_11_03_000001_add_client_pickup_staff_rental_dates_and_subscription_reminders.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Carbon;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('clients', function (Blueprint $table) {
            $table->string('pickup_address')->nullable();
            $table->string('pickup_phone', 50)->nullable();
            $table->text('pickup_instructions')->nullable();
        });

        Schema::table('admins', function (Blueprint $table) {
            $table->boolean('is_active')->default(true);
        });

        Schema::table('rentals', function (Blueprint $table) {
            $table->dateTime('rental_end')->nullable();
            $table->decimal('daily_rate', 10, 2)->nullable();
            $table->decimal('total_amount', 10, 2)->nullable();
            $table->string('pickup_address')->nullable();
            $table->string('pickup_phone', 50)->nullable();
            $table->text('pickup_instructions')->nullable();
        });

        DB::table('rentals')
            ->leftJoin('vehicles', 'rentals.vehicle_id', '=', 'vehicles.id')
            ->select('rentals.id', 'rentals.rental_start', 'vehicles.rate')
            ->orderBy('rentals.id')
            ->chunk(200, function ($rentals): void {
                foreach ($rentals as $rental) {
                    $dailyRate = (float) ($rental->rate ?? 0);
                    DB::table('rentals')->where('id', $rental->id)->update([
                        'rental_end' => Carbon::parse($rental->rental_start)->addDay(),
                        'daily_rate' => $dailyRate,
                        'total_amount' => $dailyRate,
                    ]);
                }
            });

        Schema::create('subscription_reminders', function (Blueprint $table) {
            $table->id();
            $table->foreignId('client_id')->constrained('clients')->cascadeOnDelete();
            $table->timestamp('subscription_due_at');
            $table->string('reminder_type', 40);
            $table->timestamp('sent_at')->nullable();
            $table->text('last_error')->nullable();
            $table->timestamps();
            $table->unique(['client_id', 'subscription_due_at', 'reminder_type'], 'subscription_reminders_once');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('subscription_reminders');

        Schema::table('rentals', function (Blueprint $table) {
            $table->dropColumn([
                'rental_end',
                'daily_rate',
                'total_amount',
                'pickup_address',
                'pickup_phone',
                'pickup_instructions',
            ]);
        });

        Schema::table('admins', function (Blueprint $table) {
            $table->dropColumn('is_active');
        });

        Schema::table('clients', function (Blueprint $table) {
            $table->dropColumn(['pickup_address', 'pickup_phone', 'pickup_instructions']);
        });
    }
};
```

<a id="source-file-084"></a>
### 084 database/migrations/2026_11_10_000001_create_notifications_table.php

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('notifications', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->string('type');
            $table->morphs('notifiable');
            $table->json('data');
            $table->timestamp('read_at')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('notifications');
    }
};
```

<a id="source-file-085"></a>
### 085 database/seeders/DatabaseSeeder.php

```php
<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        User::factory()->create([
            'name' => 'Test User',
            'email' => 'test@example.com',
        ]);
    }
}
```

## Frontend application

<a id="source-file-086"></a>
### 086 resources/css/app.css

```css
@import 'tailwindcss';

@source '../../vendor/laravel/framework/src/Illuminate/Pagination/resources/views/*.blade.php';
@source '../../storage/framework/views/*.php';
@source '../**/*.blade.php';
@source '../**/*.js';

@theme {
    --font-sans: 'Instrument Sans', ui-sans-serif, system-ui, sans-serif, 'Apple Color Emoji', 'Segoe UI Emoji',
        'Segoe UI Symbol', 'Noto Color Emoji';
}
```

<a id="source-file-087"></a>
### 087 resources/css/system-theme.css

```css
:root {
  color-scheme: light;
  --app-header-height: 76px;
  --surface-page: #f3f7fd;
  --surface-card: #ffffff;
  --surface-muted: #edf3fb;
  --surface-raised: #f8fbff;
  --line-subtle: #dce6f2;
  --text-primary: #152b45;
  --text-secondary: #52677f;
  --text-muted: #7d90a7;
  --blue: #2563eb;
  --blue-hover: #1d4ed8;
  --blue-pressed: #1e40af;
  --blue-soft: #eaf2ff;
  --blue-border: #c7daf8;
  --blue-ink: #174ea6;
  --danger: #b4233c;
  --danger-soft: #fff0f2;
  --success: #14775b;
  --success-soft: #eaf7f1;
  --warning: #94640d;
  --warning-soft: #fff7e7;
  --overlay: rgba(18, 38, 64, 0.48);
  --shadow-card: 0 12px 32px rgba(25, 55, 94, 0.075);
  --shadow-popover: 0 22px 60px rgba(18, 38, 64, 0.2);
  --focus-ring: 0 0 0 3px rgba(37, 99, 235, 0.17);
}

:root[data-theme="dark"] {
  color-scheme: dark;
  --surface-page: #0c1625;
  --surface-card: #142238;
  --surface-muted: #1a2b43;
  --surface-raised: #182a42;
  --line-subtle: #2b405d;
  --text-primary: #e8f0fb;
  --text-secondary: #b0c1d6;
  --text-muted: #8da2bc;
  --blue: #5b98ff;
  --blue-hover: #79adff;
  --blue-pressed: #a3c7ff;
  --blue-soft: #1c3558;
  --blue-border: #395a83;
  --blue-ink: #c7ddff;
  --danger: #ff9aaa;
  --danger-soft: #40232f;
  --success: #78d6b0;
  --success-soft: #19382f;
  --warning: #f2cc79;
  --warning-soft: #3d3423;
  --overlay: rgba(2, 8, 17, 0.72);
  --shadow-card: 0 14px 38px rgba(0, 0, 0, 0.22);
  --shadow-popover: 0 24px 64px rgba(0, 0, 0, 0.42);
  --focus-ring: 0 0 0 3px rgba(91, 152, 255, 0.24);
}

* {
  box-sizing: border-box;
}

html,
body,
#app {
  min-height: 100%;
  margin: 0;
}

html {
  scroll-behavior: smooth;
  scroll-padding-top: calc(var(--app-header-height) + 18px);
}

body {
  color: var(--text-primary);
  background: var(--surface-page);
  font-family: Inter, ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  -webkit-font-smoothing: antialiased;
  transition: color 180ms ease, background-color 180ms ease;
}

button,
input,
select,
textarea {
  font: inherit;
}

button {
  -webkit-tap-highlight-color: transparent;
}

a {
  color: var(--blue);
}

:focus-visible {
  outline: none;
  box-shadow: var(--focus-ring);
}

::selection {
  color: #fff;
  background: var(--blue);
}

@media (max-width: 680px) {
  :root {
    --app-header-height: 112px;
  }
}

/* Shared page canvas beneath the fixed navigation. */
.dashboard-page,
.owners-page,
.rent-page,
.receipts-page,
.vehicles-page {
  position: fixed !important;
  top: var(--app-header-height) !important;
  left: 0 !important;
  width: 100vw !important;
  height: calc(100vh - var(--app-header-height)) !important;
  padding: clamp(18px, 3vw, 40px) !important;
  overflow: auto !important;
  color: var(--text-primary) !important;
  background: var(--surface-page) !important;
  background-image: none !important;
}

.dashboard-layout,
.owners-page .main-content,
.rent-page .main-content,
.vehicles-page .main-content,
.receipts-page .main-content {
  width: min(100%, 1440px);
  margin: 0 auto;
}

.dashboard-layout {
  padding: 6px 0 24px;
}

.vehicles-page .background,
.login-page .overlay,
.signup-page .overlay {
  display: none !important;
}

.receipts-page .main-content,
.vehicles-page .main-content {
  min-height: auto !important;
  padding: 0 !important;
  overflow: visible !important;
}

#receiptModal {
  background: var(--overlay) !important;
}

.receipts-page .receipts-container {
  gap: 20px !important;
}

.content-section,
.stat-box,
.booking-box,
.vehicle-card,
.receipt-card {
  border: 1px solid var(--line-subtle) !important;
  border-radius: 18px !important;
  color: var(--text-primary) !important;
  background: var(--surface-card) !important;
  box-shadow: var(--shadow-card) !important;
  backdrop-filter: none !important;
}

.content-section {
  padding: clamp(18px, 3vw, 32px) !important;
}

.stat-box,
.booking-box {
  text-align: left !important;
  padding: 25px !important;
}

.stat-box h3,
.booking-box h3,
.rent-toolbar h2,
.vehicle-card h2,
.receipt-card h3,
.car-details-container h2,
.booking-modal-content h4,
.processing-content h3,
.modal-content h2,
.modal-content h3,
.receipt-placeholder h3,
.qr-modal-content h3,
.scanner-modal h2 {
  color: var(--text-primary) !important;
}

.stat-box p,
.booking-box p,
.rent-toolbar p,
.discount-detail,
.muted,
.empty-state,
.no-receipts,
.profile-info p,
.scanner-intro,
.qr-modal-content p,
.modal-content p,
.receipt-details,
.receipt-details p,
.booking-modal-content label,
.car-info-box {
  color: var(--text-secondary) !important;
}

.booking-box.approved {
  border-left: 4px solid var(--success) !important;
}

.booking-box.pending {
  border-left: 4px solid var(--warning) !important;
}

.booking-box.denied {
  border-left: 4px solid var(--danger) !important;
}

.rent-toolbar {
  color: var(--text-primary) !important;
}

.vehicles-page .vehicles-grid {
  margin-top: 12px !important;
  gap: 22px !important;
}

.vehicle-card {
  width: min(100%, 330px) !important;
  padding: 18px !important;
  transition: transform 180ms ease, box-shadow 180ms ease !important;
}

.vehicle-card:hover,
.receipt-card:hover {
  transform: translateY(-3px) !important;
  box-shadow: var(--shadow-popover) !important;
}

.vehicle-card img {
  border-radius: 13px !important;
}

.car-details-container .price,
.vehicle-card .price {
  color: var(--blue) !important;
}

.vehicle-card .price span {
  color: var(--text-muted) !important;
}

.receipt-card {
  padding: clamp(20px, 3vw, 28px) !important;
  transition: transform 180ms ease, box-shadow 180ms ease !important;
}

.receipt-card h3 {
  margin-top: 0;
}

.receipt-details hr {
  border-color: var(--line-subtle) !important;
}

.car-details-popup,
.booking-modal,
.processing-modal,
.image-modal,
.modal,
.qr-modal,
.scanner-overlay {
  background: var(--overlay) !important;
  backdrop-filter: blur(5px);
}

.car-details-container,
.booking-modal-content,
.processing-content,
.modal-content,
.receipt-placeholder,
.qr-modal-content,
.scanner-modal {
  border: 1px solid var(--line-subtle) !important;
  border-radius: 18px !important;
  color: var(--text-primary) !important;
  background: var(--surface-card) !important;
  box-shadow: var(--shadow-popover) !important;
}

.car-details-container .close-btn,
.booking-modal-content .close-btn,
.qr-modal-content .close-btn,
.image-modal-content .close-btn,
.scanner-close,
.closeReceipt {
  color: var(--text-secondary) !important;
}

.search-bar input,
.booking-modal-content input,
.booking-modal-content select,
.modal-content input,
.modal-content select,
.login-box input,
.signup-box input {
  border: 1px solid var(--line-subtle) !important;
  border-radius: 10px !important;
  outline: none !important;
  color: var(--text-primary) !important;
  background: var(--surface-raised) !important;
}

.booking-modal-content input[type="file"] {
  color: var(--text-secondary) !important;
}

.booking-modal-content select option {
  color: var(--text-primary);
  background: var(--surface-card);
}

.search-bar input::placeholder,
.login-box input::placeholder,
.signup-box input::placeholder {
  color: var(--text-muted) !important;
}

.search-bar input:focus,
.booking-modal-content input:focus,
.booking-modal-content select:focus,
.modal-content input:focus,
.modal-content select:focus,
.login-box input:focus,
.signup-box input:focus {
  border-color: var(--blue) !important;
  box-shadow: var(--focus-ring) !important;
}

.owners-page table,
.vehicles-page table,
.rent-page table {
  width: 100%;
  border: 1px solid var(--line-subtle) !important;
  border-radius: 14px !important;
  background: var(--surface-card) !important;
  overflow: hidden;
}

.owners-page thead,
.vehicles-page thead,
.rent-page thead {
  background: var(--surface-muted) !important;
}

.owners-page th,
.owners-page td,
.vehicles-page th,
.vehicles-page td,
.rent-page th,
.rent-page td {
  border-color: var(--line-subtle) !important;
  color: var(--text-secondary) !important;
}

.owners-page th,
.vehicles-page th,
.rent-page th {
  color: var(--text-primary) !important;
  font-size: 0.76rem !important;
  text-transform: uppercase;
  letter-spacing: 0.06em !important;
}

.owners-page tbody tr,
.vehicles-page tbody tr,
.rent-page tbody tr {
  border-color: var(--line-subtle) !important;
}

.owners-page tbody tr:hover,
.vehicles-page tbody tr:hover,
.rent-page tbody tr:hover {
  background: var(--surface-raised) !important;
}

html[data-theme] .owners-page tbody tr.selected-row,
html[data-theme] .vehicles-page tbody tr.selected {
  background: var(--blue-soft) !important;
  outline: 1px solid var(--blue-border) !important;
}

button {
  border-radius: 10px;
  font-weight: 650;
  cursor: pointer;
  transition: color 160ms ease, background-color 160ms ease, border-color 160ms ease, transform 160ms ease, box-shadow 160ms ease;
}

button:disabled {
  opacity: 0.56;
  cursor: not-allowed;
  transform: none !important;
}

.btn-link,
.button-primary,
.signup-box button,
#bookNowBtn,
.confirm-btn,
.ok-btn,
.qr-button,
.scan-button,
.view-btn,
.approveBtn,
.verify-discount-btn,
.action-buttons button:not(.button-secondary):not(.button-danger),
.modal-buttons button:not(.button-secondary):not(.button-danger):not(.closeBtn),
.modal-content button:not(.button-secondary):not(.button-danger):not(.closeBtn) {
  border: 1px solid var(--blue) !important;
  border-radius: 10px !important;
  color: #fff !important;
  background: var(--blue) !important;
  box-shadow: none !important;
}

.btn-link:hover,
.button-primary:hover,
.signup-box button:hover,
#bookNowBtn:hover,
.confirm-btn:hover,
.ok-btn:hover,
.qr-button:hover,
.scan-button:hover,
.view-btn:hover,
.approveBtn:hover,
.verify-discount-btn:hover,
.action-buttons button:not(.button-secondary):not(.button-danger):hover,
.modal-buttons button:not(.button-secondary):not(.button-danger):not(.closeBtn):hover,
.modal-content button:not(.button-secondary):not(.button-danger):not(.closeBtn):hover {
  color: #fff !important;
  background: var(--blue-hover) !important;
  border-color: var(--blue-hover) !important;
  transform: translateY(-1px);
}

.button-secondary,
.denyBtn,
.reject-discount-btn,
.closeBtn,
.scanner-secondary {
  border: 1px solid var(--blue-border) !important;
  color: var(--blue-ink) !important;
  background: var(--blue-soft) !important;
}

.button-secondary:hover,
.denyBtn:hover,
.reject-discount-btn:hover,
.closeBtn:hover,
.scanner-secondary:hover {
  border-color: var(--blue) !important;
  color: var(--blue-ink) !important;
  background: var(--surface-muted) !important;
}

.button-danger,
.danger-btn,
.action-buttons button.button-danger,
.modal-buttons button.button-danger,
.modal-content button.button-danger {
  border: 1px solid var(--danger) !important;
  color: var(--danger) !important;
  background: var(--danger-soft) !important;
}

.button-danger:hover,
.danger-btn:hover,
.action-buttons button.button-danger:hover,
.modal-buttons button.button-danger:hover,
.modal-content button.button-danger:hover {
  color: #fff !important;
  background: var(--danger) !important;
}

.processed-text,
.pickup-verified,
.discount-amount,
.qr-verified,
.scan-success,
.scan-stage-note {
  color: var(--success) !important;
}

.status-badge,
.discount-pending,
.discount-verified,
.discount-rejected {
  border-radius: 999px !important;
}

.status-approved,
.discount-verified {
  color: var(--success) !important;
  background: var(--success-soft) !important;
}

.status-pending,
.discount-pending {
  color: var(--warning) !important;
  background: var(--warning-soft) !important;
}

.status-denied,
.discount-rejected {
  color: var(--danger) !important;
  background: var(--danger-soft) !important;
}

.danger-btn,
.denyBtn,
.reject-discount-btn {
  box-shadow: none !important;
}

.unavailable-btn {
  border: 1px solid var(--line-subtle) !important;
  color: var(--text-muted) !important;
  background: var(--surface-muted) !important;
}

.unavailable-btn:hover {
  transform: none !important;
}

.discount-note,
.discount-state,
.id-reminder {
  color: var(--text-secondary) !important;
}

.receipt-link,
.receipt-link:hover,
.receipt-placeholder a,
.receipt-details a {
  color: var(--blue) !important;
}

.profile-dropdown {
  color: var(--text-primary) !important;
  background: var(--surface-card) !important;
  border-color: var(--line-subtle) !important;
  box-shadow: var(--shadow-popover) !important;
}

.dashboard-page .status-message {
  color: var(--text-secondary) !important;
}

.dashboard-page .error-message,
.scanner-error,
.error-message,
.error {
  color: var(--danger) !important;
}

.login-page,
.signup-page,
.admin-login-page {
  color: var(--text-primary) !important;
  background: var(--surface-page) !important;
}

.login-box,
.admin-login-page .login-box,
.signup-box {
  border: 1px solid var(--line-subtle) !important;
  border-radius: 20px !important;
  color: var(--text-primary) !important;
  background: var(--surface-card) !important;
  box-shadow: var(--shadow-card) !important;
  backdrop-filter: none !important;
}

.login-box h3,
.signup-box h3,
.login-page .logo-login,
.admin-login-page .logo,
.signup-page .logo-signup,
.login-page .tagline,
.signup-page .tagline-signup {
  color: var(--text-primary) !important;
  text-shadow: none !important;
}

.signup-page nav ul li a,
.signup-page nav ul li a:hover,
.signup-page nav ul li a.active,
.signup-text a {
  color: var(--blue) !important;
}

.error-message,
.error {
  color: var(--danger) !important;
}

.theme-toggle {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  min-height: 40px;
  padding: 8px 12px;
  border: 1px solid var(--line-subtle);
  border-radius: 999px;
  color: var(--text-primary);
  background: var(--surface-card);
  white-space: nowrap;
}

.theme-toggle:hover {
  color: var(--blue-ink);
  border-color: var(--blue-border);
  background: var(--blue-soft);
}

.theme-toggle-icon {
  color: var(--blue);
  font-size: 1rem;
  line-height: 1;
}

.theme-toggle-label {
  font-size: 0.78rem;
  font-weight: 700;
}

@media (max-width: 680px) {
  .dashboard-page,
  .owners-page,
  .rent-page,
  .receipts-page,
  .vehicles-page {
    padding: 16px !important;
  }

  .receipts-page .main-content,
  .vehicles-page .main-content {
    min-height: auto !important;
    padding: 0 !important;
    overflow: visible !important;
  }

  .vehicles-page .vehicles-grid {
    margin-top: 0 !important;
    gap: 16px !important;
  }

  .theme-toggle {
    min-height: 38px;
    padding: 7px 9px;
  }

  .theme-toggle-label {
    display: none;
  }
}

@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    scroll-behavior: auto !important;
    transition-duration: 0.01ms !important;
  }
}
```

<a id="source-file-088"></a>
### 088 resources/css/user-mobile.css

```css
:root.drivora-mobile-app {
  --drivora-safe-top: max(env(safe-area-inset-top, 0px), 28px);
  --drivora-safe-bottom: max(env(safe-area-inset-bottom, 0px), 12px);
}

html.drivora-mobile-app,
html.drivora-mobile-app body {
  min-height: 100%;
  overflow-x: hidden;
}

html.drivora-mobile-app body {
  min-height: 100dvh;
  padding-top: var(--drivora-safe-top);
  padding-bottom: var(--drivora-safe-bottom);
}

html.drivora-mobile-app #app {
  min-height: calc(100dvh - var(--drivora-safe-top) - var(--drivora-safe-bottom));
}

html.drivora-mobile-app .login-page {
  min-height: calc(100dvh - var(--drivora-safe-top) - var(--drivora-safe-bottom));
}

/* Keep the phone app focused on booking; the marketing page remains on the website. */
html.drivora-mobile-app .landing-header,
html.drivora-mobile-app .login-page .hero-copy,
html.drivora-mobile-app .landing-section,
html.drivora-mobile-app .landing-footer {
  display: none !important;
}

html.drivora-mobile-app .mobile-app-header {
  position: static;
  z-index: 21;
  display: flex;
  align-items: center;
  gap: 12px;
  width: min(100%, 560px);
  min-height: 64px;
  margin: 0 auto;
  padding: 8px 20px;
  background: var(--surface-page);
}

html.drivora-mobile-app .mobile-app-mark {
  display: grid;
  flex: 0 0 42px;
  width: 42px;
  height: 42px;
  place-items: center;
  border-radius: 14px;
  color: #fff;
  background: linear-gradient(145deg, var(--blue), #78aaff);
  font-size: 1.15rem;
  font-weight: 800;
}

html.drivora-mobile-app .mobile-app-copy {
  display: grid;
  flex: 1;
  gap: 2px;
  color: var(--text-primary);
}

html.drivora-mobile-app .mobile-app-copy strong {
  font-size: 1rem;
}

html.drivora-mobile-app .mobile-app-copy small {
  color: var(--text-muted);
  font-size: 0.72rem;
}

html.drivora-mobile-app .landing-main {
  width: 100%;
  max-width: 560px;
  margin: 0 auto;
  padding: 0 16px;
}

html.drivora-mobile-app .login-hero {
  display: block;
  min-height: 0;
  padding: 12px 0 24px;
}

html.drivora-mobile-app .login-box {
  width: 100%;
  max-width: none;
  margin: 0 auto;
  padding: clamp(22px, 6vw, 30px);
  border: 1px solid var(--line-subtle);
  border-radius: 22px;
  background: var(--surface-card);
  box-shadow: var(--shadow-card);
}

html.drivora-mobile-app .login-box h2 {
  font-size: clamp(1.5rem, 6vw, 1.9rem);
  line-height: 1.15;
}

html.drivora-mobile-app .login-box input,
html.drivora-mobile-app .login-box select,
html.drivora-mobile-app .login-box .btn-link {
  min-height: 52px;
}

html.drivora-mobile-app .retry-businesses {
  min-height: 44px;
  margin-top: 12px;
  padding: 0 16px;
  border: 1px solid var(--blue-border);
  border-radius: 11px;
  color: var(--blue-ink);
  background: var(--blue-soft);
  font-weight: 700;
}

html.drivora-mobile-app .signup-page {
  min-height: calc(100dvh - var(--drivora-safe-top) - var(--drivora-safe-bottom));
}

html.drivora-mobile-app .signup-page > header {
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 12px;
  padding: 16px;
}

html.drivora-mobile-app .signup-page main {
  min-height: 0;
  padding: 12px 16px 28px;
}

html.drivora-mobile-app .signup-page .left-section {
  width: 100%;
  max-width: 560px;
}

html.drivora-mobile-app .user-topbar {
  top: var(--drivora-safe-top);
}

@media (max-width: 680px) {
  html.drivora-mobile-app .dashboard-page,
  html.drivora-mobile-app .owners-page,
  html.drivora-mobile-app .rent-page,
  html.drivora-mobile-app .receipts-page,
  html.drivora-mobile-app .vehicles-page {
    top: calc(var(--app-header-height) + var(--drivora-safe-top)) !important;
    height: calc(100dvh - var(--app-header-height) - var(--drivora-safe-top)) !important;
  }
}
```

<a id="source-file-089"></a>
### 089 resources/js/Admin/business.vue

```vue
<template>
  <section class="business-page">
    <header class="page-heading">
      <div>
        <p class="eyebrow">BUSINESS SETTINGS</p>
        <h1>Pickup & contact details</h1>
        <p>These details appear to your renters during booking and on their receipts. The contact email receives subscription reminders.</p>
      </div>
    </header>

    <form class="settings-card" @submit.prevent="saveBusiness">
      <div class="business-name"><span class="business-mark">⌖</span><div><strong>{{ form.name || 'Rental business' }}</strong><small>One main pickup location</small></div></div>

      <label for="businessEmail">Subscription contact email</label>
      <input id="businessEmail" v-model.trim="form.contact_email" type="email" maxlength="255" required autocomplete="email" />
      <small class="field-help">Automated subscription due reminders will be sent here.</small>

      <label for="pickupAddress">Pickup address</label>
      <textarea id="pickupAddress" v-model.trim="form.pickup_address" maxlength="255" rows="3" required placeholder="Street, barangay, city, province" />

      <label for="pickupPhone">Pickup contact number</label>
      <input id="pickupPhone" v-model.trim="form.pickup_phone" type="tel" maxlength="50" required placeholder="+63..." />

      <label for="pickupInstructions">Pickup instructions <span>(optional)</span></label>
      <textarea id="pickupInstructions" v-model.trim="form.pickup_instructions" maxlength="2000" rows="4" placeholder="Landmarks, opening hours, or what renters should bring" />

      <p v-if="notice" class="notice success" role="status">{{ notice }}</p>
      <p v-if="error" class="notice error" role="alert">{{ error }}</p>
      <button class="save-button" type="submit" :disabled="saving">{{ saving ? 'Saving…' : 'Save business details' }}</button>
    </form>
  </section>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import api from '@/api'

const form = reactive({ name: '', contact_email: '', pickup_address: '', pickup_phone: '', pickup_instructions: '' })
const saving = ref(false)
const notice = ref('')
const error = ref('')

const loadBusiness = async () => {
  try {
    const { data } = await api.get('/admin/business')
    Object.assign(form, data.business || {})
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not load business details.'
  }
}

const saveBusiness = async () => {
  saving.value = true
  notice.value = ''
  error.value = ''
  try {
    const { data } = await api.put('/admin/business', form)
    Object.assign(form, data.business || {})
    notice.value = data.message || 'Business details saved.'
  } catch (err) {
    error.value = Object.values(err.response?.data?.errors || {})[0]?.[0] || err.response?.data?.message || 'Could not save business details.'
  } finally {
    saving.value = false
  }
}

onMounted(loadBusiness)
</script>

<style scoped>
.business-page { width:min(100%,1000px); margin:0 auto; padding:10px 0 36px; color:var(--text-primary); }
.page-heading { margin-bottom:24px; }
.eyebrow { margin:0 0 7px; color:var(--blue); font-size:.7rem; font-weight:800; letter-spacing:.13em; }
h1 { margin:0; font-size:clamp(1.7rem,3vw,2.3rem); letter-spacing:-.05em; }
.page-heading p:last-child { max-width:720px; margin:10px 0 0; color:var(--text-secondary); line-height:1.6; }
.settings-card { display:grid; gap:10px; padding:clamp(20px,4vw,34px); border:1px solid var(--line-subtle); border-radius:18px; background:var(--surface-card); box-shadow:var(--shadow-card); }
.business-name { display:flex; align-items:center; gap:12px; margin-bottom:16px; padding-bottom:18px; border-bottom:1px solid var(--line-subtle); }
.business-name div { display:grid; gap:4px; }
.business-name strong { font-size:1.05rem; }
.business-name small,.field-help,label span { color:var(--text-muted); font-size:.79rem; }
.business-mark { display:grid; width:44px; height:44px; place-items:center; border-radius:14px; color:#fff; background:var(--blue); font-size:1.3rem; }
label { margin-top:8px; color:var(--text-primary); font-size:.83rem; font-weight:750; }
input,textarea { width:100%; min-height:44px; padding:11px 13px; border:1px solid var(--line-subtle); border-radius:10px; color:var(--text-primary); background:var(--surface-raised); resize:vertical; }
.field-help { margin-top:-7px; }
.notice { margin:6px 0 0; font-size:.85rem; }
.success { color:var(--success); }
.error { color:var(--danger); }
.save-button { justify-self:start; min-height:44px; margin-top:8px; padding:0 18px; border:1px solid var(--blue); border-radius:10px; color:#fff; background:var(--blue); font-weight:750; }
.save-button:disabled { opacity:.6; cursor:wait; }
</style>
```

<a id="source-file-090"></a>
### 090 resources/js/Admin/dashboard.vue

```vue
<template>
  <div class="dashboard-page">
    <main class="dashboard-layout">
      <header class="dashboard-heading">
        <div>
          <p class="eyebrow">CARRENT ADMIN</p>
          <h1>Your fleet at a glance</h1>
          <p>See vehicle availability and booking activity in one place.</p>
        </div>
        <span class="overview-chip"><i></i> Overview</span>
      </header>

      <div v-if="dashboard.client?.subscription_status === 'past_due'" class="subscription-banner past-due-banner" role="status">
        Subscription payment is overdue. Grace access ends {{ formatDate(dashboard.client.grace_ends_at) }}; the workspace will then become read-only.
      </div>
      <div v-else-if="dashboard.client?.subscription_status === 'suspended'" class="subscription-banner suspended-banner" role="status">
        This workspace is read-only while the subscription is suspended. Contact the platform administrator to renew access.
      </div>

      <div v-if="loading" class="status-message">Loading dashboard...</div>
      <div v-else-if="error" class="status-message error-message">{{ error }}</div>

      <section v-else class="dashboard-content">
        <div class="stat-grid" aria-label="Summary figures">
          <article v-for="stat in statCards" :key="stat.title" class="stat-card" :class="`tone-${stat.tone}`">
            <div class="stat-card-top">
              <span class="stat-orb" aria-hidden="true">{{ stat.mark }}</span>
              <span class="stat-caption">{{ stat.title }}</span>
            </div>
            <strong class="stat-value">{{ stat.value }}</strong>
            <span class="stat-footnote">{{ stat.note }}</span>
          </article>
        </div>

        <div class="visual-grid">
          <article class="visual-card">
            <div class="card-heading">
              <div><p class="eyebrow">FLEET STATUS</p><h2>Vehicle availability</h2></div>
              <span class="count-chip">{{ totalCars }} total cars</span>
            </div>
            <div class="chart-area">
              <div class="availability-ring" :style="{ '--progress': `${availablePercent}%` }" role="img" :aria-label="`${availablePercent}% of cars are available`">
                <div class="ring-center"><strong>{{ availablePercent }}<small>%</small></strong><span>available</span></div>
              </div>
              <div class="chart-legend">
                <div class="legend-item"><i class="available-dot"></i><span>Available</span><strong>{{ availableCars }}</strong><small>{{ availablePercent }}%</small></div>
                <div class="legend-item"><i class="rented-dot"></i><span>Rented</span><strong>{{ rentedCars }}</strong><small>{{ rentedPercent }}%</small></div>
              </div>
            </div>
            <p class="chart-note">Vehicles ready to book compared with cars currently in use.</p>
          </article>

          <article class="visual-card">
            <div class="card-heading">
              <div><p class="eyebrow">BOOKING ACTIVITY</p><h2>Request breakdown</h2></div>
              <span class="count-chip">{{ totalBookings }} requests</span>
            </div>
            <div class="chart-area">
              <div class="booking-ring" :style="{ background: bookingDonutBackground }" role="img" :aria-label="bookingChartLabel">
                <div class="ring-center booking-center"><strong>{{ totalBookings }}</strong><span>bookings</span></div>
              </div>
              <div class="chart-legend booking-legend">
                <div v-for="item in bookingItems" :key="item.key" class="legend-item">
                  <i :class="`${item.key}-dot`"></i><span>{{ item.label }}</span><strong>{{ item.value }}</strong><small>{{ item.percent }}%</small>
                </div>
              </div>
            </div>
            <p class="chart-note">A quick view of approved, pending, and denied customer requests.</p>
          </article>
        </div>
      </section>
    </main>
  </div>
</template>

<script setup>
import { computed, ref, onMounted } from 'vue'
import api from '@/api'

const dashboard = ref({ stats: [], client: null, bookings: { approved: 0, pending: 0, denied: 0 } })
const loading = ref(true)
const error = ref('')

const readStat = (title) => Number(dashboard.value.stats.find((item) => item.title?.toLowerCase() === title.toLowerCase())?.value || 0)
const statCards = computed(() => [
  { title: 'Total cars', source: 'Total Cars', mark: 'F', tone: 'blue', note: 'Vehicles in your fleet' },
  { title: 'Available cars', source: 'Available Cars', mark: 'A', tone: 'green', note: 'Ready for a new booking' },
  { title: 'Rented cars', source: 'Rented Cars', mark: 'R', tone: 'violet', note: 'Currently in use' },
  { title: 'Customers', source: 'Total Customers', mark: 'C', tone: 'amber', note: 'Registered accounts' },
].map((stat) => ({ ...stat, value: readStat(stat.source) })))

const totalCars = computed(() => readStat('Total Cars'))
const availableCars = computed(() => readStat('Available Cars'))
const rentedCars = computed(() => readStat('Rented Cars'))
const availablePercent = computed(() => totalCars.value ? Math.round(availableCars.value / totalCars.value * 100) : 0)
const rentedPercent = computed(() => totalCars.value ? Math.round(rentedCars.value / totalCars.value * 100) : 0)
const totalBookings = computed(() => Object.values(dashboard.value.bookings).reduce((sum, value) => sum + Number(value || 0), 0))
const bookingItems = computed(() => [
  { key: 'approved', label: 'Approved', value: Number(dashboard.value.bookings.approved || 0) },
  { key: 'pending', label: 'Pending', value: Number(dashboard.value.bookings.pending || 0) },
  { key: 'denied', label: 'Denied', value: Number(dashboard.value.bookings.denied || 0) },
].map((item) => ({ ...item, percent: totalBookings.value ? Math.round(item.value / totalBookings.value * 100) : 0 })))
const bookingDonutBackground = computed(() => {
  if (!totalBookings.value) return 'conic-gradient(var(--surface-muted) 0deg 360deg)'
  const approvedStop = dashboard.value.bookings.approved / totalBookings.value * 360
  const pendingStop = approvedStop + dashboard.value.bookings.pending / totalBookings.value * 360
  return `conic-gradient(var(--success) 0deg ${approvedStop}deg, var(--warning) ${approvedStop}deg ${pendingStop}deg, var(--danger) ${pendingStop}deg 360deg)`
})
const bookingChartLabel = computed(() => bookingItems.value.map((item) => `${item.label}: ${item.value}`).join(', '))
const formatDate = (value) => value ? new Intl.DateTimeFormat(undefined, { dateStyle: 'medium' }).format(new Date(value)) : 'the end of the grace period'

const fetchDashboard = async () => {
  try {
    const response = await api.get('/admin/dashboard')
    if (response.data?.success) {
      const data = response.data.data
      dashboard.value.client = data.client || null
      dashboard.value.stats = data.stats || []
      dashboard.value.bookings = {
        approved: data.bookings?.approved ?? 0,
        pending: data.bookings?.pending ?? 0,
        denied: data.bookings?.denied ?? 0,
      }
    } else {
      error.value = 'Failed to load dashboard data.'
    }
  } catch (err) {
    error.value = err.response?.data?.message || 'Unauthorized or failed request.'
  } finally {
    loading.value = false
  }
}

onMounted(fetchDashboard)
</script>

<style scoped>
.dashboard-layout { padding: 8px 0 30px; }
.subscription-banner { margin: 0 0 18px; padding: 13px 16px; border: 1px solid var(--line-subtle); border-radius: 13px; font-size: .84rem; line-height: 1.5; }
.past-due-banner { border-color: var(--warning); color: var(--warning); background: var(--warning-soft); }
.suspended-banner { border-color: var(--danger); color: var(--danger); background: var(--danger-soft); }
.dashboard-heading, .card-heading { display: flex; align-items: center; justify-content: space-between; gap: 18px; }
.dashboard-heading { margin-bottom: 25px; }
.eyebrow { margin: 0 0 7px; color: var(--blue); font-size: .69rem; font-weight: 800; letter-spacing: .14em; }
.dashboard-heading h1 { margin: 0; color: var(--text-primary); font-size: clamp(1.7rem, 3vw, 2.25rem); letter-spacing: -.05em; }
.dashboard-heading p:not(.eyebrow) { margin: 8px 0 0; color: var(--text-secondary); }
.overview-chip, .count-chip { display: inline-flex; align-items: center; gap: 8px; padding: 8px 12px; border: 1px solid var(--line-subtle); border-radius: 999px; color: var(--text-secondary); background: var(--surface-card); font-size: .77rem; font-weight: 700; white-space: nowrap; }
.overview-chip i { width: 8px; height: 8px; border-radius: 50%; background: var(--blue); box-shadow: 0 0 0 4px var(--blue-soft); }
.status-message { padding: 44px 20px; color: var(--text-secondary); text-align: center; }
.error-message { color: var(--danger); }
.stat-grid { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 15px; }
.stat-card, .visual-card { border: 1px solid var(--line-subtle); border-radius: 18px; background: var(--surface-card); box-shadow: var(--shadow-card); }
.stat-card { position: relative; min-width: 0; overflow: hidden; padding: 18px 20px; }
.stat-card::after { position: absolute; right: -27px; bottom: -42px; width: 110px; height: 110px; border: 1px solid var(--orb-border); border-radius: 50%; content: ''; }
.tone-blue { --orb: var(--blue-soft); --orb-ink: var(--blue); --orb-border: var(--blue-border); }
.tone-green { --orb: var(--success-soft); --orb-ink: var(--success); --orb-border: var(--success); }
.tone-violet { --orb: #f0edfc; --orb-ink: #7659c7; --orb-border: #d9d0f6; }
.tone-amber { --orb: var(--warning-soft); --orb-ink: var(--warning); --orb-border: var(--warning); }
:global(html[data-theme="dark"]) .tone-violet { --orb: #30294d; --orb-ink: #b4a2ff; --orb-border: #695d91; }
.stat-card-top { display: flex; align-items: center; gap: 10px; }
.stat-orb { display: grid; width: 36px; height: 36px; flex: 0 0 36px; place-items: center; border: 1px solid var(--orb-border); border-radius: 50%; color: var(--orb-ink); background: var(--orb); font-size: .78rem; font-weight: 850; }
.stat-caption { overflow: hidden; color: var(--text-secondary); font-size: .82rem; font-weight: 700; text-overflow: ellipsis; white-space: nowrap; }
.stat-value { display: block; margin-top: 17px; color: var(--text-primary); font-size: 2rem; letter-spacing: -.06em; line-height: 1; }
.stat-footnote { display: block; margin-top: 7px; color: var(--text-muted); font-size: .75rem; }
.visual-grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 16px; margin-top: 16px; }
.visual-card { min-width: 0; padding: 22px; }
.card-heading { align-items: flex-start; margin-bottom: 18px; }
.card-heading .eyebrow { margin-bottom: 5px; }
.card-heading h2 { margin: 0; color: var(--text-primary); font-size: 1.08rem; letter-spacing: -.025em; }
.count-chip { padding: 7px 10px; background: var(--surface-raised); font-size: .72rem; }
.chart-area { display: flex; min-height: 190px; align-items: center; justify-content: center; gap: clamp(24px, 5vw, 52px); }
.availability-ring, .booking-ring { position: relative; width: 164px; height: 164px; flex: 0 0 164px; border-radius: 50%; }
.availability-ring { padding: 12px; background: conic-gradient(var(--blue) 0 var(--progress), var(--surface-muted) var(--progress) 100%); }
.availability-ring::before, .booking-ring::before { position: absolute; inset: 12px; border: 1px solid var(--line-subtle); border-radius: 50%; content: ''; }
.ring-center { position: absolute; inset: 22px; display: flex; flex-direction: column; align-items: center; justify-content: center; border: 1px solid var(--line-subtle); border-radius: 50%; background: var(--surface-card); }
.ring-center strong { color: var(--text-primary); font-size: 2rem; letter-spacing: -.06em; line-height: 1; }
.ring-center strong small { margin-left: 2px; color: var(--blue); font-size: .95rem; }
.ring-center span { margin-top: 5px; color: var(--text-muted); font-size: .72rem; }
.booking-center strong { font-size: 1.8rem; }
.chart-legend { display: grid; width: min(100%, 205px); gap: 15px; }
.legend-item { display: grid; grid-template-columns: 9px minmax(0, 1fr) auto auto; align-items: center; gap: 9px; }
.legend-item i { width: 9px; height: 9px; border-radius: 50%; }
.legend-item span { color: var(--text-secondary); font-size: .77rem; }
.legend-item strong { color: var(--text-primary); font-size: .84rem; text-align: right; }
.legend-item small { min-width: 34px; color: var(--text-muted); font-size: .71rem; text-align: right; }
.available-dot { background: var(--blue); }
.rented-dot { background: #9bbdf5; }
.approved-dot { background: var(--success); }
.pending-dot { background: var(--warning); }
.denied-dot { background: var(--danger); }
.chart-note { margin: 14px 0 0; padding-top: 12px; border-top: 1px solid var(--line-subtle); color: var(--text-muted); font-size: .75rem; line-height: 1.45; }
@media (max-width: 980px) { .stat-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); } .visual-grid { grid-template-columns: 1fr; } }
@media (max-width: 600px) { .dashboard-heading { align-items: flex-start; flex-direction: column; } .chart-area { flex-wrap: wrap; gap: 18px; } .availability-ring, .booking-ring { width: 148px; height: 148px; flex-basis: 148px; } .visual-card { padding: 17px; } .stat-card { padding: 15px; } }
</style>
```

<a id="source-file-091"></a>
### 091 resources/js/Admin/login.vue

```vue
<template>
  <div class="admin-login-page">
    <header class="admin-login-header">
      <router-link to="/admin/login" class="admin-login-brand">
        <span class="admin-brand-mark" aria-hidden="true">R</span>
        <span><strong>4K's Car Rental</strong><small>Admin portal</small></span>
      </router-link>
      <ThemeToggle />
    </header>

    <main class="admin-login-main">
      <section class="admin-login-intro">
        <p class="eyebrow">Operations workspace</p>
        <h1>Keep every rental moving smoothly.</h1>
        <p>Review requests, manage the fleet, and verify pickup and return from one clear workspace.</p>
        <router-link to="/user">Visit the customer portal <span aria-hidden="true">→</span></router-link>
      </section>

      <section class="login-box admin-login-box" aria-labelledby="adminLoginTitle">
        <p class="login-kicker">Team access</p>
        <h2 id="adminLoginTitle">Team sign in</h2>
        <p class="admin-login-helper">Use your rental admin or staff account to continue.</p>

        <form @submit.prevent="handleLogin">
          <label for="adminEmail">Email address</label>
          <input id="adminEmail" v-model="form.email" type="email" autocomplete="username" placeholder="admin@example.com" required />

          <label for="adminPassword">Password</label>
          <input id="adminPassword" v-model="form.password" type="password" autocomplete="current-password" placeholder="Enter your password" required />

          <button type="submit" class="btn-link" :disabled="loading">
            {{ loading ? 'Logging in...' : 'Log in to admin' }}
          </button>
        </form>

        <router-link class="super-admin-entry" to="/super-admin/login">Platform super admin access</router-link>

        <div v-if="error" class="error" role="alert">{{ error }}</div>
      </section>
    </main>
  </div>
</template>

<script setup>
import { reactive, ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'

const router = useRouter()

const form = reactive({
  email: '',
  password: '',
})

const loading = ref(false)
const error = ref('')

// ✅ OPTIONAL:
// Remove old admin session every time login page opens
onMounted(() => {
  sessionStorage.removeItem('admin_token')
  sessionStorage.removeItem('admin')
})

const handleLogin = async () => {
  loading.value = true
  error.value = ''

  try {
    // ✅ USE API INSTANCE
    const response = await api.post('/admin/login', form)

    const token = response.data.token
    const admin = response.data.admin

    // ✅ STORE SESSION ONLY
    sessionStorage.setItem('admin_token', token)
    sessionStorage.setItem('admin', JSON.stringify(admin))

    // ✅ REDIRECT
    router.push('/admin/dashboard')

  } catch (err) {
    error.value =
      err.response?.data?.message || 'Invalid email or password.'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

.admin-login-page {
  min-height: 100vh;
  width: 100%;
  position: relative;
  background-repeat: no-repeat;
  background-position: center;
  background-size: cover;
}

header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 30px 80px;
}

.logo {
  font-size: 28px;
  font-weight: 800;
  line-height: 1.2;
  text-align: center;
  color: #fff;
}

main {
  position: relative;
  z-index: 2;
  min-height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.left-section {
  max-width: 400px;
  width: 100%;
  text-align: center;
}

.tagline {
  font-weight: 300;
  margin-bottom: 20px;
  font-size: 16px;
  color: #fff;
}

.login-box {
  background: rgba(255, 255, 255, 0.1);
  padding: 30px;
  border-radius: 10px;
  backdrop-filter: blur(5px);
}

.login-box h3 {
  margin-bottom: 15px;
  font-weight: 600;
  color: #fff;
}

.login-box input {
  width: 100%;
  padding: 10px;
  margin: 8px 0;
  border: none;
  border-radius: 6px;
  outline: none;
  background-color: rgba(255, 255, 255, 0.3);
  color: #fff;
}

.login-box input::placeholder {
  color: #ddd;
}

.login-box button {
  width: 100%;
  padding: 10px;
  font-weight: 600;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}

.btn-link {
  display: inline-block;
  padding: 10px 20px;
  background: #ffd700;
  color: black;
  text-decoration: none;
  border-radius: 5px;
}

.btn-link:hover {
  background: white;
}

.btn-link:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.error {
  margin-top: 12px;
  color: #ffb3b3;
  font-size: 14px;
}
</style>

<style scoped>
.admin-login-page {
  min-height: 100vh;
  color: var(--text-primary);
  background: var(--surface-page);
}

.admin-login-page .admin-login-header {
  width: 100%;
  min-height: 76px;
  justify-content: space-between;
  padding: 12px clamp(20px, 5vw, 72px);
  border-bottom: 1px solid var(--line-subtle);
  background: var(--surface-card);
}

.admin-login-brand {
  display: inline-flex;
  align-items: center;
  gap: 11px;
  color: var(--text-primary);
  text-decoration: none;
  text-align: left;
}

.admin-login-brand > span:last-child {
  display: grid;
  gap: 2px;
}

.admin-login-brand strong {
  font-size: 1rem;
}

.admin-login-brand small {
  color: var(--text-muted);
  font-size: 0.7rem;
}

.admin-brand-mark {
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 14px;
  color: #fff;
  background: linear-gradient(145deg, var(--blue), #78aaff);
  font-weight: 800;
}

.admin-login-page .admin-login-main {
  width: min(100% - 40px, 1120px);
  min-height: calc(100vh - 76px);
  margin: 0 auto;
  display: grid;
  grid-template-columns: minmax(0, 1fr) minmax(320px, 430px);
  align-items: center;
  justify-content: space-between;
  gap: clamp(36px, 8vw, 100px);
  padding: 56px 0;
  text-align: left;
}

.admin-login-intro {
  max-width: 620px;
}

.admin-login-intro .eyebrow,
.login-kicker {
  margin: 0 0 12px;
  color: var(--blue);
  font-size: 0.74rem;
  font-weight: 800;
  letter-spacing: 0.12em;
  text-transform: uppercase;
}

.admin-login-intro h1 {
  margin: 0;
  color: var(--text-primary);
  font-size: clamp(2.5rem, 5vw, 4.5rem);
  font-weight: 800;
  letter-spacing: -0.065em;
  line-height: 1.02;
}

.admin-login-intro > p:not(.eyebrow) {
  max-width: 540px;
  margin: 22px 0;
  color: var(--text-secondary);
  font-size: 1.03rem;
  line-height: 1.75;
}

.admin-login-intro > a {
  color: var(--blue);
  font-weight: 750;
  text-decoration: none;
}

.admin-login-intro > a:hover {
  text-decoration: underline;
}

.admin-login-page .admin-login-box {
  padding: clamp(24px, 3vw, 34px);
  text-align: left;
}

.admin-login-box h2 {
  margin: 0;
  color: var(--text-primary);
  font-size: 1.55rem;
  letter-spacing: -0.04em;
}

.admin-login-helper {
  margin: 9px 0 24px;
  color: var(--text-secondary);
  font-size: 0.88rem;
  line-height: 1.6;
}

.admin-login-box form {
  display: grid;
  gap: 9px;
}

.admin-login-box label {
  margin-top: 5px;
  color: var(--text-primary);
  font-size: 0.82rem;
  font-weight: 700;
}

.admin-login-box input {
  width: 100%;
  min-height: 46px;
  margin: 0 0 6px;
  padding: 0 13px;
}

.admin-login-box .btn-link {
  width: 100%;
  min-height: 46px;
  margin-top: 8px;
}

.admin-login-box .error {
  margin-top: 14px;
}

.super-admin-entry {
  display: inline-block;
  margin-top: 18px;
  color: var(--text-muted);
  font-size: .78rem;
  text-decoration: none;
}

.super-admin-entry:hover {
  color: var(--blue);
  text-decoration: underline;
}

@media (max-width: 760px) {
  .admin-login-page .admin-login-main {
    grid-template-columns: 1fr;
    gap: 34px;
    width: min(100% - 32px, 560px);
    padding: 46px 0;
  }

  .admin-login-intro h1 {
    font-size: clamp(2.5rem, 12vw, 3.8rem);
  }
}
</style>
```

<a id="source-file-092"></a>
### 092 resources/js/Admin/ownerslist.vue

```vue
<template>
  <div class="owners-page">
    <main class="main-content">
      <section class="content-section">
        <!-- Search Bar -->
        <div class="search-bar">
          <input
            v-model="search"
            @input="fetchUsers"
            type="text"
            placeholder="Search..."
          />
        </div>

        <!-- Users Table -->
        <table>
          <thead>
            <tr>
              <th>ID</th>
              <th>Full Name</th>
              <th>Contact No.</th>
              <th>Address</th>
              <th>License No.</th>
            </tr>
          </thead>
          <tbody>
            <tr
              v-for="user in users"
              :key="user.id"
              :class="{ 'selected-row': selectedUser?.id === user.id }"
              @click="selectUser(user)"
            >
              <td>{{ user.id }}</td>
              <td>{{ user.full_name }}</td>
<td>{{ user.contact_no }}</td>
<td>{{ user.address }}</td>
<td>{{ user.license_no }}</td>
            </tr>

            <tr v-if="users.length === 0">
              <td colspan="5" class="empty-row">No users found.</td>
            </tr>
          </tbody>
        </table>

        <!-- Delete Button -->
        <div class="action-buttons">
          <button class="button-danger" @click="openDeleteModal">Delete</button>
        </div>
      </section>
    </main>

    <!-- Delete Modal -->
    <div v-if="showDeleteModal" class="modal" @click.self="closeDeleteModal">
      <div class="modal-content small">
        <h3>Are you sure you want to delete this user?</h3>
        <div class="modal-buttons">
          <button id="confirmDelete" class="button-danger" @click="deleteUser">Yes</button>
          <button class="closeBtn button-secondary" @click="closeDeleteModal">Cancel</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/api'

const search = ref('')
const users = ref([])
const selectedUser = ref(null)
const showDeleteModal = ref(false)

const fetchUsers = async () => {

  try {

    // ✅ CORRECT ADMIN ROUTE
    const response = await api.get('/admin/owners', {
      params: {
        search: search.value
      }
    })

    if (response.data.success) {

      // ✅ CORRECT RESPONSE FIELD
      users.value = response.data.data || []

    } else {

      users.value = []

    }

  } catch (err) {

    console.error('Failed to fetch users', err)

    users.value = []

    alert(
      err.response?.data?.message ||
      'Failed to fetch users.'
    )

  }
}

const selectUser = (user) => {
  selectedUser.value = user
}

const openDeleteModal = () => {

  if (!selectedUser.value) {

    alert('Please select a user to delete.')

    return
  }

  showDeleteModal.value = true
}

const closeDeleteModal = () => {
  showDeleteModal.value = false
}

const deleteUser = async () => {

  if (!selectedUser.value) return

  try {

    // ✅ CORRECT DELETE ROUTE
    await api.delete(
      `/admin/owners/${selectedUser.value.id}`
    )

    users.value = users.value.filter(
      user => user.id !== selectedUser.value.id
    )

    selectedUser.value = null

    closeDeleteModal()

  } catch (err) {

    console.error('Failed to delete user', err)

    alert(
      err.response?.data?.message ||
      'Failed to delete user.'
    )

  }
}

onMounted(() => {
  fetchUsers()
})
</script>

<style scoped>
.owners-page {
  position: fixed;
  top: 80px;
  left: 317px;
  width: calc(100vw - 317px);
  height: calc(100vh - 80px);
  padding: 20px;
  background: black;
  overflow-y: auto;
}

.main-content {
  display: flex;
  flex-direction: column;
}

.content-section {
  background: rgba(255, 255, 255, 0.05);
  padding: 25px;
  border-radius: 15px;
}

.search-bar {
  margin-bottom: 15px;
}

.search-bar input {
  width: 100%;
  max-width: 350px;
  padding: 8px 12px;
  border-radius: 6px;
  border: none;
  outline: none;
  font-size: 0.9rem;
  background: rgba(255, 255, 255, 0.1);
  color: white;
}

table {
  width: 100%;
  border-collapse: collapse;
  margin-bottom: 20px;
  background: rgba(255, 255, 255, 0.05);
}

thead {
  background: rgba(255, 255, 255, 0.1);
}

th,
td {
  text-align: left;
  padding: 10px 12px;
  font-size: 0.9rem;
  color: white;
}

tbody tr {
  cursor: pointer;
  transition: background 0.3s;
}

tbody tr:hover {
  background: rgba(255, 255, 255, 0.15);
}

.selected-row {
  background: rgba(255, 215, 0, 0.3) !important;
}

.empty-row {
  text-align: center;
  color: rgba(255, 255, 255, 0.7);
  padding: 20px;
}

.action-buttons {
  display: flex;
  justify-content: flex-end;
}

.action-buttons button {
  background: #ffd700;
  color: black;
  padding: 8px 18px;
  border: none;
  border-radius: 6px;
  font-weight: 600;
  cursor: pointer;
  transition: 0.3s;
}

.action-buttons button:hover {
  background: white;
}

.modal {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  justify-content: center;
  align-items: center;
}

.modal-content {
  background: #111;
  padding: 25px 35px;
  border-radius: 12px;
  width: 320px;
  text-align: center;
}

.modal-content h3 {
  color: white;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
}

.modal-buttons button:hover {
  background: white;
}
</style>
```

<a id="source-file-093"></a>
### 093 resources/js/Admin/rent.vue

```vue
<template>
  <div class="rent-page">
    <main class="main-content">
      <div class="rent-toolbar">
        <div>
          <h2>Rental requests</h2>
          <p>Review booking requests, discount claims, and pickup or return scans.</p>
        </div>
        <div class="scan-actions">
          <button class="scan-button" type="button" @click="openScanner('pickup')">
            Scan pickup QR
          </button>
          <button class="scan-button return-scan-button" type="button" @click="openScanner('return')">
            Scan return QR
          </button>
        </div>
      </div>

      <section class="content-section">
        <table id="rentalTable">
          <thead>
            <tr>
              <th>ID</th>
              <th>Customer</th>
              <th>Vehicle</th>
              <th>Rental Dates</th>
              <th>Availability</th>
              <th>Payment Receipt</th>
              <th>Discount</th>
              <th>QR stage</th>
              <th>Status</th>
              <th>Action</th>
            </tr>
          </thead>

          <tbody>
            <tr v-for="rental in rentals" :key="rental.id">
              <td>{{ rental.id }}</td>
              <td>{{ rental.customer }}</td>
              <td>{{ rental.vehicle }}</td>

              <td>
                {{ formatDate(rental.rental_start) }} – {{ formatDate(rental.rental_end) }}
                <small class="rental-duration">{{ rental.days }} {{ rental.days === 1 ? 'day' : 'days' }} · ₱{{ formatMoney(rental.total_amount) }}</small>
              </td>

              <td class="availability-cell">
                <span v-if="rental.maintenance_conflict" class="conflict-badge">Maintenance conflict</span>
                <button
                  v-if="rental.maintenance_conflict && ['pending', 'approved'].includes(rental.status) && !rental.qr_verified_at && !rental.returned_at"
                  class="resolve-button"
                  type="button"
                  @click="openMaintenanceResolver(rental)"
                >Resolve</button>
                <span v-else-if="!rental.maintenance_conflict" class="muted">Clear</span>
              </td>

              <td>
                <span
                  v-if="rental.proof_file"
                  class="receipt-link"
                  @click="openReceipt(rental)"
                >
                  {{ rental.proof_file }}
                </span>
                <span v-else>N/A</span>
              </td>

              <td>
                <template v-if="rental.discount_type">
                  <span class="discount-kind">{{ discountLabel(rental.discount_type) }}</span>
                  <span class="status-badge" :class="`discount-${rental.discount_status}`">
                    {{ rental.discount_status }}
                  </span>
                  <small v-if="rental.discount_status === 'verified'" class="discount-amount">
                    −₱{{ formatMoney(rental.discount_amount) }} / day
                  </small>
                </template>
                <span v-else class="muted">None</span>
              </td>

              <td>
                <span v-if="rental.returned_at" class="pickup-verified">
                  Returned<br />{{ formatDate(rental.returned_at) }}
                </span>
                <span v-else-if="rental.qr_verified_at" class="pickup-verified">
                  Pickup verified<br />{{ formatDate(rental.qr_verified_at) }}
                </span>
                <span v-else class="muted">Not scanned</span>
              </td>

              <td class="status-cell">
                <span class="status-badge" :class="`status-${rental.status}`">
                  {{ rental.status }}
                </span>
              </td>

              <td>
                <template v-if="rental.status === 'pending'">
                  <button class="approveBtn button-primary" @click="approveRental(rental.id)">
                    Approve
                  </button>

                  <button class="denyBtn button-secondary" @click="denyRental(rental.id)">
                    Deny
                  </button>
                </template>

                <template v-else>
                  <span class="processed-text">Processed</span>
                </template>

                <div
                  v-if="rental.status === 'approved' && rental.discount_status === 'pending'"
                  class="discount-actions"
                >
                  <button
                    class="verify-discount-btn"
                    :disabled="!rental.qr_verified_at"
                    :title="rental.qr_verified_at ? 'Confirm the original ID was checked' : 'Scan this booking QR at pickup first'"
                    @click="decideDiscount(rental, 'verified')"
                  >
                    Verify ID
                  </button>
                  <button
                    class="reject-discount-btn"
                    :disabled="!rental.qr_verified_at"
                    :title="rental.qr_verified_at ? 'Reject this discount request' : 'Scan this booking QR at pickup first'"
                    @click="decideDiscount(rental, 'rejected')"
                  >
                    Reject
                  </button>
                </div>
              </td>
            </tr>

            <tr v-if="!rentals.length">
              <td colspan="10" class="empty-state">
                No rentals found.
              </td>
            </tr>
          </tbody>
        </table>
      </section>
    </main>

    <!-- Receipt Modal -->
    <div v-if="showReceiptModal" id="receiptModal" @click.self="closeReceipt">
      <span class="closeReceipt" @click="closeReceipt">&times;</span>

      <div class="receipt-placeholder">
        <h3>Receipt Preview</h3>

        <p>{{ selectedReceipt }}</p>

        <img
          v-if="selectedReceiptUrl && isImage(selectedReceiptUrl)"
          :src="selectedReceiptUrl"
          class="receipt-image"
        />

        <div v-else-if="selectedReceiptUrl" class="receipt-file-box">
          <a :href="selectedReceiptUrl" target="_blank">
            Open Receipt File
          </a>
        </div>

        <p v-else>No file uploaded yet.</p>
      </div>
    </div>

    <div v-if="showMaintenanceResolver" class="resolver-overlay" @click.self="closeMaintenanceResolver">
      <section class="resolver-modal" role="dialog" aria-modal="true" aria-labelledby="maintenanceResolverTitle">
        <button class="resolver-close" type="button" aria-label="Close" @click="closeMaintenanceResolver">&times;</button>
        <h2 id="maintenanceResolverTitle">Resolve maintenance conflict</h2>
        <p v-if="maintenanceRental" class="resolver-summary">
          {{ maintenanceRental.customer }} · {{ maintenanceRental.vehicle }} · {{ formatDate(maintenanceRental.rental_start) }} – {{ formatDate(maintenanceRental.rental_end) }}
        </p>

        <label class="resolver-option">
          <input v-model="resolutionAction" type="radio" value="reschedule" />
          <span><strong>Reschedule this booking</strong><small>Keep this car and choose a clear pickup date and time.</small></span>
        </label>
        <div v-if="resolutionAction === 'reschedule'" class="resolver-field">
          <label for="rescheduleStart">New pickup date and time</label>
          <input id="rescheduleStart" v-model="resolutionDateTime" type="datetime-local" :min="minimumDateTime" />
        </div>

        <label class="resolver-option">
          <input v-model="resolutionAction" type="radio" value="reassign" />
          <span><strong>Assign another car</strong><small>Keep the pickup date and time.</small></span>
        </label>
        <div v-if="resolutionAction === 'reassign'" class="resolver-field">
          <label for="replacementVehicle">Available replacement car</label>
          <select id="replacementVehicle" v-model="replacementVehicleId" @focus="loadReplacementVehicles">
            <option value="">Choose a car</option>
            <option v-for="vehicle in replacementVehicles" :key="vehicle.id" :value="vehicle.id">
              {{ vehicle.reg_no }} · {{ vehicle.brand }} {{ vehicle.model }}
            </option>
          </select>
          <button class="resolver-refresh" type="button" @click="loadReplacementVehicles">Refresh available cars</button>
        </div>

        <label class="resolver-option">
          <input v-model="resolutionAction" type="radio" value="cancel" />
          <span><strong>Cancel this booking</strong><small>Use when the customer does not want either change.</small></span>
        </label>

        <label v-if="resolutionAction === 'cancel'" class="resolver-check">
          <input v-model="customerNotified" type="checkbox" /> Customer has been notified about the cancellation
        </label>
        <label v-else class="resolver-check">
          <input v-model="customerAcknowledged" type="checkbox" /> Customer agreed to this change
        </label>

        <p v-if="resolverError" class="resolver-error">{{ resolverError }}</p>
        <div class="resolver-actions">
          <button class="resolver-save" type="button" :disabled="savingResolution" @click="saveMaintenanceResolution">
            {{ savingResolution ? 'Saving…' : 'Save resolution' }}
          </button>
          <button class="resolver-cancel" type="button" @click="closeMaintenanceResolver">Close</button>
        </div>
      </section>
    </div>

    <div v-if="showScanner" class="scanner-overlay" @click.self="closeScanner">
      <section class="scanner-modal" role="dialog" aria-modal="true" aria-labelledby="scannerTitle">
        <button class="scanner-close" type="button" aria-label="Close scanner" @click="closeScanner">&times;</button>
        <h2 id="scannerTitle">{{ scanAction === 'pickup' ? 'Pickup verification' : 'Return verification' }}</h2>
        <p class="scanner-intro">Scan the QR shown in the customer's approved booking.</p>

        <div v-if="!scanResult" id="booking-qr-reader" class="qr-reader"></div>
        <p v-if="scannerError" class="scanner-error">{{ scannerError }}</p>
        <button
          v-if="scannerError && !scanResult"
          class="scanner-secondary"
          type="button"
          @click="startQrScanner"
        >
          Try camera again
        </button>

        <div v-if="scanResult" class="scan-result">
          <p class="scan-success">{{ scanMessage }}</p>
          <dl>
            <div><dt>Booking</dt><dd>R-{{ String(scanResult.id).padStart(5, '0') }}</dd></div>
            <div><dt>Customer</dt><dd>{{ scanResult.customer }}</dd></div>
            <div><dt>Vehicle</dt><dd>{{ scanResult.vehicle }}</dd></div>
            <div v-if="scanResult.discount_type">
              <dt>Discount claim</dt>
              <dd>{{ discountLabel(scanResult.discount_type) }} — {{ scanResult.discount_status }}</dd>
            </div>
          </dl>
          <p v-if="scanAction === 'pickup' && scanResult.qr_verified_at" class="scan-stage-note">
            Pickup was recorded at {{ formatDate(scanResult.qr_verified_at) }}.
          </p>
          <p v-if="scanAction === 'return' && scanResult.returned_at" class="scan-stage-note">
            Return was recorded at {{ formatDate(scanResult.returned_at) }}.
          </p>
          <p v-if="scanResult.discount_status === 'pending'" class="id-reminder">
            Check the customer’s valid ID, then confirm or reject the discount in the booking row.
          </p>
        </div>

        <button class="scanner-secondary" type="button" @click="closeScanner">Close</button>
      </section>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, onBeforeUnmount, nextTick } from "vue"
import api from "@/api"

const rentals = ref([])
const showReceiptModal = ref(false)
const selectedReceipt = ref("")
const selectedReceiptUrl = ref("")
const showScanner = ref(false)
const scannerError = ref("")
const scanMessage = ref("")
const scanResult = ref(null)
const scanAction = ref("pickup")
const isProcessingScan = ref(false)
const showMaintenanceResolver = ref(false)
const maintenanceRental = ref(null)
const resolutionAction = ref('reschedule')
const resolutionDateTime = ref('')
const replacementVehicles = ref([])
const replacementVehicleId = ref('')
const customerAcknowledged = ref(false)
const customerNotified = ref(false)
const savingResolution = ref(false)
const resolverError = ref('')
const minimumDateTime = new Date(Date.now() - new Date().getTimezoneOffset() * 60000).toISOString().slice(0, 16)
let qrScanner = null
let scannerIsRunning = false
let rentalsPollTimer = null

/* ================= FETCH ================= */
const fetchRentals = async () => {
  try {
    const response = await api.get("/admin/rentals")

    if (response.data?.success) {
      rentals.value = response.data.rentals
    } else {
      rentals.value = []
    }

  } catch (error) {
    console.error("Failed to fetch rentals:", error)
    rentals.value = []
  }
}

const discountLabel = (type) => type === "senior" ? "Senior citizen" : "PWD"

const formatMoney = (amount) => Number(amount || 0).toLocaleString("en-PH", {
  minimumFractionDigits: 2,
  maximumFractionDigits: 2,
})

const decideDiscount = async (rental, decision) => {
  const message = decision === "verified"
    ? "Confirm you checked the customer's valid ID and apply the configured discount to the daily rate?"
    : "Reject the discount request? The regular daily rate will apply."

  if (!window.confirm(message)) return

  try {
    const response = await api.put(`/admin/rentals/${rental.id}/discount`, { decision })
    if (response.data?.success) await fetchRentals()
  } catch (error) {
    window.alert(error.response?.data?.message || "Could not update the discount request.")
  }
}

const openMaintenanceResolver = (rental) => {
  maintenanceRental.value = rental
  resolutionAction.value = 'reschedule'
  resolutionDateTime.value = (rental.rental_start || '').slice(0, 16).replace(' ', 'T')
  replacementVehicles.value = []
  replacementVehicleId.value = ''
  customerAcknowledged.value = false
  customerNotified.value = false
  resolverError.value = ''
  showMaintenanceResolver.value = true
}

const closeMaintenanceResolver = () => {
  showMaintenanceResolver.value = false
  maintenanceRental.value = null
}

const loadReplacementVehicles = async () => {
  if (!maintenanceRental.value) return
  const date = (maintenanceRental.value.rental_start || '').slice(0, 10)
  const end_date = (maintenanceRental.value.rental_end || '').slice(0, 10) || date
  try {
    const response = await api.get('/admin/available-vehicles', {
      params: { date, end_date, exclude_vehicle_id: maintenanceRental.value.vehicle_id },
    })
    replacementVehicles.value = response.data.vehicles || []
  } catch (error) {
    resolverError.value = error.response?.data?.message || 'Could not load available cars.'
  }
}

const saveMaintenanceResolution = async () => {
  if (!maintenanceRental.value) return
  resolverError.value = ''
  savingResolution.value = true
  const payload = { action: resolutionAction.value }
  if (resolutionAction.value === 'reschedule') {
    if (!resolutionDateTime.value || !customerAcknowledged.value) {
      resolverError.value = 'Choose a new date and confirm the customer agreed.'
      savingResolution.value = false
      return
    }
    payload.rental_start = resolutionDateTime.value
    payload.customer_acknowledged = true
  } else if (resolutionAction.value === 'reassign') {
    if (!replacementVehicleId.value || !customerAcknowledged.value) {
      resolverError.value = 'Choose a replacement car and confirm the customer agreed.'
      savingResolution.value = false
      return
    }
    payload.vehicle_id = replacementVehicleId.value
    payload.customer_acknowledged = true
  } else {
    if (!customerNotified.value) {
      resolverError.value = 'Confirm the customer has been notified.'
      savingResolution.value = false
      return
    }
    payload.customer_notified = true
  }

  try {
    await api.post(`/admin/rentals/${maintenanceRental.value.id}/resolve-maintenance`, payload)
    closeMaintenanceResolver()
    await fetchRentals()
  } catch (error) {
    resolverError.value = error.response?.data?.message || Object.values(error.response?.data?.errors || {})[0]?.[0] || 'Could not resolve this booking.'
  } finally {
    savingResolution.value = false
  }
}

const openScanner = async (action = "pickup") => {
  scanAction.value = action
  scannerError.value = ""
  scanMessage.value = ""
  scanResult.value = null
  showScanner.value = true
  await nextTick()
  await startQrScanner()
}

const startQrScanner = async () => {
  if (!navigator.mediaDevices?.getUserMedia) {
    scannerError.value = "Camera scanning requires HTTPS or localhost and browser camera permission."
    return
  }

  try {
    const { Html5Qrcode } = await import("html5-qrcode")
    qrScanner = new Html5Qrcode("booking-qr-reader")
    await qrScanner.start(
      { facingMode: "environment" },
      { fps: 10, qrbox: { width: 240, height: 240 } },
      handleQrDetected,
      () => {}
    )
    scannerIsRunning = true
  } catch (error) {
    scannerError.value = "Could not start the camera. Allow camera access, then try again."
    await stopQrScanner()
  }
}

const handleQrDetected = async (decodedText) => {
  if (isProcessingScan.value) return
  isProcessingScan.value = true
  scannerError.value = ""

  try {
    await stopQrScanner()
    const response = await api.post("/admin/rentals/verify-qr", {
      qr_payload: decodedText,
      action: scanAction.value,
    })
    if (!response.data?.success) throw new Error("QR verification failed")

    scanResult.value = response.data.rental
    const stage = scanAction.value
    scanMessage.value = response.data.already_verified
      ? `This approved booking was already ${stage}-verified.`
      : stage === "pickup"
        ? "Approved booking verified for pickup."
        : "Vehicle return recorded for this booking."
    await fetchRentals()
  } catch (error) {
    scannerError.value = error.response?.data?.message || "Could not verify this booking QR."
  } finally {
    isProcessingScan.value = false
  }
}

const stopQrScanner = async () => {
  if (!qrScanner) return

  if (scannerIsRunning) {
    try {
      await qrScanner.stop()
    } catch (error) {
      // The camera may already have stopped after a scan callback.
    }
    scannerIsRunning = false
  }

  try {
    qrScanner.clear()
  } catch (error) {
    // Clear is safe to skip if camera setup did not finish.
  }
  qrScanner = null
}

const closeScanner = async () => {
  await stopQrScanner()
  showScanner.value = false
  scanResult.value = null
  scannerError.value = ""
}

/* ================= LIFECYCLE ================= */
onMounted(() => {
  fetchRentals()
  rentalsPollTimer = window.setInterval(() => {
    if (document.visibilityState === "visible") fetchRentals()
  }, 15000)
})

onBeforeUnmount(() => {
  window.clearInterval(rentalsPollTimer)
  stopQrScanner()
})

/* ================= APPROVE ================= */
const approveRental = async (id) => {
  try {
    const response = await api.put(`/admin/rentals/${id}/approve`)

    if (response.data?.success) {
      const rental = rentals.value.find(r => r.id === id)
      if (rental) rental.status = "approved"
    }

  } catch (error) {
    console.error(error)
    alert(error.response?.data?.message || "Failed to approve rental")
  }
}

/* ================= DENY (REMOVE ROW) ================= */
const denyRental = async (id) => {
  try {
    const response = await api.put(`/admin/rentals/${id}/deny`)

    if (response.data?.success) {
      rentals.value = rentals.value.filter(r => r.id !== id)
    }

  } catch (error) {
    console.error(error)
    alert("Failed to deny rental")
  }
}

/* ================= RECEIPT MODAL ================= */
const openReceipt = (rental) => {
  selectedReceipt.value = rental.proof_file || "No receipt uploaded"
  selectedReceiptUrl.value = rental.proof_url || ""
  showReceiptModal.value = true
}

const closeReceipt = () => {
  selectedReceipt.value = ""
  selectedReceiptUrl.value = ""
  showReceiptModal.value = false
}

/* ================= HELPERS ================= */
const isImage = (url) => /\.(jpg|jpeg|png|gif|webp)$/i.test(url)

const formatDate = (date) => {
  if (!date) return "N/A"

  return new Date(date).toLocaleString("en-PH", {
    year: "numeric",
    month: "short",
    day: "numeric",
    hour: "2-digit",
    minute: "2-digit",
  })
}
</script>

<style scoped>
.rental-duration { display:block; margin-top:4px; color:var(--text-muted); font-size:.72rem; }
.rent-page {
  box-sizing: border-box;
  position: fixed;
  top: 80px;
  left: 317px;
  width: calc(100vw - 317px);
  height: calc(100vh - 80px);
  padding: 30px;
  background: #0f0f0f;
  overflow-y: auto;
  overflow-x: hidden;
}

.main-content {
  min-height: 100%;
  display: flex;
  flex-direction: column;
}

.content-section {
  margin-top: 10px;
  background: rgba(20, 20, 20, 0.9);
  border-radius: 14px;
  padding: 25px;
  overflow-x: auto;
  backdrop-filter: blur(5px);
  border: 1px solid rgba(255,255,255,0.05);
}

/* Table */

table {
  width: 100%;
  min-width: 980px;
  border-collapse: collapse;
  background: rgba(255,255,255,0.03);
  border-radius: 12px;
  overflow: hidden;
}

thead {
  background: rgba(255,255,255,0.06);
}

th {
  text-align: left;
  padding: 14px 18px;
  font-size: 13px;
  font-weight: 600;
  color: #bbb;
  letter-spacing: .5px;
}

td {
  padding: 14px 18px;
  font-size: 14px;
  color: #e4e4e4;
}

tbody tr {
  border-bottom: 1px solid rgba(255,255,255,0.05);
  transition: 0.2s ease;
}

tbody tr:hover {
  background: rgba(255,255,255,0.04);
}

/* Receipt */

.receipt-link {
  color: #4da3ff;
  cursor: pointer;
  text-decoration: none;
  font-weight: 500;
}

.receipt-link:hover {
  text-decoration: underline;
}

/* Status */

.status-cell {
  width: 130px;
}

.status-badge {
  padding: 5px 14px;
  border-radius: 999px;
  font-size: 11px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: .4px;
}

.status-pending {
  background: rgba(255,193,7,.15);
  color: #ffc107;
}

.status-approved {
  background: rgba(40,167,69,.15);
  color: #28a745;
}

.status-denied {
  background: rgba(220,53,69,.15);
  color: #dc3545;
}

/* Buttons */

.approveBtn {
  background: #22c55e;
  border: none;
  padding: 7px 14px;
  border-radius: 6px;
  color: white;
  cursor: pointer;
  font-size: 13px;
  font-weight: 600;
  transition: .2s ease;
}

.approveBtn:hover {
  background: #16a34a;
}

.denyBtn {
  background: #ef4444;
  border: none;
  padding: 7px 14px;
  border-radius: 6px;
  color: white;
  cursor: pointer;
  margin-left: 8px;
  font-size: 13px;
  font-weight: 600;
  transition: .2s ease;
}

.denyBtn:hover {
  background: #dc2626;
}

.processed-text {
  color: #888;
  font-size: 13px;
  font-weight: 500;
}

/* Modal */

#receiptModal {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0,0,0,.75);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 9999;
}

.receipt-placeholder {
  background: #1a1a1a;
  padding: 30px;
  border-radius: 12px;
  max-width: 650px;
  width: 100%;
  color: white;
  box-shadow: 0 0 40px rgba(0,0,0,.6);
}

.receipt-placeholder h3 {
  margin-bottom: 15px;
}

.closeReceipt {
  position: absolute;
  top: 25px;
  right: 40px;
  color: white;
  font-size: 28px;
  cursor: pointer;
}

.receipt-image {
  max-width: 100%;
  margin-top: 20px;
  border-radius: 8px;
}

.receipt-file-box a {
  color: #4da3ff;
  text-decoration: none;
}

.receipt-file-box a:hover {
  text-decoration: underline;
}

/* Empty */

.empty-state {
  text-align: center;
  padding: 30px;
  color: #888;
  font-size: 14px;
}

.rent-toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  margin-bottom: 18px;
  color: #fff;
}

.rent-toolbar h2 {
  margin: 0 0 5px;
  color: #ffd700;
  font-size: 1.35rem;
}

.rent-toolbar p {
  margin: 0;
  color: #aaa;
  font-size: 0.9rem;
}

.scan-button,
.verify-discount-btn,
.reject-discount-btn,
.scanner-secondary {
  border: 0;
  border-radius: 8px;
  padding: 9px 13px;
  font-weight: 700;
  cursor: pointer;
}

.scan-button {
  flex: 0 0 auto;
  background: #ffd700;
  color: #171717;
}

.scan-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.return-scan-button {
  background: #86efac;
}

td {
  vertical-align: middle;
}

.discount-kind,
.discount-amount {
  display: block;
  margin-bottom: 5px;
}

.discount-amount {
  color: #86efac;
}

.discount-pending,
.discount-verified,
.discount-rejected {
  display: inline-block;
  margin-top: 5px;
}

.discount-pending {
  background: rgba(255, 193, 7, .15);
  color: #ffd76a;
}

.discount-verified {
  background: rgba(34, 197, 94, .15);
  color: #86efac;
}

.discount-rejected {
  background: rgba(239, 68, 68, .15);
  color: #fca5a5;
}

.muted {
  color: #888;
}

.pickup-verified {
  color: #86efac;
  font-size: 0.82rem;
}

.discount-actions {
  display: flex;
  gap: 6px;
  margin-top: 9px;
}

.verify-discount-btn,
.reject-discount-btn {
  padding: 6px 9px;
  font-size: 0.75rem;
}

.verify-discount-btn {
  background: #22c55e;
  color: #052e16;
}

.reject-discount-btn {
  background: #7f1d1d;
  color: #fff;
}

.discount-actions button:disabled {
  opacity: .4;
  cursor: not-allowed;
}

.scanner-overlay {
  position: fixed;
  inset: 0;
  z-index: 11000;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 18px;
  background: rgba(0, 0, 0, .78);
}

.scanner-modal {
  position: relative;
  width: min(100%, 520px);
  max-height: min(90vh, 780px);
  overflow-y: auto;
  padding: 28px 22px 20px;
  border: 1px solid rgba(255, 215, 0, .2);
  border-radius: 16px;
  background: #181818;
  color: #fff;
  box-shadow: 0 18px 50px rgba(0, 0, 0, .55);
}

.scanner-modal h2 {
  margin: 0 36px 7px 0;
  color: #ffd700;
}

.scanner-intro {
  margin: 0 0 18px;
  color: #bbb;
}

.scanner-close {
  position: absolute;
  top: 12px;
  right: 14px;
  border: 0;
  background: transparent;
  color: #fff;
  font-size: 28px;
  cursor: pointer;
}

.qr-reader {
  width: 100%;
  min-height: 220px;
  overflow: hidden;
  border-radius: 12px;
  background: #080808;
}

.qr-reader video {
  border-radius: 12px;
}

.scanner-error {
  margin: 14px 0;
  color: #ffb3b3;
}

.scan-result {
  margin-top: 14px;
  padding: 16px;
  border: 1px solid rgba(34, 197, 94, .25);
  border-radius: 12px;
  background: rgba(34, 197, 94, .06);
}

.scan-success {
  color: #86efac;
  font-weight: 700;
}

.scan-result dl {
  margin: 12px 0;
}

.scan-result dl div {
  display: flex;
  justify-content: space-between;
  gap: 16px;
  padding: 8px 0;
  border-bottom: 1px solid rgba(255, 255, 255, .08);
}

.scan-result dt {
  color: #aaa;
}

.scan-result dd {
  margin: 0;
  text-align: right;
}

.id-reminder {
  color: #ffe18a;
  font-size: .9rem;
  line-height: 1.5;
}

.scan-stage-note {
  color: #86efac;
  font-size: .9rem;
}

.scanner-secondary {
  margin-top: 14px;
  background: #303030;
  color: #fff;
}

.availability-cell { min-width: 150px; }
.conflict-badge { display:block; width:max-content; margin-bottom:7px; padding:5px 8px; border-radius:999px; background:rgba(239,68,68,.16); color:#fca5a5; font-size:.7rem; font-weight:700; }
.resolve-button { border:0; border-radius:7px; padding:6px 10px; background:#3b82f6; color:white; font-weight:700; cursor:pointer; }
.resolver-overlay { position:fixed; inset:0; z-index:12000; display:flex; align-items:center; justify-content:center; padding:18px; background:rgba(0,0,0,.78); }
.resolver-modal { position:relative; width:min(100%,560px); max-height:90vh; overflow-y:auto; padding:28px; border:1px solid rgba(96,165,250,.28); border-radius:16px; background:#171b22; color:#eef3fa; box-shadow:0 20px 60px rgba(0,0,0,.55); }
.resolver-modal h2 { margin:0 36px 8px 0; color:#bfdbfe; }
.resolver-summary { margin:0 0 18px; color:#aab6c6; }
.resolver-close { position:absolute; top:10px; right:14px; border:0; background:transparent; color:#fff; font-size:28px; cursor:pointer; }
.resolver-option { display:flex; align-items:flex-start; gap:11px; margin:10px 0; padding:12px; border:1px solid rgba(255,255,255,.1); border-radius:10px; background:rgba(255,255,255,.035); cursor:pointer; }
.resolver-option input,.resolver-check input { margin-top:3px; accent-color:#3b82f6; }
.resolver-option strong,.resolver-option small { display:block; }
.resolver-option small { margin-top:3px; color:#9ba8b9; line-height:1.4; }
.resolver-field { margin:0 0 12px 30px; }
.resolver-field label { display:block; margin-bottom:5px; color:#c8d3e1; font-size:.85rem; }
.resolver-field input,.resolver-field select { box-sizing:border-box; width:100%; padding:10px 11px; border:1px solid #3d4b5d; border-radius:8px; background:#0e131a; color:#f2f5f9; }
.resolver-refresh { margin-top:7px; padding:5px 8px; border:0; border-radius:6px; background:#25364b; color:#cfe3ff; cursor:pointer; }
.resolver-check { display:flex; align-items:flex-start; gap:8px; margin:15px 2px; color:#c8d3e1; font-size:.88rem; }
.resolver-error { color:#fca5a5; font-size:.88rem; }
.resolver-actions { display:flex; justify-content:flex-end; gap:9px; margin-top:18px; }
.resolver-actions button { border:0; border-radius:8px; padding:9px 14px; font-weight:700; cursor:pointer; }
.resolver-save { background:#3b82f6; color:white; }
.resolver-save:disabled { opacity:.55; cursor:wait; }
.resolver-cancel { background:#303a47; color:#e4eaf2; }

@media (max-width: 900px) {
  .rent-toolbar {
    align-items: flex-start;
    flex-direction: column;
  }

  .scan-actions {
    width: 100%;
  }
}

</style>
```

<a id="source-file-094"></a>
### 094 resources/js/Admin/staff.vue

```vue
<template>
  <section class="staff-page">
    <header class="page-heading">
      <div><p class="eyebrow">TEAM ACCESS</p><h1>Staff accounts</h1><p>Staff can view the dashboard and manage rental requests. They cannot manage vehicles, customer records, business settings, or staff accounts.</p></div>
      <button class="primary-button" type="button" @click="showCreate = !showCreate">{{ showCreate ? 'Close form' : '+ Add staff' }}</button>
    </header>

    <form v-if="showCreate" class="staff-form panel" @submit.prevent="createStaff">
      <h2>Create staff account</h2>
      <div class="form-grid">
        <label>Staff name<input v-model.trim="form.name" required maxlength="160" /></label>
        <label>Staff email<input v-model.trim="form.email" type="email" required maxlength="255" autocomplete="email" /></label>
        <label>Password<input v-model="form.password" type="password" required minlength="12" autocomplete="new-password" /></label>
        <label>Confirm password<input v-model="form.password_confirmation" type="password" required minlength="12" autocomplete="new-password" /></label>
      </div>
      <p class="form-help">Use at least 12 characters. Share the credentials with the staff member securely.</p>
      <button class="primary-button" type="submit" :disabled="saving">{{ saving ? 'Creating…' : 'Create account' }}</button>
    </form>

    <p v-if="notice" class="notice success" role="status">{{ notice }}</p>
    <p v-if="error" class="notice error" role="alert">{{ error }}</p>

    <section class="panel staff-list">
      <div class="list-heading"><div><p class="eyebrow">YOUR BUSINESS</p><h2>Staff members <span>{{ staff.length }}</span></h2></div><button class="refresh-button" type="button" :disabled="loading" @click="loadStaff">{{ loading ? 'Loading…' : 'Refresh' }}</button></div>
      <div v-if="loading" class="empty-state">Loading staff accounts…</div>
      <div v-else-if="!staff.length" class="empty-state">No staff accounts yet. Add an account for a team member who handles rentals.</div>
      <div v-else class="table-scroll"><table><thead><tr><th>Name</th><th>Email</th><th>Status</th><th>Action</th></tr></thead><tbody>
        <tr v-for="member in staff" :key="member.id"><td><strong>{{ member.name }}</strong></td><td>{{ member.email }}</td><td><span class="status" :class="member.is_active ? 'active' : 'inactive'">{{ member.is_active ? 'Active' : 'Disabled' }}</span></td><td><button class="status-button" :class="member.is_active ? 'disable' : 'enable'" :disabled="busyId === member.id" @click="toggleStaff(member)">{{ busyId === member.id ? 'Saving…' : member.is_active ? 'Disable account' : 'Enable account' }}</button></td></tr>
      </tbody></table></div>
    </section>
  </section>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import api from '@/api'

const staff = ref([])
const showCreate = ref(false)
const loading = ref(true)
const saving = ref(false)
const busyId = ref(null)
const error = ref('')
const notice = ref('')
const form = reactive({ name: '', email: '', password: '', password_confirmation: '' })

const loadStaff = async () => {
  loading.value = true
  error.value = ''
  try {
    const { data } = await api.get('/admin/staff')
    staff.value = data.staff || []
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not load staff accounts.'
  } finally {
    loading.value = false
  }
}

const createStaff = async () => {
  saving.value = true
  error.value = ''
  notice.value = ''
  try {
    const { data } = await api.post('/admin/staff', form)
    notice.value = data.message || 'Staff account created.'
    Object.assign(form, { name: '', email: '', password: '', password_confirmation: '' })
    showCreate.value = false
    await loadStaff()
  } catch (err) {
    error.value = Object.values(err.response?.data?.errors || {})[0]?.[0] || err.response?.data?.message || 'Could not create staff account.'
  } finally {
    saving.value = false
  }
}

const toggleStaff = async (member) => {
  busyId.value = member.id
  error.value = ''
  notice.value = ''
  try {
    const { data } = await api.put(`/admin/staff/${member.id}`, { is_active: !member.is_active })
    Object.assign(member, data.staff)
    notice.value = data.message || 'Staff account updated.'
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not update the staff account.'
  } finally {
    busyId.value = null
  }
}

onMounted(loadStaff)
</script>

<style scoped>
.staff-page { width:min(100%,1400px); margin:0 auto; padding:10px 0 36px; color:var(--text-primary); }
.page-heading,.list-heading { display:flex; align-items:center; justify-content:space-between; gap:18px; }
.page-heading { margin-bottom:24px; }
.eyebrow { margin:0 0 7px; color:var(--blue); font-size:.7rem; font-weight:800; letter-spacing:.13em; }
h1 { margin:0; font-size:clamp(1.7rem,3vw,2.3rem); letter-spacing:-.05em; }
.page-heading p:last-child { max-width:780px; margin:10px 0 0; color:var(--text-secondary); line-height:1.6; }
.primary-button,.refresh-button,.status-button { min-height:40px; padding:0 14px; border:1px solid var(--line-subtle); border-radius:10px; color:var(--text-primary); background:var(--surface-card); font-weight:750; cursor:pointer; white-space:nowrap; }
.primary-button { border-color:var(--blue); color:#fff; background:var(--blue); }
.primary-button:disabled,.refresh-button:disabled,.status-button:disabled { opacity:.58; cursor:wait; }
.panel { border:1px solid var(--line-subtle); border-radius:17px; background:var(--surface-card); box-shadow:var(--shadow-card); }
.staff-form { margin-bottom:18px; padding:24px; }
.staff-form h2,.list-heading h2 { margin:0; font-size:1.1rem; }
.form-grid { display:grid; grid-template-columns:repeat(2,minmax(0,1fr)); gap:14px; margin:16px 0 8px; }
label { display:grid; gap:6px; color:var(--text-secondary); font-size:.8rem; font-weight:700; }
input { width:100%; min-height:44px; padding:0 12px; border:1px solid var(--line-subtle); border-radius:10px; color:var(--text-primary); background:var(--surface-raised); }
.form-help { margin:8px 0 16px; color:var(--text-muted); font-size:.8rem; }
.notice { margin:10px 0; font-size:.85rem; }
.success { color:var(--success); }
.error { color:var(--danger); }
.staff-list { padding:22px; }
.list-heading { margin-bottom:18px; }
.list-heading h2 span { display:inline-grid; min-width:24px; height:24px; place-items:center; margin-left:5px; border-radius:99px; color:var(--blue-ink); background:var(--blue-soft); font-size:.72rem; vertical-align:2px; }
.table-scroll { overflow:auto; }
table { width:100%; border-collapse:collapse; }
th,td { padding:13px 12px; border-bottom:1px solid var(--line-subtle); text-align:left; font-size:.84rem; }
th { color:var(--text-muted); font-size:.72rem; letter-spacing:.04em; text-transform:uppercase; }
.status { display:inline-block; padding:5px 9px; border-radius:999px; font-size:.73rem; font-weight:800; }
.status.active { color:var(--success); background:var(--success-soft); }
.status.inactive { color:var(--danger); background:var(--danger-soft); }
.disable { color:var(--danger); border-color:var(--danger); }
.enable { color:var(--success); border-color:var(--success); }
.empty-state { padding:35px 18px; color:var(--text-muted); text-align:center; }
@media(max-width:650px) { .page-heading { align-items:flex-start; flex-direction:column; }.form-grid { grid-template-columns:1fr; }.staff-list { padding:16px; } }
</style>
```

<a id="source-file-095"></a>
### 095 resources/js/Admin/vehicles.vue

```vue
<template>
  <div class="vehicles-page">
    <section class="content-section">
      <div class="search-bar">
        <input v-model="search" type="text" placeholder="Search..." />
      </div>

      <div v-if="loading" class="empty-state">Loading vehicles...</div>
      <div v-else-if="error" class="empty-state">{{ error }}</div>

      <table v-else id="vehicleTable">
        <thead>
          <tr>
            <th>Reg No</th>
            <th>Brand</th>
            <th>Color</th>
            <th>Model</th>
            <th>Rate</th>
            <th>Status</th>
            <th>Created</th>
          </tr>
        </thead>

        <tbody v-if="filteredVehicles.length">
          <tr
            v-for="vehicle in filteredVehicles"
            :key="vehicle.id"
            :class="{ selected: selectedVehicle?.id === vehicle.id }"
            @click="selectVehicle(vehicle)"
          >
            <td>{{ vehicle.reg_no }}</td>
            <td>{{ vehicle.brand }}</td>
            <td>{{ vehicle.color }}</td>
            <td>{{ vehicle.model }}</td>
            <td>₱{{ formatRate(vehicle.rate) }}</td>
            <td>{{ vehicle.status }}</td>
            <td>{{ formatDate(vehicle.created_at) }}</td>
          </tr>
        </tbody>

        <tbody v-else>
          <tr>
            <td colspan="7" class="empty-state">No vehicles found.</td>
          </tr>
        </tbody>
      </table>

      <div class="action-buttons">
        <button class="button-primary" @click="openAddModal">Add</button>
        <button class="button-danger" @click="openDeleteModal">Delete</button>
        <button class="button-secondary" @click="openUpdateModal">Update</button>
      </div>
    </section>

    <div v-if="showVehicleModal" class="modal" @click.self="closeVehicleModal">
      <div class="modal-content" :class="{ 'vehicle-calendar-modal': isEditMode }">
        <h2>{{ isEditMode ? 'Update Vehicle' : 'Add New Vehicle' }}</h2>

        <form @submit.prevent="saveVehicle">
          <label>Reg. No:</label>
          <input v-model="vehicleForm.reg_no" type="text" required />

          <label>Brand:</label>
          <input v-model="vehicleForm.brand" type="text" required />

          <label>Color:</label>
          <input v-model="vehicleForm.color" type="text" required />

          <label>Model:</label>
          <input v-model="vehicleForm.model" type="text" required />

          <label>Rental Rate:</label>
          <input v-model.number="vehicleForm.rate" type="number" required />

          <label>Status:</label>
          <select v-model="vehicleForm.status" required>
            <option value="Available">Available</option>
            <option value="Rented">Rented</option>
            <option value="Under Maintenance">Under Maintenance</option>
          </select>

          <div v-if="isEditMode" class="maintenance-calendar-wrap">
            <label>Availability and maintenance schedule</label>
            <AvailabilityCalendar
              :vehicle-id="vehicleForm.id"
              mode="admin"
              :vehicle-status="vehicleForm.status"
            />
          </div>

          <label>Vehicle Photo:</label>
          <input type="file" accept="image/*" @change="handleImageChange" />
          <small v-if="isEditMode" class="hint">
            Leave blank if you do not want to change the image.
          </small>

          <div class="modal-buttons">
            <button class="button-primary" type="submit" :disabled="saving">
              {{ saving ? 'Saving...' : 'Save' }}
            </button>
            <button class="button-secondary" type="button" @click="closeVehicleModal">Cancel</button>
          </div>
        </form>
      </div>
    </div>

    <div v-if="showDeleteModal" class="modal" @click.self="closeDeleteModal">
      <div class="modal-content small">
        <h3>Delete this vehicle?</h3>
        <p v-if="selectedVehicle">
          {{ selectedVehicle.reg_no }} - {{ selectedVehicle.brand }}
        </p>

        <div class="modal-buttons">
          <button
            type="button"
            class="danger-btn button-danger"
            @click="deleteVehicle"
            :disabled="deleting"
          >
            {{ deleting ? 'Deleting...' : 'Delete' }}
          </button>
          <button class="button-secondary" type="button" @click="closeDeleteModal">Cancel</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, reactive, ref, onMounted } from 'vue'
import api from '@/api'
import AvailabilityCalendar from '@/components/AvailabilityCalendar.vue'

const search = ref('')
const selectedVehicle = ref(null)

const showVehicleModal = ref(false)
const showDeleteModal = ref(false)
const isEditMode = ref(false)

const vehicles = ref([])
const loading = ref(false)
const saving = ref(false)
const deleting = ref(false)
const error = ref('')

const vehicleForm = reactive({
  id: null,
  reg_no: '',
  brand: '',
  color: '',
  model: '',
  rate: '',
  status: 'Available',
  image: null,
})

const fetchVehicles = async () => {
  loading.value = true
  error.value = ''

  try {

    // ✅ AUTHENTICATED REQUEST
    const response = await api.get('/admin/vehicles')

    if (response.data?.success) {
      vehicles.value = response.data.vehicles || []
    } else {
      error.value = 'Failed to load vehicles.'
    }

  } catch (err) {

    error.value =
      err.response?.data?.message || 'Failed to load vehicles.'

  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchVehicles()
})

const filteredVehicles = computed(() => {
  const term = search.value.toLowerCase().trim()

  if (!term) return vehicles.value

  return vehicles.value.filter((vehicle) =>
    [
      vehicle.reg_no,
      vehicle.brand,
      vehicle.color,
      vehicle.model,
      vehicle.rate,
      vehicle.status,
      vehicle.created_at,
    ]
      .join(' ')
      .toLowerCase()
      .includes(term)
  )
})

const formatRate = (rate) => {
  return Number(rate || 0).toLocaleString()
}

const formatDate = (value) => {
  if (!value) return ''
  return new Date(value).toLocaleDateString('en-US')
}

const selectVehicle = (vehicle) => {
  selectedVehicle.value = vehicle
}

const resetForm = () => {
  vehicleForm.id = null
  vehicleForm.reg_no = ''
  vehicleForm.brand = ''
  vehicleForm.color = ''
  vehicleForm.model = ''
  vehicleForm.rate = ''
  vehicleForm.status = 'Available'
  vehicleForm.image = null
}

const handleImageChange = (event) => {
  vehicleForm.image = event.target.files[0] || null
}

const openAddModal = () => {
  isEditMode.value = false
  resetForm()
  showVehicleModal.value = true
}

const openUpdateModal = () => {

  if (!selectedVehicle.value) {
    alert('Select vehicle first')
    return
  }

  isEditMode.value = true

  vehicleForm.id = selectedVehicle.value.id
  vehicleForm.reg_no = selectedVehicle.value.reg_no
  vehicleForm.brand = selectedVehicle.value.brand
  vehicleForm.color = selectedVehicle.value.color
  vehicleForm.model = selectedVehicle.value.model
  vehicleForm.rate = selectedVehicle.value.rate
  vehicleForm.status = selectedVehicle.value.status
  vehicleForm.image = null

  showVehicleModal.value = true
}

const closeVehicleModal = () => {
  showVehicleModal.value = false
}

const openDeleteModal = () => {

  if (!selectedVehicle.value) {
    alert('Select a vehicle first')
    return
  }

  showDeleteModal.value = true
}

const closeDeleteModal = () => {
  showDeleteModal.value = false
}

const saveVehicle = async () => {

  saving.value = true

  try {

    const formData = new FormData()

    formData.append('reg_no', vehicleForm.reg_no)
    formData.append('brand', vehicleForm.brand)
    formData.append('color', vehicleForm.color)
    formData.append('model', vehicleForm.model)
    formData.append('rate', vehicleForm.rate)
    formData.append('status', vehicleForm.status)

    if (vehicleForm.image) {
      formData.append('image', vehicleForm.image)
    }

    // ✅ UPDATE
    if (isEditMode.value) {

      formData.append('_method', 'PUT')

      await api.post(
        `/admin/vehicles/${vehicleForm.id}`,
        formData,
        {
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        }
      )

    }

    // ✅ ADD
    else {

      await api.post(
        '/admin/vehicles',
        formData,
        {
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        }
      )

    }

    await fetchVehicles()

    closeVehicleModal()
    resetForm()

    selectedVehicle.value = null

  } catch (err) {

    const errors = err.response?.data?.errors

    if (errors) {

      const firstError = Object.values(errors)[0]?.[0]

      alert(firstError || 'Failed to save vehicle.')

    } else {

      alert(
        err.response?.data?.message || 'Failed to save vehicle.'
      )

    }

  } finally {

    saving.value = false

  }
}

const deleteVehicle = async () => {

  if (!selectedVehicle.value) return

  deleting.value = true

  try {

    // ✅ AUTHENTICATED DELETE
    await api.delete(
      `/admin/vehicles/${selectedVehicle.value.id}`
    )

    selectedVehicle.value = null

    await fetchVehicles()

    closeDeleteModal()

  } catch (err) {

    alert(
      err.response?.data?.message || 'Failed to delete vehicle.'
    )

  } finally {

    deleting.value = false

  }
}
</script>

<style scoped>
.vehicles-page {
  box-sizing: border-box;
  position: fixed;
  top: 80px;
  left: 317px;
  width: calc(100vw - 317px);
  height: calc(100vh - 80px);
  padding: 30px;
  background: black;
  overflow-y: auto;
  overflow-x: hidden;
}

.content-section {
  background: rgba(0, 0, 0, 0.6);
  border-radius: 15px;
  padding: 40px;
  backdrop-filter: blur(3px);
}

.search-bar {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 20px;
}

.search-bar input {
  width: 100%;
  max-width: 350px;
  padding: 8px 15px;
  border-radius: 6px;
  border: none;
  outline: none;
  font-size: 0.9rem;
  background: rgba(255, 255, 255, 0.1);
  color: white;
}

.search-bar input::placeholder {
  color: #ddd;
}

table {
  width: 100%;
  border-collapse: collapse;
  background: rgba(255, 255, 255, 0.08);
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 25px;
}

thead {
  background: rgba(255, 255, 255, 0.15);
}

th,
td {
  text-align: left;
  padding: 12px 18px;
  font-size: 0.95rem;
  color: white;
}

th {
  font-weight: 600;
  letter-spacing: 0.5px;
}

tbody tr {
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  transition: background 0.3s;
  cursor: pointer;
}

tbody tr:hover {
  background: rgba(255, 255, 255, 0.1);
}

tbody tr.selected {
  outline: 1px solid #ffd700;
  background: rgba(255, 215, 0, 0.1);
}

.empty-state {
  text-align: center;
  color: #ccc;
}

.action-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
}

.action-buttons button {
  background: #fff;
  color: #000;
  border: none;
  padding: 8px 20px;
  font-weight: 600;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-buttons button:hover {
  background: #ffd700;
  color: #000;
  box-shadow: 0 0 10px #ffd700;
}

.modal {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.vehicle-calendar-modal {
  width: min(680px, 94vw);
  max-height: 90vh;
  overflow-y: auto;
}

.maintenance-calendar-wrap {
  margin-top: 20px;
  padding: 15px;
  border: 1px solid rgba(125, 160, 195, .3);
  border-radius: 12px;
  background: rgba(255, 255, 255, .04);
}

.modal-content.small {
  width: 320px;
  text-align: center;
}

.modal-content h2,
.modal-content h3 {
  margin-bottom: 20px;
  text-align: center;
  color: #ffd700;
}

.modal-content p {
  text-align: center;
  color: #ddd;
  margin-bottom: 10px;
}

.modal-content label {
  display: block;
  margin-top: 10px;
  font-weight: 600;
}

.modal-content input,
.modal-content select {
  width: 100%;
  padding: 8px 10px;
  margin-top: 5px;
  border-radius: 6px;
  border: none;
  background: rgba(255, 255, 255, 0.712);
  color: black;
  outline: none;
  box-sizing: border-box;
}

.hint {
  display: block;
  margin-top: 8px;
  color: #ccc;
  font-size: 0.85rem;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}

.modal-buttons button:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.danger-btn {
  background: red !important;
  color: white !important;
}

@media (max-width: 992px) {
  .vehicles-page {
    left: 0;
    width: 100vw;
  }

  .content-section {
    padding: 20px;
  }

  th,
  td {
    padding: 10px 12px;
    font-size: 0.85rem;
  }

  .action-buttons {
    flex-wrap: wrap;
  }
}
</style>
```

<a id="source-file-096"></a>
### 096 resources/js/api.js

```javascript
import axios from "axios";

const apiBaseUrl = import.meta.env.VITE_API_BASE_URL || "/api";
const apiOrigin = import.meta.env.VITE_API_ORIGIN || window.location.origin;

const api = axios.create({
  baseURL: apiBaseUrl,

  // ✅ REQUIRED FOR LARAVEL SANCTUM SESSION AUTH
  withCredentials: true,

  headers: {
    "Content-Type": "application/json",
    Accept: "application/json",
  },
});

/* ================= CSRF SUPPORT (SANCTUM) ================= */
// ✅ ADD THIS (IMPORTANT FOR SESSION LOGIN FLOW)
api.get("/sanctum/csrf-cookie", {
  baseURL: apiOrigin,
  withCredentials: true,
});

/* ================= REQUEST INTERCEPTOR ================= */
api.interceptors.request.use(
  (config) => {

    // 🔵 USER TOKEN (SESSION STORAGE NOW)
    const userToken = sessionStorage.getItem("token");

    // 🔴 ADMIN TOKENS
    const adminToken = sessionStorage.getItem("admin_token");
    const superAdminToken = sessionStorage.getItem("super_admin_token");

    if (config.url?.startsWith("/super-admin")) {
      if (superAdminToken) {
        config.headers.Authorization = `Bearer ${superAdminToken}`;
      }
    }
    // 🔴 RENTAL ADMIN ROUTES
    else if (config.url?.startsWith("/admin")) {

      if (adminToken) {
        config.headers.Authorization = `Bearer ${adminToken}`;
      }

    }

    // 🔵 USER ROUTES
    else {

      if (userToken) {
        config.headers.Authorization = `Bearer ${userToken}`;
      }

    }

    return config;
  },

  (error) => {
    return Promise.reject(error);
  }
);

/* ================= RESPONSE INTERCEPTOR ================= */
api.interceptors.response.use(

  (response) => response,

  (error) => {

    if (error.response?.status === 401) {

      if (window.location.pathname.startsWith("/super-admin")) {
        sessionStorage.removeItem("super_admin_token");
        sessionStorage.removeItem("super_admin");
        if (window.location.pathname !== "/super-admin/login") {
          window.location.href = "/super-admin/login";
        }
      } else if (window.location.pathname.startsWith("/admin")) {
        sessionStorage.removeItem("admin_token");
        sessionStorage.removeItem("admin");
        if (window.location.pathname !== "/admin/login") {
          window.location.href = "/admin/login";
        }
      } else if (`${window.location.pathname}${window.location.hash}`.includes("/user")) {
        sessionStorage.removeItem("token");
        sessionStorage.removeItem("user");
        const isUserLoginPage = window.location.pathname === "/user"
          || window.location.hash === "#/user";
        if (!isUserLoginPage) {
          if (window.location.hash.startsWith("#")) {
            window.location.hash = "#/user";
          } else {
            window.location.href = "/user";
          }
        }
      }
    }

    return Promise.reject(error);
  }
);

export default api;
```

<a id="source-file-097"></a>
### 097 resources/js/app.js

```javascript
import { createApp } from 'vue'
import App from './app.vue'
import router from './router'
import axios from 'axios'
import '../css/system-theme.css'
import { initializeTheme } from './composables/useTheme'

initializeTheme()

axios.defaults.baseURL = '/api'
axios.defaults.withCredentials = true
axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest'

createApp(App)
  .use(router)
  .mount('#app')
```

<a id="source-file-098"></a>
### 098 resources/js/app.vue

```vue
<template>
  <router-view />
</template>

<script setup>
</script>
```

<a id="source-file-099"></a>
### 099 resources/js/bootstrap.js

```javascript
import axios from 'axios';
window.axios = axios;

window.axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest';
```

<a id="source-file-100"></a>
### 100 resources/js/components/admin/navbar.vue

```vue
<template>
  <header class="topbar admin-topbar">
    <router-link to="/admin/dashboard" class="brand" aria-label="CarRent admin home">
      <img :src="logoImg" alt="" />
      <span class="brand-copy"><strong>CarRent</strong><small>Admin portal</small></span>
    </router-link>

    <nav class="topbar-nav" aria-label="Admin navigation">
      <router-link to="/admin/dashboard" :class="{ active: isActive('/admin/dashboard') }">Dashboard</router-link>
      <router-link v-if="isBusinessAdmin" to="/admin/vehicles" :class="{ active: isActive('/admin/vehicles') }">Vehicles</router-link>
      <router-link to="/admin/rent" :class="{ active: isActive('/admin/rent') }">Rentals</router-link>
      <router-link v-if="isBusinessAdmin" to="/admin/ownerslist" :class="{ active: isActive('/admin/ownerslist') }">Customers</router-link>
      <router-link v-if="isBusinessAdmin" to="/admin/business" :class="{ active: isActive('/admin/business') }">Business details</router-link>
      <router-link v-if="isBusinessAdmin" to="/admin/staff" :class="{ active: isActive('/admin/staff') }">Staff</router-link>
    </nav>

    <div class="topbar-account">
      <ThemeToggle />
      <NotificationBell audience="admin" />
      <span class="current-page">{{ pageTitle }}</span>
      <span class="account-chip"><span class="account-dot"></span> {{ isBusinessAdmin ? 'Admin' : 'Staff' }}</span>
      <button class="admin-logout button-secondary" type="button" @click="logout">Log out</button>
    </div>
  </header>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'
import NotificationBell from '@/components/NotificationBell.vue'
import logoImg from '@/assets/img/logocar.png.png'

const route = useRoute()
const router = useRouter()

const currentAdmin = (() => {
  try { return JSON.parse(sessionStorage.getItem('admin') || 'null') } catch { return null }
})()
const isBusinessAdmin = computed(() => currentAdmin?.role === 'admin')

const isActive = (path) => route.path === path || route.path.startsWith(path + '/')

const pageTitle = computed(() => {
  switch (route.path) {
    case '/admin/dashboard':
      return 'Dashboard'
    case '/admin/vehicles':
      return 'Vehicles'
    case '/admin/rent':
      return 'Rent'
    case '/admin/ownerslist':
      return 'Ownerslist'
    case '/admin/business':
      return 'Business details'
    case '/admin/staff':
      return 'Staff'
    default:
      return 'Admin Panel'
  }
})

const logout = async () => {
  try {
    await api.post('/admin/logout')
  } catch (error) {
    // Clear the browser session even if the server token already expired.
  } finally {
    sessionStorage.removeItem('admin_token')
    sessionStorage.removeItem('admin')
    router.replace('/admin/login')
  }
}

</script>

<style scoped>
.topbar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: var(--app-header-height, 76px);
  display: flex;
  align-items: center;
  gap: 30px;
  padding: 0 clamp(18px, 3vw, 44px);
  background: var(--surface-card);
  background: color-mix(in srgb, var(--surface-card) 94%, transparent);
  border-bottom: 1px solid var(--line-subtle);
  box-shadow: var(--shadow-card);
  backdrop-filter: blur(14px);
  z-index: 999;
}

.brand {
  display: inline-flex;
  align-items: center;
  gap: 11px;
  min-width: max-content;
  color: var(--text-primary);
  text-decoration: none;
}

.brand img {
  width: 42px;
  height: 42px;
  object-fit: contain;
}

.brand-copy {
  display: grid;
  gap: 1px;
}

.brand-copy strong {
  font-size: 1.08rem;
  letter-spacing: -0.03em;
}

.brand-copy small {
  color: var(--text-muted);
  font-size: 0.68rem;
  letter-spacing: 0.1em;
  text-transform: uppercase;
}

.topbar-nav {
  display: flex;
  align-items: center;
  gap: 5px;
  min-width: 0;
}

.topbar-nav a {
  padding: 10px 14px;
  border-radius: 9px;
  color: var(--text-secondary);
  font-size: 0.91rem;
  font-weight: 600;
  text-decoration: none;
  transition: color .18s ease, background .18s ease;
}

.topbar-nav a:hover,
.topbar-nav a.active {
  background: var(--blue-soft);
  color: var(--blue-ink);
}

.topbar-account {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-left: auto;
  min-width: max-content;
}

.current-page {
  color: var(--text-muted);
  font-size: .88rem;
}

.account-chip {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  border: 1px solid var(--line-subtle);
  border-radius: 999px;
  color: var(--text-secondary);
  font-size: .83rem;
  font-weight: 600;
}

.account-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: var(--blue);
}

.admin-logout {
  padding: 8px 13px;
  white-space: nowrap;
}

@media (max-width: 900px) {
  .topbar {
    gap: 14px;
    padding-inline: 18px;
  }

  .current-page {
    display: none;
  }
}

@media (max-width: 680px) {
  .topbar {
    height: 112px;
    display: grid;
    grid-template-columns: 1fr auto;
    grid-template-rows: 58px 46px;
    gap: 0 10px;
    padding: 0 14px;
  }

  .brand img {
    width: 34px;
    height: 34px;
  }

  .topbar-nav {
    grid-column: 1 / -1;
    grid-row: 2;
    width: 100%;
    overflow-x: auto;
    scrollbar-width: none;
  }

  .topbar-nav::-webkit-scrollbar {
    display: none;
  }

  .topbar-nav a {
    flex: 0 0 auto;
    padding: 8px 11px;
    font-size: .84rem;
  }

  .topbar-account {
    grid-column: 2;
    grid-row: 1;
    gap: 8px;
  }

  .account-chip {
    display: none;
  }

  .admin-logout {
    padding: 7px 10px;
    font-size: .8rem;
  }
}
</style>
```

<a id="source-file-101"></a>
### 101 resources/js/components/admin/sidebar.vue

```vue
<template>
  <aside class="sidebar">
    <img :src="logoImg" alt="Logo" class="logo" />

    <ul>
      <li :class="{ active: isActive('/admin/dashboard') }">
        <img :src="dashboardImg" alt="Dashboard" />
        <router-link to="/admin/dashboard" class="nav-link">
          Dashboard
        </router-link>
      </li>

      <li :class="{ active: isActive('/admin/vehicles') }">
        <img :src="carsImg" alt="Vehicles" />
        <router-link to="/admin/vehicles" class="nav-link">
          Vehicles
        </router-link>
      </li>

      <li :class="{ active: isActive('/admin/rent') }">
        <img :src="rentImg" alt="Rent" />
        <router-link to="/admin/rent" class="nav-link">
          Rent
        </router-link>
      </li>

      <li :class="{ active: isActive('/admin/ownerslist') }">
        <img :src="ownersImg" alt="Ownerslist" />
        <router-link to="/admin/ownerslist" class="nav-link">
          Ownerslist
        </router-link>
      </li>
    </ul>
  </aside>
</template>

<script setup>
import { useRoute } from 'vue-router'

import logoImg from '@/assets/img/logocar.png.png'
import dashboardImg from '@/assets/img/dashboard.png.png'
import carsImg from '@/assets/img/cars.png.png'
import rentImg from '@/assets/img/annotation.png'
import ownersImg from '@/assets/img/profile2.png'

const route = useRoute()

const isActive = (path) => {
  return route.path === path || route.path.startsWith(path + '/')
}
</script>

<style scoped>
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 317px;
  height: 100vh;
  background: black;
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  z-index: 1000;
  box-sizing: border-box;
}

.logo {
  width: 150px;
  margin-bottom: 40px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
  padding: 0;
  margin: 0;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 15px;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 28px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
}

.nav-link {
  color: white;
  text-decoration: none;
  transition: 0.3s;
  display: block;
  width: 100%;
}

.sidebar ul li:hover .nav-link,
.sidebar ul li.active .nav-link {
  color: #ffd700;
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}
</style>
```

<a id="source-file-102"></a>
### 102 resources/js/components/AvailabilityCalendar.vue

```vue
<template>
  <section class="availability-calendar" aria-label="Vehicle availability calendar">
    <div class="calendar-heading">
      <button type="button" class="month-arrow" aria-label="Previous month" @click="moveMonth(-1)">‹</button>
      <strong>{{ monthTitle }}</strong>
      <button type="button" class="month-arrow" aria-label="Next month" @click="moveMonth(1)">›</button>
    </div>
    <p class="calendar-hint">
      {{ mode === 'admin'
        ? 'Select a future date to schedule or remove maintenance. Bookings that conflict will need a decision in Rentals.'
        : `Choose an available pickup date. Dates are clickable only when the full ${durationDays}-day rental is clear. The return date is shown in blue.` }}
    </p>
    <div class="calendar-grid weekday-row" aria-hidden="true">
      <span v-for="day in weekdays" :key="day">{{ day }}</span>
    </div>
    <div class="calendar-grid days-grid">
      <button
        v-for="day in days"
        :key="day.iso"
        type="button"
        class="calendar-day"
        :class="{
          outside: !day.inMonth,
          past: day.past,
          maintenance: day.entry?.type === 'maintenance',
          booked: day.entry?.type === 'booked',
          available: day.available,
          unavailable: day.unavailable,
          selected: day.selected,
          inRange: day.inSelectedRange && !day.selected,
          returnDay: day.isReturnDay,
          today: day.today,
        }"
        :disabled="day.disabled || loading || saving"
        :title="day.entry?.label || (day.past ? 'Past date' : day.available ? 'Available pickup date' : day.unavailable ? 'Unavailable for this rental length' : '')"
        @click="selectDay(day)"
      >
        <span>{{ day.number }}</span>
        <small v-if="day.entry">{{ day.entry.type === 'maintenance' ? 'Service' : 'Booked' }}</small>
        <small v-else-if="mode === 'user' && day.selected">Pickup</small>
        <small v-else-if="mode === 'user' && day.isReturnDay">Return</small>
        <small v-else-if="mode === 'user' && day.inSelectedRange">Day {{ day.rangeDay }}</small>
      </button>
    </div>
    <div class="calendar-legend">
      <span><i class="legend-dot available-dot"></i>Available pickup</span>
      <span><i class="legend-dot booked-dot"></i>Booked</span>
      <span><i class="legend-dot maintenance-dot"></i>Maintenance</span>
      <span v-if="mode === 'user'"><i class="legend-dot selected-dot"></i>Rental dates</span>
    </div>
    <p v-if="loading" class="calendar-message">Loading dates…</p>
    <p v-else-if="message" class="calendar-message" :class="{ error: isError }">{{ message }}</p>
  </section>
</template>

<script setup>
import { computed, ref, watch } from 'vue'
import api from '@/api'

const props = defineProps({
  vehicleId: { type: [Number, String], required: true },
  mode: { type: String, default: 'user' },
  vehicleStatus: { type: String, default: 'Available' },
  modelValue: { type: String, default: '' },
  durationDays: { type: Number, default: 1 },
})
const emit = defineEmits(['update:modelValue', 'availability-change'])

const today = new Date()
today.setHours(0, 0, 0, 0)
const month = ref(new Date(today.getFullYear(), today.getMonth(), 1))
const entries = ref([])
const loading = ref(false)
const saving = ref(false)
const message = ref('')
const isError = ref(false)
const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
let requestId = 0

const monthKey = computed(() => `${month.value.getFullYear()}-${String(month.value.getMonth() + 1).padStart(2, '0')}`)
const monthTitle = computed(() => month.value.toLocaleDateString('en', { month: 'long', year: 'numeric' }))
const firstGridDate = computed(() => {
  const first = new Date(month.value.getFullYear(), month.value.getMonth(), 1)
  const offset = (first.getDay() + 6) % 7
  first.setDate(first.getDate() - offset)
  return first
})
const requestRange = computed(() => ({
  from: formatIsoDate(firstGridDate.value),
  to: formatIsoDate(addDays(firstGridDate.value, 41 + Math.max(1, props.durationDays))),
}))
const entryMap = computed(() => {
  const map = new Map()
  entries.value.forEach((entry) => {
    const current = map.get(entry.date)
    if (!current || entry.type === 'maintenance') map.set(entry.date, entry)
  })
  return map
})

function addDays(date, amount) {
  const result = new Date(date)
  result.setDate(result.getDate() + Number(amount || 0))
  return result
}

function parseIsoDate(iso) {
  const [year, monthNumber, day] = iso.split('-').map(Number)
  return new Date(year, monthNumber - 1, day)
}

function formatIsoDate(date) {
  return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
}

function canStartRental(iso) {
  if (!iso || isError.value || loading.value || (props.mode !== 'admin' && props.vehicleStatus !== 'Available')) return false
  const pickup = parseIsoDate(iso)
  const duration = Math.min(30, Math.max(1, Number(props.durationDays) || 1))

  // The date-only calendar reserves the return date too, so a same-day return
  // cannot be accidentally overlapped by another pickup at a different time.
  for (let offset = 0; offset <= duration; offset++) {
    if (entryMap.value.has(formatIsoDate(addDays(pickup, offset)))) return false
  }
  return true
}

const days = computed(() => Array.from({ length: 42 }, (_, index) => {
  const date = addDays(firstGridDate.value, index)
  const iso = formatIsoDate(date)
  const entry = entryMap.value.get(iso)
  const past = date < today
  const admin = props.mode === 'admin'
  const selectedRangeValid = !admin && canStartRental(props.modelValue)
  const selected = selectedRangeValid && props.modelValue === iso
  const returnDate = selectedRangeValid && props.modelValue
    ? formatIsoDate(addDays(parseIsoDate(props.modelValue), Math.min(30, Math.max(1, Number(props.durationDays) || 1))))
    : ''
  const inSelectedRange = !admin && props.modelValue && iso > props.modelValue && iso <= returnDate
  const available = !admin && !past && !entry && canStartRental(iso)

  return {
    iso,
    number: date.getDate(),
    inMonth: date.getMonth() === month.value.getMonth(),
    past,
    today: date.getTime() === today.getTime(),
    entry,
    selected,
    inSelectedRange,
    isReturnDay: !admin && iso === returnDate,
    rangeDay: props.modelValue && inSelectedRange
      ? Math.round((parseIsoDate(iso) - parseIsoDate(props.modelValue)) / 86400000)
      : null,
    available,
    unavailable: !admin && !past && !entry && !available,
    disabled: past || (admin ? false : !available),
  }
}))

const validSelection = computed(() => props.mode === 'admin' || canStartRental(props.modelValue))

const fetchEntries = async () => {
  const currentRequest = ++requestId
  const range = { ...requestRange.value }
  loading.value = true
  message.value = ''
  isError.value = false
  try {
    const prefix = props.mode === 'admin' ? '/admin' : '/user'
    const response = await api.get(`${prefix}/vehicles/${props.vehicleId}/availability`, { params: range })
    if (currentRequest === requestId) {
      const outsideRange = entries.value.filter((entry) => entry.date < range.from || entry.date > range.to)
      entries.value = [...outsideRange, ...(response.data.entries || [])]
    }
  } catch (error) {
    if (currentRequest === requestId) {
      message.value = error.response?.data?.message || 'Could not load availability.'
      isError.value = true
    }
  } finally {
    if (currentRequest === requestId) {
      loading.value = false
      emit('availability-change', Boolean(props.mode === 'admin' || (props.modelValue && validSelection.value)))
    }
  }
}

watch(() => [props.vehicleId, props.mode, monthKey.value, props.durationDays], fetchEntries, { immediate: true })
watch(() => [props.modelValue, props.durationDays, loading.value, validSelection.value], () => {
  emit('availability-change', Boolean(!loading.value && props.modelValue && validSelection.value))
}, { immediate: true })

const moveMonth = (amount) => {
  month.value = new Date(month.value.getFullYear(), month.value.getMonth() + amount, 1)
}

const selectDay = async (day) => {
  if (day.disabled || loading.value || saving.value) return
  if (props.mode !== 'admin') {
    emit('update:modelValue', day.iso)
    return
  }

  saving.value = true
  message.value = ''
  isError.value = false
  try {
    let successMessage = ''
    if (day.entry?.type === 'maintenance') {
      await api.delete(`/admin/vehicles/${props.vehicleId}/maintenance`, { params: { date: day.iso } })
      successMessage = `Maintenance removed for ${day.iso}.`
    } else {
      const response = await api.post(`/admin/vehicles/${props.vehicleId}/maintenance`, { date: day.iso })
      const conflicts = response.data.conflicts || []
      successMessage = conflicts.length
        ? `Maintenance scheduled. ${conflicts.length} booking${conflicts.length === 1 ? '' : 's'} need resolution in Rentals.`
        : `Maintenance scheduled for ${day.iso}.`
    }
    await fetchEntries()
    message.value = successMessage
  } catch (error) {
    const validationMessage = Object.values(error.response?.data?.errors || {})[0]?.[0]
    message.value = validationMessage || error.response?.data?.message || 'Could not update maintenance schedule.'
    isError.value = true
  } finally {
    saving.value = false
  }
}
</script>

<style scoped>
.availability-calendar { color: var(--text-primary, #152b45); }
.calendar-heading { display:flex; align-items:center; justify-content:space-between; gap:12px; margin-bottom:5px; }
.calendar-heading strong { font-size:1rem; }
.month-arrow { width:34px; height:34px; border:1px solid var(--line-subtle); border-radius:9px; background:var(--surface-card); color:var(--text-primary); font-size:1.45rem; cursor:pointer; }
.calendar-hint,.calendar-message { margin:6px 0 12px; color:var(--text-secondary); font-size:.82rem; line-height:1.45; }
.calendar-message.error { color:var(--danger); }
.calendar-grid { display:grid; grid-template-columns:repeat(7,minmax(0,1fr)); gap:5px; }
.weekday-row { margin-bottom:5px; text-align:center; color:var(--text-secondary); font-size:.72rem; font-weight:700; }
.calendar-day { min-height:48px; display:flex; flex-direction:column; align-items:center; justify-content:center; gap:1px; border:1px solid var(--line-subtle); border-radius:8px; background:var(--surface-card); color:var(--text-primary); cursor:pointer; }
.calendar-day small { font-size:.55rem; line-height:1; }
.calendar-day.available { border-color:var(--success); background:var(--success-soft); color:var(--success); }
.calendar-day:hover:not(:disabled) { border-color:var(--blue); box-shadow:var(--focus-ring); }
.calendar-day:disabled { cursor:not-allowed; }
.calendar-day.outside { opacity:.42; }
.calendar-day.past { opacity:.4; }
.calendar-day.today { outline:2px solid var(--blue); outline-offset:-2px; }
.calendar-day.booked { background:var(--danger-soft); color:var(--danger); border-color:var(--danger); }
.calendar-day.maintenance { background:var(--warning-soft); color:var(--warning); border-color:var(--warning); }
.calendar-day.unavailable { background:var(--surface-muted); color:var(--text-muted); }
.calendar-day.selected,.calendar-day.inRange { background:var(--blue-soft); color:var(--blue-ink); border-color:var(--blue); }
.calendar-day.selected { color:#fff; background:var(--blue); }
.calendar-day.returnDay { border-style:dashed; }
.calendar-legend { display:flex; flex-wrap:wrap; gap:12px; margin-top:13px; color:var(--text-secondary); font-size:.72rem; }
.calendar-legend span { display:flex; align-items:center; gap:5px; }
.legend-dot { width:9px; height:9px; display:inline-block; border-radius:50%; background:var(--success-soft); border:1px solid var(--success); }
.booked-dot { background:var(--danger-soft); border-color:var(--danger); }
.maintenance-dot { background:var(--warning-soft); border-color:var(--warning); }
.selected-dot { background:var(--blue); border-color:var(--blue); }
</style>
```

<a id="source-file-103"></a>
### 103 resources/js/components/BookingModal.vue

```vue

```

<a id="source-file-104"></a>
### 104 resources/js/components/NotificationBell.vue

```vue
<template>
  <div ref="root" class="notification-root">
    <button
      class="notification-trigger"
      :class="{ 'with-label': showLabel }"
      type="button"
      aria-label="Notifications"
      :aria-expanded="isOpen"
      @click.stop="togglePanel"
    >
      <svg viewBox="0 0 24 24" aria-hidden="true">
        <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9M10 21h4" />
      </svg>
      <span v-if="showLabel" class="notification-label">Notifications</span>
      <span v-if="unreadCount" class="notification-count">{{ unreadCount > 99 ? '99+' : unreadCount }}</span>
    </button>

    <section v-if="isOpen" class="notification-panel" aria-label="Notifications">
      <header class="notification-panel-header">
        <div>
          <h2>Notifications</h2>
          <p>{{ unreadCount ? `${unreadCount} unread` : 'You’re all caught up' }}</p>
        </div>
        <button
          v-if="unreadCount"
          class="mark-all-button"
          type="button"
          @click="markAllRead"
        >Mark all read</button>
      </header>

      <p v-if="loadError" class="notification-error">Couldn’t load notifications. Please try again.</p>
      <div v-else-if="!items.length" class="notification-empty">
        New booking and account updates will appear here.
      </div>
      <div v-else class="notification-list">
        <button
          v-for="item in items"
          :key="item.id"
          class="notification-item"
          :class="{ unread: !item.read_at }"
          type="button"
          @click="openNotification(item)"
        >
          <span class="notification-item-dot" :class="`kind-${item.data?.type || 'general'}`"></span>
          <span class="notification-item-copy">
            <strong>{{ item.data?.title || 'Update' }}</strong>
            <span>{{ item.data?.message || '' }}</span>
            <small>{{ formatDate(item.created_at) }}</small>
          </span>
        </button>
      </div>
    </section>

    <Transition name="notification-toast">
      <div v-if="toast" class="notification-toast-card" role="status">
        <span class="toast-mark">✓</span>
        <span><strong>{{ toast.title }}</strong><small>{{ toast.message }}</small></span>
        <button type="button" aria-label="Dismiss notification" @click="toast = null">×</button>
      </div>
    </Transition>
  </div>
</template>

<script setup>
import { onBeforeUnmount, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'

const props = defineProps({
  audience: { type: String, required: true, validator: value => ['admin', 'user'].includes(value) },
  showLabel: { type: Boolean, default: false },
})

const router = useRouter()
const root = ref(null)
const isOpen = ref(false)
const items = ref([])
const unreadCount = ref(0)
const loadError = ref(false)
const toast = ref(null)
let pollTimer = null
let toastTimer = null
let newestId = null
let hasLoadedOnce = false

const endpoint = `/${props.audience}/notifications`

const loadNotifications = async () => {
  const tokenKey = props.audience === 'admin' ? 'admin_token' : 'token'
  if (!sessionStorage.getItem(tokenKey)) return

  try {
    const response = await api.get(endpoint)
    const nextItems = response.data?.notifications || []
    const nextNewestId = nextItems[0]?.id || null

    if (hasLoadedOnce && nextNewestId && newestId && nextNewestId !== newestId) {
      const newest = nextItems[0]
      toast.value = {
        title: newest.data?.title || 'New notification',
        message: newest.data?.message || '',
      }
      window.clearTimeout(toastTimer)
      toastTimer = window.setTimeout(() => { toast.value = null }, 6500)
    }

    newestId = nextNewestId
    hasLoadedOnce = true
    items.value = nextItems
    unreadCount.value = Number(response.data?.unread_count || 0)
    loadError.value = false
  } catch (error) {
    loadError.value = true
  }
}

const togglePanel = async () => {
  isOpen.value = !isOpen.value
  if (isOpen.value) await loadNotifications()
}

const markAllRead = async () => {
  try {
    await api.post(`${endpoint}/read-all`)
    items.value = items.value.map(item => ({ ...item, read_at: item.read_at || new Date().toISOString() }))
    unreadCount.value = 0
  } catch (error) {
    await loadNotifications()
  }
}

const openNotification = async (item) => {
  try {
    if (!item.read_at) await api.post(`${endpoint}/${encodeURIComponent(item.id)}/read`)
  } catch (error) {
    // Keep navigation available if marking the notification read fails.
  }

  if (!item.read_at) unreadCount.value = Math.max(0, unreadCount.value - 1)
  item.read_at = item.read_at || new Date().toISOString()
  isOpen.value = false

  const path = item.data?.url
  if (typeof path === 'string' && path.startsWith(props.audience === 'admin' ? '/admin/' : '/user/')) {
    router.push(path)
  }
}

const formatDate = (value) => {
  if (!value) return ''
  const date = new Date(value)
  return Number.isNaN(date.getTime()) ? '' : date.toLocaleString([], { dateStyle: 'medium', timeStyle: 'short' })
}

const handleOutsideClick = (event) => {
  if (root.value && !root.value.contains(event.target)) isOpen.value = false
}

onMounted(() => {
  loadNotifications()
  pollTimer = window.setInterval(() => {
    if (document.visibilityState === 'visible') loadNotifications()
  }, 1000)
  document.addEventListener('click', handleOutsideClick)
})

onBeforeUnmount(() => {
  window.clearInterval(pollTimer)
  window.clearTimeout(toastTimer)
  document.removeEventListener('click', handleOutsideClick)
})
</script>

<style scoped>
.notification-root { position: relative; display: inline-flex; align-items: center; }
.notification-trigger { position: relative; display: grid; place-items: center; width: 40px; height: 40px; padding: 0; border: 1px solid var(--line-subtle); border-radius: 50%; background: var(--surface-card); color: var(--text-secondary); cursor: pointer; transition: background .18s ease, color .18s ease, border-color .18s ease; }
.notification-trigger.with-label { width: auto; min-width: 40px; grid-auto-flow: column; gap: 7px; padding: 0 11px; border-color: var(--blue-border); border-radius: 11px; background: var(--blue-soft); color: var(--blue-ink); }
.notification-label { font-size: .78rem; font-weight: 700; white-space: nowrap; }
.notification-trigger:hover { background: var(--blue-soft); color: var(--blue-ink); border-color: var(--blue); }
.notification-trigger svg { width: 19px; height: 19px; fill: none; stroke: currentColor; stroke-width: 1.8; stroke-linecap: round; stroke-linejoin: round; }
.notification-count { position: absolute; top: -4px; right: -5px; min-width: 18px; height: 18px; display: grid; place-items: center; padding: 0 4px; border: 2px solid var(--surface-card); border-radius: 99px; background: #e64e63; color: #fff; font-size: .65rem; font-weight: 800; line-height: 1; }
.notification-panel { position: absolute; top: calc(100% + 12px); right: 0; width: min(380px, calc(100vw - 24px)); max-height: min(480px, calc(100vh - 130px)); display: flex; flex-direction: column; overflow: hidden; border: 1px solid var(--line-subtle); border-radius: 16px; background: var(--surface-card); box-shadow: var(--shadow-popover); z-index: 1100; }
.notification-panel-header { display: flex; align-items: center; justify-content: space-between; gap: 12px; padding: 16px 18px; border-bottom: 1px solid var(--line-subtle); }
.notification-panel-header h2 { margin: 0; color: var(--text-primary); font-size: 1rem; }
.notification-panel-header p { margin: 4px 0 0; color: var(--text-muted); font-size: .8rem; }
.mark-all-button { padding: 7px 9px; border: 0; border-radius: 8px; background: var(--blue-soft); color: var(--blue-ink); font-size: .77rem; font-weight: 700; cursor: pointer; }
.notification-list { overflow-y: auto; }
.notification-item { width: 100%; display: flex; align-items: flex-start; gap: 12px; padding: 14px 18px; border: 0; border-bottom: 1px solid var(--line-subtle); background: transparent; color: inherit; text-align: left; cursor: pointer; }
.notification-item:hover { background: var(--surface-muted); }
.notification-item.unread { background: color-mix(in srgb, var(--blue-soft) 55%, transparent); }
.notification-item-dot { width: 9px; height: 9px; flex: 0 0 9px; margin-top: 5px; border-radius: 50%; background: var(--blue); }
.notification-item-dot.kind-subscription_due { background: #edaa32; }
.notification-item-copy { min-width: 0; display: grid; gap: 4px; }
.notification-item-copy strong { color: var(--text-primary); font-size: .86rem; }
.notification-item-copy span { color: var(--text-secondary); font-size: .81rem; line-height: 1.45; }
.notification-item-copy small { color: var(--text-muted); font-size: .72rem; }
.notification-empty, .notification-error { margin: 0; padding: 28px 20px; color: var(--text-muted); font-size: .86rem; text-align: center; }
.notification-error { color: #cc5364; }
.notification-toast-card { position: fixed; top: calc(var(--app-header-height, 76px) + 14px); right: 22px; z-index: 1500; width: min(390px, calc(100vw - 28px)); display: grid; grid-template-columns: 30px 1fr 26px; align-items: start; gap: 11px; padding: 14px; border: 1px solid var(--line-subtle); border-radius: 14px; background: var(--surface-card); box-shadow: var(--shadow-popover); color: var(--text-primary); }
.toast-mark { display: grid; place-items: center; width: 28px; height: 28px; border-radius: 50%; background: var(--blue-soft); color: var(--blue-ink); font-weight: 800; }
.notification-toast-card > span:nth-child(2) { display: grid; gap: 3px; }
.notification-toast-card strong { font-size: .86rem; }
.notification-toast-card small { color: var(--text-secondary); font-size: .78rem; line-height: 1.4; }
.notification-toast-card button { padding: 0; border: 0; background: transparent; color: var(--text-muted); font-size: 1.2rem; cursor: pointer; }
.notification-toast-enter-active, .notification-toast-leave-active { transition: opacity .18s ease, transform .18s ease; }
.notification-toast-enter-from, .notification-toast-leave-to { opacity: 0; transform: translateY(-8px); }
@media (max-width: 680px) {
  .notification-trigger { width: 36px; height: 36px; }
  .notification-panel { position: fixed; top: 62px; right: 12px; max-height: calc(100vh - 138px); }
  .notification-toast-card { top: 122px; right: 12px; }
}
</style>
```

<a id="source-file-105"></a>
### 105 resources/js/components/ThemeToggle.vue

```vue
<template>
  <button
    class="theme-toggle"
    type="button"
    :aria-label="isDark ? 'Switch to light mode' : 'Switch to dark mode'"
    :aria-pressed="isDark"
    @click="toggleTheme"
  >
    <span class="theme-toggle-icon" aria-hidden="true">{{ isDark ? '☀' : '☾' }}</span>
    <span class="theme-toggle-label">{{ isDark ? 'Light mode' : 'Dark mode' }}</span>
  </button>
</template>

<script setup>
import { useTheme } from '../composables/useTheme'

const { isDark, toggleTheme } = useTheme()
</script>
```

<a id="source-file-106"></a>
### 106 resources/js/components/user/navbar.vue

```vue
<template>
  <header class="topbar user-topbar">
    <router-link to="/user/vehicles" class="brand" aria-label="CarRent home">
      <img :src="logoImg" alt="" />
      <span class="brand-copy"><strong>CarRent</strong><small>Rental service</small></span>
    </router-link>

    <nav class="topbar-nav" aria-label="Customer navigation">
      <router-link to="/user/vehicles" :class="{ active: isActive('/user/vehicles') }">Vehicles</router-link>
      <router-link to="/user/receipts" :class="{ active: isActive('/user/receipts') }">My bookings</router-link>
      <NotificationBell
        v-if="isMobileApp"
        class="mobile-notification-control"
        audience="user"
        show-label
      />
    </nav>

    <div class="topbar-account profile-wrapper" ref="profileWrapper">
      <ThemeToggle />
      <NotificationBell v-if="!isMobileApp" audience="user" />
      <img
        :src="profileImg"
        alt="Profile"
        class="profile-avatar"
        @click.stop.prevent="toggleProfileMenu"
      />
      <span class="account-name">{{ profile.name || 'Account' }}</span>

      <div v-if="showProfileMenu" class="profile-dropdown">
        <h3>Profile Information</h3>

        <div class="profile-info">
          <p><strong>Name:</strong> {{ profile.name || 'N/A' }}</p>
          <p><strong>Email:</strong> {{ profile.email || 'N/A' }}</p>
          <p><strong>Contact:</strong> {{ profile.contact || 'N/A' }}</p>
          <p><strong>License:</strong> {{ profile.license || 'N/A' }}</p>
          <p><strong>Address:</strong> {{ profile.address || 'N/A' }}</p>
        </div>

        <button class="logout-btn" @click="logout">
          Logout
        </button>
      </div>
    </div>
  </header>
</template>

<script setup>
import { ref, onMounted, onBeforeUnmount, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'
import NotificationBell from '@/components/NotificationBell.vue'
import profileImg from '@/assets/img/profile.png.png'
import logoImg from '@/assets/img/logocar.png.png'

const route = useRoute()
const router = useRouter()
const isMobileApp = document.documentElement.classList.contains('drivora-mobile-app')

const showProfileMenu = ref(false)
const profileWrapper = ref(null)

/* ✅ NEVER allow null */
const profile = ref({
  name: '',
  email: '',
  contact: '',
  license: '',
  address: '',
})

const isActive = (path) => route.path === path || route.path.startsWith(path + '/')

/* ================= SESSION SAFE ================= */
const getUser = () => {
  try {
    return JSON.parse(sessionStorage.getItem('user')) || null
  } catch {
    return null
  }
}

/* ================= LOAD PROFILE (FIXED) ================= */
const loadProfile = async () => {
  try {
    const response = await api.get('/user/profile')

    const user = response.data?.user

    if (response.data?.success && user) {
      profile.value = {
        name: user.name || '',
        email: user.email || '',
        contact: user.contact || '',
        license: user.license || '',
        address: user.address || '',
      }

      sessionStorage.setItem('user', JSON.stringify(profile.value))
    }

  } catch (err) {
    console.error("Failed to load profile:", err)

    const stored = getUser()

    if (stored) {
      profile.value = {
        name: stored.name || '',
        email: stored.email || '',
        contact: stored.contact || '',
        license: stored.license || '',
        address: stored.address || '',
      }
    }
  }
}

/* ================= UI ================= */
const toggleProfileMenu = (e) => {
  if (e) e.stopPropagation()
  showProfileMenu.value = !showProfileMenu.value
}

const handleClickOutside = (event) => {
  if (
    profileWrapper.value &&
    !profileWrapper.value.contains(event.target)
  ) {
    showProfileMenu.value = false
  }
}

/* ================= LOGOUT ================= */
const logout = () => {
  sessionStorage.removeItem('user')
  sessionStorage.removeItem('token')

  showProfileMenu.value = false
  router.push('/user')
}

/* ================= LIFECYCLE ================= */
onMounted(() => {
  loadProfile()
  document.addEventListener('click', handleClickOutside)
})

onBeforeUnmount(() => {
  document.removeEventListener('click', handleClickOutside)
})

watch(
  () => route.path,
  () => {
    showProfileMenu.value = false
    loadProfile()
  }
)
</script>

<style scoped>
.topbar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: var(--app-header-height, 76px);
  display: flex;
  align-items: center;
  gap: 30px;
  padding: 0 clamp(18px, 3vw, 44px);
  background: var(--surface-card);
  background: color-mix(in srgb, var(--surface-card) 94%, transparent);
  border-bottom: 1px solid var(--line-subtle);
  box-shadow: var(--shadow-card);
  backdrop-filter: blur(14px);
  z-index: 999;
}

.brand {
  display: inline-flex;
  align-items: center;
  gap: 11px;
  min-width: max-content;
  color: var(--text-primary);
  text-decoration: none;
}

.brand img {
  width: 42px;
  height: 42px;
  object-fit: contain;
}

.brand-copy {
  display: grid;
  gap: 1px;
}

.brand-copy strong {
  font-size: 1.08rem;
  letter-spacing: -0.03em;
}

.brand-copy small {
  color: var(--text-muted);
  font-size: 0.68rem;
  letter-spacing: 0.1em;
  text-transform: uppercase;
}

.topbar-nav {
  display: flex;
  align-items: center;
  gap: 5px;
}

.topbar-nav a {
  padding: 10px 14px;
  border-radius: 9px;
  color: var(--text-secondary);
  font-size: 0.91rem;
  font-weight: 600;
  text-decoration: none;
  transition: color .18s ease, background .18s ease;
}

.topbar-nav a:hover,
.topbar-nav a.active {
  background: var(--blue-soft);
  color: var(--blue-ink);
}

.topbar-account {
  display: flex;
  align-items: center;
  gap: 9px;
  margin-left: auto;
  min-width: max-content;
}

.profile-avatar {
  width: 36px;
  height: 36px;
  padding: 5px;
  border: 1px solid var(--line-subtle);
  border-radius: 50%;
  background: var(--surface-muted);
  cursor: pointer;
  object-fit: cover;
  transition: background .18s ease;
}

.profile-avatar:hover {
  background: var(--blue-soft);
}

.account-name {
  max-width: 140px;
  overflow: hidden;
  color: var(--text-secondary);
  font-size: .87rem;
  font-weight: 600;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.profile-wrapper {
  position: relative;
}

.profile-dropdown {
  position: absolute;
  top: 52px;
  right: 0;
  width: min(320px, calc(100vw - 28px));
  background: var(--surface-card);
  border: 1px solid var(--line-subtle);
  border-radius: 14px;
  padding: 18px;
  box-shadow: var(--shadow-popover);
  z-index: 1000;
}

.profile-dropdown h3 {
  margin: 0 0 12px;
  color: var(--text-primary);
  font-size: 1rem;
}

.profile-info p {
  margin: 9px 0;
  color: var(--text-secondary);
  font-size: 0.9rem;
  word-break: break-word;
}

.profile-info strong {
  color: var(--text-primary);
}

.logout-btn {
  margin-top: 15px;
  width: 100%;
  padding: 10px;
  border: 0;
  border-radius: 9px;
  background: var(--blue);
  color: #fff;
  font-weight: 700;
  cursor: pointer;
  transition: background .18s ease;
}

.logout-btn:hover {
  background: var(--blue-hover);
}

@media (max-width: 900px) {
  .topbar {
    gap: 14px;
    padding-inline: 18px;
  }
}

@media (max-width: 680px) {
  .topbar {
    height: 112px;
    display: grid;
    grid-template-columns: 1fr auto;
    grid-template-rows: 58px 46px;
    gap: 0 10px;
    padding: 0 14px;
  }

  .brand img {
    width: 34px;
    height: 34px;
  }

  .topbar-nav {
    grid-column: 1 / -1;
    grid-row: 2;
    width: 100%;
    min-width: 0;
    overflow-x: auto;
    scrollbar-width: none;
  }

  .topbar-nav::-webkit-scrollbar {
    display: none;
  }

  .topbar-nav a {
    padding: 8px 11px;
    font-size: .84rem;
  }

  .topbar-account {
    grid-column: 2;
    grid-row: 1;
  }

  .topbar-nav :deep(.mobile-notification-control) {
    flex: 0 0 auto;
    margin-left: auto;
  }

  .account-name {
    display: none;
  }
}
</style>
```

<a id="source-file-107"></a>
### 107 resources/js/components/user/sidebar.vue

```vue
<template>
  <aside class="sidebar">
    <img :src="logoImg" class="logo" alt="Logo" />

    <ul>
      <li :class="{ active: isActive('/user/vehicles') }">
        <img :src="vehiclesImg" alt="Vehicles Icon" />
        <router-link to="/user/vehicles" class="nav-link">
          Vehicles
        </router-link>
      </li>

      <li :class="{ active: isActive('/user/receipts') }">
        <img :src="receiptsImg" alt="Receipts Icon" />
        <router-link to="/user/receipts" class="nav-link">
          Receipts
        </router-link>
      </li>
    </ul>
  </aside>
</template>

<script setup>
import { useRoute } from 'vue-router'
import logoImg from '@/assets/img/logocar.png.png'
import vehiclesImg from '@/assets/img/cars.png.png'
import receiptsImg from '@/assets/img/receipts.png.png'

const route = useRoute()

const isActive = (path) => {
  return route.path === path || route.path.startsWith(path + '/')
}
</script>

<style scoped>
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 317px;
  height: 100vh;
  background: black;
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  z-index: 1000;
  box-sizing: border-box;
}

.logo {
  width: 150px;
  margin-bottom: 40px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
  padding: 0;
  margin: 0;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 15px;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 28px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
}

.nav-link {
  color: white;
  text-decoration: none;
  transition: 0.3s;
  display: block;
  width: 100%;
}

.sidebar ul li:hover .nav-link,
.sidebar ul li.active .nav-link {
  color: #ffd700;
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}
</style>
```

<a id="source-file-108"></a>
### 108 resources/js/components/VehicleCard.vue

```vue

```

<a id="source-file-109"></a>
### 109 resources/js/composables/useTheme.js

```javascript
import { computed, ref } from 'vue'

const storageKey = 'carrent-theme'
const readStoredTheme = () => {
  try {
    return typeof window !== 'undefined'
      ? window.localStorage.getItem(storageKey)
      : null
  } catch {
    return null
  }
}

const theme = ref(readStoredTheme() === 'dark' ? 'dark' : 'light')

export const applyTheme = (value = theme.value) => {
  theme.value = value === 'dark' ? 'dark' : 'light'

  if (typeof document !== 'undefined') {
    document.documentElement.dataset.theme = theme.value
  }

  if (typeof window !== 'undefined') {
    try {
      window.localStorage.setItem(storageKey, theme.value)
    } catch {
      // The selected theme still applies for this page view if storage is unavailable.
    }
  }
}

export const initializeTheme = () => applyTheme(theme.value)

export const useTheme = () => {
  const isDark = computed(() => theme.value === 'dark')

  const toggleTheme = () => {
    applyTheme(isDark.value ? 'light' : 'dark')
  }

  return { theme, isDark, toggleTheme }
}
```

<a id="source-file-110"></a>
### 110 resources/js/Layouts/AdminLayout.vue

```vue
<template>
  <div class="app-shell admin-shell">
    <AdminNavbar />
    <main class="page-content">
      <router-view />
    </main>
  </div>
</template>

<script setup>
import AdminNavbar from '../components/admin/navbar.vue'

import { onMounted } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()

onMounted(() => {
  const token = sessionStorage.getItem('admin_token')

  if (!token) {
    router.push('/admin/login')
  }
})
</script>

<style scoped>
.admin-shell {
  min-height: 100vh;
  width: 100%;
}

.page-content {
  box-sizing: border-box;
  width: 100%;
  min-height: 100vh;
  padding-top: var(--app-header-height, 76px);
}
</style>
```

<a id="source-file-111"></a>
### 111 resources/js/Layouts/UserLayout.vue

```vue
<template>
  <div class="app-shell user-layout">
    <UserNavbar v-if="showLayoutParts" />
    <main class="page-content">
      <router-view />
    </main>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import UserNavbar from '../components/user/navbar.vue'

const route = useRoute()

const showLayoutParts = computed(() => {
  return route.path !== '/user' && route.path !== '/user/signup'
})
</script>

<style scoped>
.user-layout {
  display: block;
  min-height: 100vh;
  background: #f3f4f6;
}

.page-content {
  min-height: 100vh;
}
</style>
```

<a id="source-file-112"></a>
### 112 resources/js/router.js

```javascript
import { createRouter, createWebHistory } from 'vue-router'

/* ================= ADMIN ================= */
import AdminVehicles from './Admin/vehicles.vue'
import AdminDashboard from './Admin/dashboard.vue'
import LoginPage from './Admin/login.vue'
import AdminRent from './Admin/rent.vue'
import AdminOwnerslist from './Admin/ownerslist.vue'
import AdminBusiness from './Admin/business.vue'
import AdminStaff from './Admin/staff.vue'
import AdminLayout from './Layouts/AdminLayout.vue'
import SuperAdminLogin from './SuperAdmin/login.vue'
import SuperAdminDashboard from './SuperAdmin/dashboard.vue'
import SuperAdminClients from './SuperAdmin/clients.vue'

/* ================= USER ================= */
import UserLayout from './Layouts/UserLayout.vue'
import UserLogin from './User/login.vue'
import UserSignUp from './User/signup.vue'
import UserVehicles from './User/vehicles.vue'
import UserReceipts from './User/receipts.vue'

/* ================= ROUTES ================= */
const routes = [

  /* Public entry point */
  {
    path: '/',
    redirect: '/user',
  },

  /* PLATFORM SUPER ADMIN */
  {
    path: '/super-admin/login',
    name: 'super-admin.login',
    component: SuperAdminLogin,
  },
  {
    path: '/super-admin/dashboard',
    name: 'super-admin.dashboard',
    component: SuperAdminDashboard,
  },
  {
    path: '/super-admin/clients',
    name: 'super-admin.clients',
    component: SuperAdminClients,
  },

  /* 🔴 ADMIN LOGIN */
  {
    path: '/admin/login',
    name: 'admin-login',
    component: LoginPage,
  },

  /* 🔴 ADMIN PANEL */
  {
    path: '/admin',
    component: AdminLayout,
    children: [
      {
        path: 'dashboard',
        name: 'admin.dashboard',
        component: AdminDashboard,
      },
      {
        path: 'vehicles',
        name: 'admin.vehicles',
        component: AdminVehicles,
      },
      {
        path: 'rent',
        name: 'admin.rent',
        component: AdminRent,
      },
      {
        path: 'ownerslist',
        name: 'admin.ownerslist',
        component: AdminOwnerslist,
      },
      {
        path: 'business',
        name: 'admin.business',
        component: AdminBusiness,
      },
      {
        path: 'staff',
        name: 'admin.staff',
        component: AdminStaff,
      },
    ],
  },

  /* 🔵 USER SYSTEM */
  {
    path: '/user',
    component: UserLayout,
    children: [
      {
        path: '',
        name: 'user.login',
        component: UserLogin,
      },
      {
        path: 'signup',
        name: 'user.signup',
        component: UserSignUp,
      },
      {
        path: 'vehicles',
        name: 'user.vehicles',
        component: UserVehicles,
      },
      {
        path: 'receipts',
        name: 'user.receipts',
        component: UserReceipts,
      },
    ],
  },
]

/* ================= ROUTER ================= */
const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior() {
    return { top: 0, left: 0 }
  },
})

/* ================= AUTH GUARD ================= */
router.beforeEach((to, from, next) => {

  // ✅ USER TOKEN
  const userToken = sessionStorage.getItem('token')

  // ✅ ADMIN TOKEN (SESSION ONLY)
  const adminToken = sessionStorage.getItem('admin_token')
  const superAdminToken = sessionStorage.getItem('super_admin_token')
  let adminSession = null
  try { adminSession = JSON.parse(sessionStorage.getItem('admin') || 'null') } catch { adminSession = null }

  if (['super-admin.dashboard', 'super-admin.clients'].includes(to.name) && !superAdminToken) {
    return next('/super-admin/login')
  }

  if (to.name === 'super-admin.login' && superAdminToken) {
    return next('/super-admin/dashboard')
  }

  /* ================= ADMIN ROUTES ================= */

  const adminProtectedRoutes = [
    'admin.dashboard',
    'admin.vehicles',
    'admin.rent',
    'admin.ownerslist',
    'admin.business',
    'admin.staff',
  ]

  // 🚫 BLOCK ADMIN PAGES IF NOT LOGGED IN
  if (adminProtectedRoutes.includes(to.name) && !adminToken) {
    return next('/admin/login')
  }

  if (to.name === 'admin-login' && adminToken) {
    return next('/admin/dashboard')
  }

  const adminOnlyRoutes = ['admin.vehicles', 'admin.ownerslist', 'admin.business', 'admin.staff']
  if (adminOnlyRoutes.includes(to.name) && adminSession?.role === 'staff') {
    return next('/admin/dashboard')
  }

  /* ================= USER ROUTES ================= */

  const userProtectedRoutes = [
    'user.vehicles',
    'user.receipts',
  ]

  // 🚫 BLOCK USER PAGES IF NOT LOGGED IN
  if (userProtectedRoutes.includes(to.name) && !userToken) {
    return next('/user')
  }

  // ✅ ALLOW ACCESS
  next()
})

export default router
```

<a id="source-file-113"></a>
### 113 resources/js/SuperAdmin/clients.vue

```vue
<template>
  <div class="client-page">
    <header class="platform-topbar">
      <router-link to="/super-admin/dashboard" class="platform-brand" aria-label="CarRent platform dashboard">
        <span class="platform-brand-mark" aria-hidden="true">P</span>
        <span class="brand-copy"><strong>CarRent</strong><small>Platform control</small></span>
      </router-link>

      <nav class="platform-nav" aria-label="Platform navigation">
        <router-link to="/super-admin/dashboard">Overview</router-link>
        <router-link to="/super-admin/clients">Clients</router-link>
      </nav>

      <div class="topbar-actions">
        <span class="role-chip"><i></i> Super admin</span>
        <ThemeToggle />
        <button type="button" class="logout-button" @click="logout">Log out</button>
      </div>
    </header>

    <main class="client-content">
      <section class="page-heading">
        <div>
          <p class="eyebrow">CLIENT MANAGEMENT</p>
          <h1>Rental businesses</h1>
          <p>Create client workspaces, review their rental activity, and manage renewals.</p>
        </div>
        <button class="primary-button" type="button" @click="startCreate">
          {{ showCreate ? 'Close form' : '+ Add client' }}
        </button>
      </section>

      <section v-if="editingClient" class="create-panel panel">
        <div class="panel-heading"><div><p class="eyebrow">CLIENT SETTINGS</p><h2>Edit {{ editingClient.name }}</h2></div></div>
        <form class="client-form compact-form" @submit.prevent="saveClient">
          <label>Business name<input v-model.trim="editForm.name" required maxlength="160" /></label>
          <label>Client code<input v-model.trim="editForm.slug" required maxlength="80" pattern="[A-Za-z0-9_-]+" /></label>
          <label>Contact email<input v-model.trim="editForm.contact_email" type="email" maxlength="255" /></label>
          <label>Plan name<input v-model.trim="editForm.plan" required maxlength="80" /></label>
          <label>Monthly price (PHP)<input v-model.number="editForm.monthly_fee" type="number" min="0" step="0.01" required /></label>
          <div class="form-actions">
            <button class="secondary-button" type="button" @click="editingClient = null">Cancel</button>
            <button class="primary-button" type="submit" :disabled="saving">{{ saving ? 'Saving…' : 'Save changes' }}</button>
          </div>
        </form>
      </section>

      <div v-if="notice" class="notice success-notice" role="status">{{ notice }}</div>
      <div v-if="error" class="notice error-notice" role="alert">{{ error }}</div>

      <section v-if="showCreate" class="create-panel panel">
        <div class="panel-heading">
          <div><p class="eyebrow">NEW WORKSPACE</p><h2>Create a rental business</h2></div>
          <span class="plan-chip">One month to start</span>
        </div>
        <p class="helper-copy">This creates the client and its first rental admin. Share the selected client code and admin login with the business securely.</p>

        <form class="client-form" @submit.prevent="createClient">
          <div class="form-section-title">Business details</div>
          <label>Business name<input v-model.trim="form.name" required maxlength="160" placeholder="Example Car Rental" /></label>
          <label>Client code <small>Leave blank to generate from the business name.</small><input v-model.trim="form.slug" maxlength="80" pattern="[A-Za-z0-9_-]+" placeholder="example-car-rental" /></label>
          <label>Contact email<input v-model.trim="form.contact_email" type="email" required maxlength="255" placeholder="contact@example.com" /></label>
          <label>Plan name<input v-model.trim="form.plan" required maxlength="80" placeholder="Monthly" /></label>
          <label>Monthly price (PHP)<input v-model.number="form.monthly_fee" type="number" min="0" step="0.01" required /></label>

          <div class="form-section-title admin-section-title">First rental admin</div>
          <label>Admin name<input v-model.trim="form.admin_name" required maxlength="160" placeholder="Business administrator" /></label>
          <label>Admin email<input v-model.trim="form.admin_email" type="email" required maxlength="255" placeholder="admin@example.com" /></label>
          <label>Temporary password<input v-model="form.admin_password" type="password" required minlength="12" autocomplete="new-password" placeholder="At least 12 characters" /></label>
          <label>Confirm password<input v-model="form.admin_password_confirmation" type="password" required minlength="12" autocomplete="new-password" placeholder="Enter it again" /></label>

          <div class="form-actions">
            <button class="secondary-button" type="button" @click="showCreate = false">Cancel</button>
            <button class="primary-button" type="submit" :disabled="saving">{{ saving ? 'Creating…' : 'Create client' }}</button>
          </div>
        </form>
      </section>

      <section class="panel client-list-panel">
        <div class="list-heading">
          <div><p class="eyebrow">SUBSCRIPTIONS AND ACTIVITY</p><h2>All clients <span class="count-bubble">{{ filteredClients.length }}</span></h2></div>
          <label class="search-box"><span class="sr-only">Search clients</span><input v-model="search" type="search" placeholder="Search business or client code" /></label>
        </div>

        <div v-if="loading" class="empty-state">Loading client accounts…</div>
        <div v-else-if="!filteredClients.length" class="empty-state">{{ clients.length ? 'No clients match your search.' : 'No client businesses yet. Add the first client to begin.' }}</div>
        <div v-else class="table-scroll">
          <table>
            <thead><tr><th>Business</th><th>Subscription</th><th>Rental activity</th><th>Monthly price</th><th>Actions</th></tr></thead>
            <tbody>
              <template v-for="client in filteredClients" :key="client.id">
              <tr>
                <td>
                  <strong class="business-name">{{ client.name }}</strong>
                  <span class="client-code">Code: {{ client.slug }}</span>
                  <span class="client-code">{{ client.contact_email || 'No contact email' }}</span>
                </td>
                <td>
                  <span class="subscription-badge" :class="`state-${client.subscription_status}`">{{ statusLabel(client.subscription_status) }}</span>
                  <span class="client-code">Due {{ formatDate(client.subscription_due_at) }}</span>
                  <span v-if="client.grace_ends_at && client.subscription_status === 'past_due'" class="grace-copy">Grace ends {{ formatDate(client.grace_ends_at) }}</span>
                  <span v-if="client.last_paid_at" class="client-code">Paid {{ formatDate(client.last_paid_at) }}</span>
                  <span v-if="client.latest_payment" class="client-code">Last payment {{ formatMoney(client.latest_payment.amount) }}<template v-if="client.latest_payment.reference"> · Ref {{ client.latest_payment.reference }}</template></span>
                </td>
                <td>
                  <div class="activity-counts"><span><strong>{{ client.vehicles_count || 0 }}</strong> vehicles</span><span><strong>{{ client.users_count || 0 }}</strong> customers</span><span><strong>{{ client.rentals_count || 0 }}</strong> rentals</span><span><strong>{{ client.rentals_this_month_count || 0 }}</strong> this month</span></div>
                  <div class="rental-statuses"><span v-for="(count, status) in client.rental_statuses" :key="status">{{ statusLabel(status) }} {{ count }}</span></div>
                  <span class="client-code">{{ client.admin_accounts_count || 0 }} rental admin account(s)</span>
                </td>
                <td class="price-cell">{{ formatMoney(client.monthly_fee) }}<small>/ month · {{ client.plan }}</small></td>
                <td>
                  <div class="row-actions">
                    <button type="button" class="small-button edit-button" :disabled="busyClient === client.id" @click="startEdit(client)">Edit</button>
                    <button type="button" class="small-button report-button" :disabled="reportLoadingClientId === client.id" @click="loadReport(client)">{{ reportLoadingClientId === client.id ? 'Loading…' : selectedReport?.client?.id === client.id ? 'Hide report' : 'View report' }}</button>
                    <button type="button" class="small-button pay-button" :disabled="busyClient === client.id" @click="changeSubscription(client, 'mark_paid')">Record payment</button>
                    <button v-if="client.subscription_status !== 'suspended'" type="button" class="small-button suspend-button" :disabled="busyClient === client.id" @click="changeSubscription(client, 'suspend')">Suspend</button>
                  </div>
                </td>
              </tr>
              <tr v-if="selectedReport?.client?.id === client.id || reportLoadingClientId === client.id" class="report-table-row">
                <td colspan="5">
                  <div v-if="reportLoadingClientId === client.id" class="report-loading">Loading {{ client.name }} report…</div>
                  <section v-else-if="selectedReport" class="client-report" :aria-label="`${client.name} rental report`">
                    <div class="report-heading"><div><p class="eyebrow">CLIENT REPORT</p><h3>{{ selectedReport.client.name }} rental activity</h3></div><span class="report-updated">Showing latest {{ selectedReport.transactions.length }} transactions</span></div>
                    <div class="report-metrics">
                      <span><strong>{{ selectedReport.client.counts.customers }}</strong> customers</span>
                      <span><strong>{{ selectedReport.client.counts.vehicles }}</strong> vehicles</span>
                      <span><strong>{{ selectedReport.client.counts.rentals }}</strong> rentals</span>
                      <span><strong>{{ selectedReport.client.counts.rentals_this_month }}</strong> this month</span>
                    </div>
                    <div class="report-statuses"><span v-for="(count, status) in selectedReport.client.rental_statuses" :key="status">{{ statusLabel(status) }}: {{ count }}</span></div>
                    <div v-if="selectedReport.transactions.length" class="report-transactions">
                      <table><thead><tr><th>Customer</th><th>Vehicle</th><th>Pickup</th><th>Status</th><th>Submitted</th></tr></thead>
                        <tbody><tr v-for="transaction in selectedReport.transactions" :key="transaction.id"><td>{{ transaction.customer }}</td><td>{{ transaction.vehicle || 'Vehicle removed' }}</td><td>{{ formatDateTime(transaction.rental_start) }}</td><td><span class="subscription-badge" :class="`state-${statusTone(transaction.status)}`">{{ statusLabel(transaction.status) }}</span></td><td>{{ formatDateTime(transaction.created_at) }}</td></tr></tbody>
                      </table>
                    </div>
                    <div v-else class="empty-report">This client has no rental transactions yet.</div>
                  </section>
                </td>
              </tr>
              </template>
            </tbody>
          </table>
        </div>
      </section>

      <p class="footnote">Overdue clients receive a seven-day grace period. After that, customer and rental-admin accounts can still sign in and view existing records, but changes and new bookings are blocked until payment is recorded.</p>
    </main>
  </div>
</template>

<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'

const router = useRouter()
const clients = ref([])
const loading = ref(true)
const saving = ref(false)
const busyClient = ref(null)
const reportLoadingClientId = ref(null)
const selectedReport = ref(null)
const showCreate = ref(false)
const search = ref('')
const error = ref('')
const notice = ref('')
const form = reactive({
  name: '', slug: '', contact_email: '', plan: 'Monthly', monthly_fee: 0,
  admin_name: '', admin_email: '', admin_password: '', admin_password_confirmation: '',
})
const editingClient = ref(null)
const editForm = reactive({ name: '', slug: '', contact_email: '', plan: '', monthly_fee: 0 })

const filteredClients = computed(() => {
  const term = search.value.trim().toLowerCase()
  if (!term) return clients.value
  return clients.value.filter((client) => `${client.name} ${client.slug} ${client.contact_email || ''}`.toLowerCase().includes(term))
})

const formatMoney = (value) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(Number(value || 0))
const formatDate = (value) => value ? new Intl.DateTimeFormat(undefined, { dateStyle: 'medium' }).format(new Date(value)) : 'Not set'
const formatDateTime = (value) => value ? new Intl.DateTimeFormat(undefined, { dateStyle: 'medium', timeStyle: 'short' }).format(new Date(value)) : '—'
const statusLabel = (value) => ({ active: 'Active', past_due: 'Past due · grace period', suspended: 'Suspended' }[value] || String(value).replaceAll('_', ' ').replace(/\b\w/g, (letter) => letter.toUpperCase()))
const statusTone = (value) => ['approved', 'completed', 'returned'].includes(String(value).toLowerCase()) ? 'active' : ['denied', 'cancelled'].includes(String(value).toLowerCase()) ? 'suspended' : String(value).toLowerCase() === 'pending' ? 'past_due' : 'active'

const loadClients = async () => {
  loading.value = true
  error.value = ''
  try {
    const { data } = await api.get('/super-admin/clients')
    clients.value = data.clients || []
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not load client accounts.'
  } finally {
    loading.value = false
  }
}

const loadReport = async (client) => {
  if (selectedReport.value?.client?.id === client.id) {
    selectedReport.value = null
    return
  }
  reportLoadingClientId.value = client.id
  error.value = ''
  try {
    const { data } = await api.get(`/super-admin/clients/${client.id}/report`)
    selectedReport.value = data
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not load this client report.'
  } finally {
    reportLoadingClientId.value = null
  }
}

const clearForm = () => {
  Object.assign(form, { name: '', slug: '', contact_email: '', plan: 'Monthly', monthly_fee: 0, admin_name: '', admin_email: '', admin_password: '', admin_password_confirmation: '' })
}

const startCreate = () => {
  editingClient.value = null
  if (showCreate.value) {
    showCreate.value = false
    return
  }
  clearForm()
  showCreate.value = true
}

const startEdit = (client) => {
  showCreate.value = false
  editingClient.value = client
  Object.assign(editForm, {
    name: client.name,
    slug: client.slug,
    contact_email: client.contact_email || '',
    plan: client.plan,
    monthly_fee: Number(client.monthly_fee || 0),
  })
  error.value = ''
  notice.value = ''
  window.scrollTo({ top: 0, behavior: 'smooth' })
}

const saveClient = async () => {
  if (!editingClient.value) return
  saving.value = true
  error.value = ''
  notice.value = ''
  try {
    const { data } = await api.put(`/super-admin/clients/${editingClient.value.id}`, editForm)
    notice.value = data.message
    editingClient.value = null
    await loadClients()
  } catch (err) {
    const firstError = Object.values(err.response?.data?.errors || {})[0]
    error.value = firstError?.[0] || err.response?.data?.message || 'Could not update the client.'
  } finally {
    saving.value = false
  }
}

const createClient = async () => {
  saving.value = true
  error.value = ''
  notice.value = ''
  try {
    const { data } = await api.post('/super-admin/clients', form)
    notice.value = `${data.client.name} was created. Client code: ${data.client.slug}. Rental admin: ${data.rental_admin.email}. Share the code and login details with the client securely.`
    clearForm()
    showCreate.value = false
    await loadClients()
  } catch (err) {
    const firstError = Object.values(err.response?.data?.errors || {})[0]
    error.value = firstError?.[0] || err.response?.data?.message || 'Could not create the client.'
  } finally {
    saving.value = false
  }
}

const changeSubscription = async (client, action) => {
  const prompt = action === 'mark_paid'
    ? `Record this month's payment for ${client.name}? This adds one month to the current due date.`
    : `Suspend ${client.name} now? Its customers and admin will have read-only access.`
  if (!window.confirm(prompt)) return
  const reference = action === 'mark_paid'
    ? window.prompt('Optional payment reference (leave blank if none):', '')
    : null
  if (reference === null && action === 'mark_paid') return

  busyClient.value = client.id
  error.value = ''
  notice.value = ''
  try {
    const { data } = await api.put(`/super-admin/clients/${client.id}/subscription`, { action, reference })
    notice.value = data.message
    await loadClients()
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not update the subscription.'
  } finally {
    busyClient.value = null
  }
}

const logout = async () => {
  try { await api.post('/super-admin/logout') } catch (err) { /* expire the local session either way */ }
  sessionStorage.removeItem('super_admin_token')
  sessionStorage.removeItem('super_admin')
  await router.replace('/super-admin/login')
}

onMounted(loadClients)
</script>

<style scoped>
.client-page { min-height: 100vh; padding-top: var(--app-header-height, 76px); color: var(--text-primary); background: var(--surface-page); }
.platform-topbar { position: fixed; z-index: 30; inset: 0 0 auto; display: flex; height: var(--app-header-height, 76px); align-items: center; gap: 20px; padding: 0 clamp(18px, 4vw, 54px); border-bottom: 1px solid var(--line-subtle); background: color-mix(in srgb, var(--surface-card) 95%, transparent); box-shadow: var(--shadow-card); backdrop-filter: blur(14px); }
.platform-brand { display: inline-flex; min-width: max-content; align-items: center; gap: 11px; color: var(--text-primary); text-decoration: none; }
.platform-brand-mark { display: grid; width: 40px; height: 40px; place-items: center; border-radius: 13px; color: #fff; background: linear-gradient(145deg, var(--blue), #78aaff); font-weight: 850; }
.brand-copy { display: grid; gap: 2px; }.brand-copy strong { font-size: 1rem; }.brand-copy small { color: var(--text-muted); font-size: .65rem; letter-spacing: .1em; text-transform: uppercase; }
.platform-nav { display: flex; align-items: center; gap: 4px; }.platform-nav a { padding: 9px 12px; border-radius: 9px; color: var(--text-secondary); font-size: .86rem; font-weight: 700; text-decoration: none; }.platform-nav a:hover, .platform-nav a.router-link-active { color: var(--blue-ink); background: var(--blue-soft); }
.topbar-actions { display: flex; align-items: center; gap: 15px; margin-left: auto; }.role-chip { display: inline-flex; align-items: center; gap: 8px; padding: 8px 12px; border: 1px solid var(--line-subtle); border-radius: 999px; color: var(--text-secondary); font-size: .8rem; font-weight: 700; }.role-chip i { width: 8px; height: 8px; border-radius: 50%; background: var(--blue); }
.logout-button, .secondary-button { min-height: 38px; padding: 0 13px; border: 1px solid var(--line-subtle); border-radius: 10px; color: var(--text-primary); background: var(--surface-card); font-weight: 700; cursor: pointer; }
.client-content { width: min(100% - 48px, 1450px); margin: 0 auto; padding: clamp(24px, 4vw, 46px) 0 42px; }
.page-heading, .list-heading, .panel-heading { display: flex; align-items: flex-end; justify-content: space-between; gap: 18px; }.page-heading { margin-bottom: 20px; }
.eyebrow { margin: 0 0 7px; color: var(--blue); font-size: .68rem; font-weight: 850; letter-spacing: .14em; }.page-heading h1 { margin: 0; font-size: clamp(1.8rem, 3vw, 2.5rem); letter-spacing: -.055em; }.page-heading p:not(.eyebrow) { margin: 8px 0 0; color: var(--text-secondary); }
.primary-button { min-height: 42px; padding: 0 16px; border: 0; border-radius: 10px; color: #fff; background: var(--blue); font-weight: 750; cursor: pointer; }.primary-button:hover { background: var(--blue-hover); }.primary-button:disabled { opacity: .6; cursor: wait; }
.panel { border: 1px solid var(--line-subtle); border-radius: 18px; background: var(--surface-card); box-shadow: var(--shadow-card); }.create-panel { margin-bottom: 18px; padding: clamp(18px, 3vw, 28px); }.panel-heading { align-items: flex-start; margin-bottom: 10px; }.panel h2 { margin: 0; font-size: 1.12rem; }.plan-chip, .count-bubble { padding: 7px 10px; border: 1px solid var(--line-subtle); border-radius: 999px; color: var(--text-secondary); background: var(--surface-raised); font-size: .72rem; font-weight: 700; }.helper-copy { margin: 0 0 20px; color: var(--text-secondary); font-size: .82rem; line-height: 1.5; }
.client-form { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 14px; }.form-section-title { grid-column: 1 / -1; padding-top: 10px; border-top: 1px solid var(--line-subtle); color: var(--text-primary); font-size: .88rem; font-weight: 800; }.client-form > label { display: grid; gap: 6px; color: var(--text-secondary); font-size: .76rem; font-weight: 700; }.client-form label small { color: var(--text-muted); font-weight: 500; }.client-form input { width: 100%; min-height: 42px; padding: 0 11px; border: 1px solid var(--line-subtle); border-radius: 9px; color: var(--text-primary); background: var(--surface-raised); }.admin-section-title { margin-top: 4px; }.form-actions { display: flex; grid-column: 1 / -1; justify-content: flex-end; gap: 10px; padding-top: 5px; }.form-actions .secondary-button { min-height: 42px; }.form-actions .primary-button { min-width: 140px; }.compact-form { max-width: 900px; }
.notice { margin: 0 0 15px; padding: 12px 15px; border: 1px solid var(--line-subtle); border-radius: 12px; font-size: .83rem; line-height: 1.5; }.success-notice { border-color: var(--blue-border); color: var(--blue-ink); background: var(--blue-soft); }.error-notice { border-color: var(--danger); color: var(--danger); background: var(--danger-soft); }
.client-list-panel { padding: clamp(16px, 2.5vw, 24px); }.list-heading { align-items: center; margin-bottom: 16px; }.list-heading h2 { display: flex; align-items: center; gap: 9px; margin: 0; font-size: 1.13rem; }.count-bubble { padding: 4px 8px; }.search-box input { width: min(100%, 320px); min-height: 40px; padding: 0 12px; border: 1px solid var(--line-subtle); border-radius: 10px; color: var(--text-primary); background: var(--surface-raised); }
.table-scroll { overflow-x: auto; }table { width: 100%; border-collapse: collapse; text-align: left; }th { padding: 11px 12px; border-bottom: 1px solid var(--line-subtle); color: var(--text-muted); font-size: .67rem; letter-spacing: .08em; text-transform: uppercase; white-space: nowrap; }td { padding: 15px 12px; border-bottom: 1px solid var(--line-subtle); vertical-align: top; font-size: .82rem; }tbody tr:last-child td { border-bottom: 0; }
.business-name { display: block; color: var(--text-primary); font-size: .9rem; }.client-code { display: block; margin-top: 5px; color: var(--text-muted); font-size: .71rem; }.subscription-badge { display: inline-flex; padding: 6px 9px; border-radius: 999px; font-size: .7rem; font-weight: 800; white-space: nowrap; }.state-active { color: var(--success); background: var(--success-soft); }.state-past_due { color: var(--warning); background: var(--warning-soft); }.state-suspended { color: var(--danger); background: var(--danger-soft); }.grace-copy { display: block; margin-top: 5px; color: var(--warning); font-size: .7rem; }
.activity-counts { display: grid; gap: 5px; color: var(--text-secondary); font-size: .75rem; }.activity-counts strong { color: var(--text-primary); }.rental-statuses { display: flex; flex-wrap: wrap; gap: 4px; margin-top: 7px; }.rental-statuses span { padding: 3px 6px; border-radius: 999px; color: var(--text-muted); background: var(--surface-muted); font-size: .64rem; }.price-cell { font-weight: 800; white-space: nowrap; }.price-cell small { display: block; margin-top: 5px; color: var(--text-muted); font-size: .7rem; font-weight: 500; }.row-actions { display: flex; flex-wrap: wrap; gap: 6px; }.small-button { min-height: 31px; padding: 0 9px; border: 1px solid var(--line-subtle); border-radius: 8px; background: var(--surface-card); font-size: .7rem; font-weight: 750; cursor: pointer; white-space: nowrap; }.small-button:disabled { opacity: .5; cursor: wait; }.pay-button { color: var(--blue-ink); border-color: var(--blue-border); background: var(--blue-soft); }.edit-button { color: var(--text-secondary); }.suspend-button { color: var(--danger); }.empty-state { padding: 42px 12px; color: var(--text-muted); font-size: .87rem; text-align: center; }.footnote { margin: 14px 2px 0; color: var(--text-muted); font-size: .75rem; line-height: 1.55; }.sr-only { position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0; }
.activity-counts { display: grid; gap: 5px; color: var(--text-secondary); font-size: .75rem; }.activity-counts strong { color: var(--text-primary); }.rental-statuses { display: flex; flex-wrap: wrap; gap: 4px; margin-top: 7px; }.rental-statuses span { padding: 3px 6px; border-radius: 999px; color: var(--text-muted); background: var(--surface-muted); font-size: .64rem; }.price-cell { font-weight: 800; white-space: nowrap; }.price-cell small { display: block; margin-top: 5px; color: var(--text-muted); font-size: .7rem; font-weight: 500; }.row-actions { display: flex; flex-wrap: wrap; gap: 6px; }.small-button { min-height: 31px; padding: 0 9px; border: 1px solid var(--line-subtle); border-radius: 8px; background: var(--surface-card); font-size: .7rem; font-weight: 750; cursor: pointer; white-space: nowrap; }.small-button:disabled { opacity: .5; cursor: wait; }.pay-button { color: var(--blue-ink); border-color: var(--blue-border); background: var(--blue-soft); }.edit-button { color: var(--text-secondary); }.report-button { color: var(--blue-ink); }.suspend-button { color: var(--danger); }.empty-state { padding: 42px 12px; color: var(--text-muted); font-size: .87rem; text-align: center; }.footnote { margin: 14px 2px 0; color: var(--text-muted); font-size: .75rem; line-height: 1.55; }.sr-only { position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0; }
.report-table-row > td { padding: 0; background: var(--surface-raised); }
.client-report { padding: 18px; border-bottom: 1px solid var(--line-subtle); }
.report-heading { display: flex; align-items: flex-start; justify-content: space-between; gap: 12px; }
.report-heading h3 { margin: 0; color: var(--text-primary); font-size: .98rem; }
.report-updated { color: var(--text-muted); font-size: .7rem; }
.report-metrics { display: flex; flex-wrap: wrap; gap: 8px; margin: 14px 0 7px; }
.report-metrics span, .report-statuses span { padding: 7px 9px; border: 1px solid var(--line-subtle); border-radius: 9px; color: var(--text-secondary); background: var(--surface-card); font-size: .72rem; }
.report-metrics strong { color: var(--text-primary); }
.report-statuses { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 8px; }
.report-transactions { overflow-x: auto; }
.report-transactions table { min-width: 720px; margin-top: 10px; background: var(--surface-card); }
.report-transactions th, .report-transactions td { padding: 9px 10px; font-size: .72rem; }
.report-loading, .empty-report { padding: 20px; color: var(--text-muted); text-align: center; }
@media (max-width: 700px) { .platform-topbar { padding-inline: 12px; gap: 8px; }.platform-brand { gap: 7px; }.platform-brand-mark { width: 34px; height: 34px; }.brand-copy small, .role-chip { display: none; }.platform-nav a { padding: 8px; font-size: .75rem; }.topbar-actions { gap: 7px; }.logout-button { min-height: 35px; padding-inline: 9px; font-size: .75rem; }.client-content { width: min(100% - 28px, 1450px); }.page-heading { align-items: flex-start; flex-direction: column; }.client-form { grid-template-columns: 1fr; }.client-form > label, .form-section-title, .form-actions { grid-column: 1; }.list-heading { align-items: flex-start; flex-direction: column; }.search-box, .search-box input { width: 100%; } }
</style>
```

<a id="source-file-114"></a>
### 114 resources/js/SuperAdmin/dashboard.vue

```vue
<template>
  <div class="super-admin-page">
    <header class="platform-topbar">
      <router-link to="/super-admin/dashboard" class="platform-brand" aria-label="CarRent platform dashboard">
        <span class="platform-brand-mark" aria-hidden="true">P</span>
        <span class="brand-copy"><strong>CarRent</strong><small>Platform control</small></span>
      </router-link>

      <nav class="platform-nav" aria-label="Platform navigation">
        <router-link to="/super-admin/dashboard">Overview</router-link>
        <router-link to="/super-admin/clients">Clients</router-link>
      </nav>

      <div class="topbar-actions">
        <span class="role-chip"><i></i> Super admin</span>
        <ThemeToggle />
        <button type="button" class="logout-button" @click="logout">Log out</button>
      </div>
    </header>

    <main class="platform-content">
      <section class="page-heading">
        <div>
          <p class="eyebrow">PLATFORM OVERVIEW</p>
          <h1>Rental activity at a glance</h1>
        <p>Subscriptions and rental activity across every client business.</p>
        </div>
        <button type="button" class="refresh-button" :disabled="loading" @click="fetchDashboard">
          <span aria-hidden="true">↻</span> {{ loading ? 'Refreshing…' : 'Refresh' }}
        </button>
      </section>

      <div class="scope-note">
        <span class="scope-icon" aria-hidden="true">i</span>
        <p>Manage business accounts, review their rental totals, and record monthly subscription payments from the Clients page.</p>
      </div>

      <div v-if="loading && !loaded" class="status-message">Loading platform overview…</div>
      <div v-else-if="error" class="status-message error-message" role="alert">{{ error }}</div>

      <template v-else>
        <section class="metric-grid" aria-label="Platform totals">
          <article v-for="item in metrics" :key="item.key" class="metric-card" :class="`tone-${item.tone}`">
            <div class="metric-top"><span class="metric-icon" aria-hidden="true">{{ item.icon }}</span><span>{{ item.label }}</span></div>
            <strong>{{ item.key === 'active_monthly_value' ? formatMoney(data.metrics[item.key]) : formatNumber(data.metrics[item.key]) }}</strong>
            <small>{{ item.note }}</small>
          </article>
        </section>

        <section class="overview-grid">
          <article class="panel activity-panel">
            <div class="panel-heading">
              <div><p class="eyebrow">BOOKING HEALTH</p><h2>Rental status overview</h2></div>
              <span class="total-chip">{{ formatNumber(data.metrics.rentals) }} total</span>
            </div>
            <div v-if="statusItems.length" class="status-list">
              <div v-for="item in statusItems" :key="item.name" class="status-row">
                <div class="status-label"><i :class="`status-dot ${toneFor(item.name)}`"></i><span>{{ labelFor(item.name) }}</span><strong>{{ formatNumber(item.total) }}</strong></div>
                <div class="progress-track"><span :class="toneFor(item.name)" :style="{ width: `${item.percent}%` }"></span></div>
              </div>
            </div>
            <div v-else class="empty-state">No rental transactions have been recorded yet.</div>
          </article>

          <article class="panel month-panel">
            <p class="eyebrow">CURRENT MONTH</p>
            <h2>New rental activity</h2>
            <div class="month-count"><strong>{{ formatNumber(data.metrics.rentals_this_month) }}</strong><span>transactions created this month</span></div>
            <div class="month-foot"><span class="month-mark" aria-hidden="true">↗</span><span>Updated {{ lastUpdated }}</span></div>
          </article>
        </section>

        <p class="data-footnote">Client rental records are separated. Monthly value is the sum of active plan prices; payment collections are recorded separately on the Clients page.</p>
      </template>
    </main>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'

const router = useRouter()
const loading = ref(true)
const loaded = ref(false)
const error = ref('')
const data = ref({
  generated_at: null,
  metrics: { clients: 0, past_due_clients: 0, suspended_clients: 0, active_monthly_value: 0, admin_accounts: 0, customers: 0, vehicles: 0, rentals: 0, rentals_this_month: 0 },
  rental_statuses: {},
})

const metrics = [
  { key: 'clients', label: 'Client businesses', icon: 'C', tone: 'blue', note: 'Active rental businesses' },
  { key: 'past_due_clients', label: 'Past due', icon: '!', tone: 'amber', note: 'In the seven-day grace period' },
  { key: 'suspended_clients', label: 'Suspended', icon: 'S', tone: 'red', note: 'Read-only until renewed' },
  { key: 'active_monthly_value', label: 'Active monthly value', icon: '₱', tone: 'violet', note: 'Plan value, not confirmed collections' },
  { key: 'customers', label: 'Registered customers', icon: 'U', tone: 'green', note: 'Customer accounts on this system' },
  { key: 'vehicles', label: 'Vehicles', icon: 'V', tone: 'violet', note: 'Vehicles recorded in the fleet' },
  { key: 'rentals', label: 'Rental transactions', icon: 'R', tone: 'amber', note: 'All recorded rental requests' },
]

const statusItems = computed(() => {
  const statuses = Object.entries(data.value.rental_statuses || {}).map(([name, total]) => ({ name, total: Number(total || 0) }))
  const count = statuses.reduce((sum, item) => sum + item.total, 0)
  return statuses
    .sort((a, b) => b.total - a.total)
    .map((item) => ({ ...item, percent: count ? Math.round(item.total / count * 100) : 0 }))
})

const lastUpdated = computed(() => {
  if (!data.value.generated_at) return 'not yet'
  return new Intl.DateTimeFormat(undefined, { hour: 'numeric', minute: '2-digit' }).format(new Date(data.value.generated_at))
})

const formatNumber = (value) => new Intl.NumberFormat().format(Number(value || 0))
const formatMoney = (value) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP', maximumFractionDigits: 0 }).format(Number(value || 0))
const labelFor = (value) => value.replaceAll('_', ' ').replace(/\b\w/g, (letter) => letter.toUpperCase())
const toneFor = (status) => {
  const normalized = status.toLowerCase()
  if (normalized.includes('approv') || normalized.includes('complet') || normalized.includes('return')) return 'green'
  if (normalized.includes('deni') || normalized.includes('cancel')) return 'red'
  if (normalized.includes('pend')) return 'amber'
  return 'blue'
}

const fetchDashboard = async () => {
  loading.value = true
  error.value = ''
  try {
    const response = await api.get('/super-admin/dashboard')
    data.value = response.data.data
    loaded.value = true
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not load the platform overview.'
  } finally {
    loading.value = false
  }
}

const logout = async () => {
  try {
    await api.post('/super-admin/logout')
  } catch (err) {
    // Clear the local session even if the token has expired.
  } finally {
    sessionStorage.removeItem('super_admin_token')
    sessionStorage.removeItem('super_admin')
    await router.replace('/super-admin/login')
  }
}

onMounted(fetchDashboard)
</script>

<style scoped>
.super-admin-page { min-height: 100vh; padding-top: var(--app-header-height, 76px); color: var(--text-primary); background: var(--surface-page); }
.platform-topbar { position: fixed; z-index: 30; inset: 0 0 auto; display: flex; height: var(--app-header-height, 76px); align-items: center; gap: 20px; padding: 0 clamp(18px, 4vw, 54px); border-bottom: 1px solid var(--line-subtle); background: color-mix(in srgb, var(--surface-card) 95%, transparent); box-shadow: var(--shadow-card); backdrop-filter: blur(14px); }
.platform-brand { display: inline-flex; min-width: max-content; align-items: center; gap: 11px; color: var(--text-primary); text-decoration: none; }
.platform-brand-mark { display: grid; width: 40px; height: 40px; place-items: center; border-radius: 13px; color: #fff; background: linear-gradient(145deg, var(--blue), #78aaff); font-weight: 850; }
.brand-copy { display: grid; gap: 2px; }
.brand-copy strong { font-size: 1rem; letter-spacing: -.03em; }
.brand-copy small { color: var(--text-muted); font-size: .65rem; letter-spacing: .1em; text-transform: uppercase; }
.platform-nav { display: flex; align-items: center; gap: 4px; }
.platform-nav a { padding: 9px 12px; border-radius: 9px; color: var(--text-secondary); font-size: .86rem; font-weight: 700; text-decoration: none; }
.platform-nav a:hover, .platform-nav a.router-link-active { color: var(--blue-ink); background: var(--blue-soft); }
.topbar-actions { display: flex; align-items: center; gap: 15px; margin-left: auto; }
.role-chip { display: inline-flex; align-items: center; gap: 8px; padding: 8px 12px; border: 1px solid var(--line-subtle); border-radius: 999px; color: var(--text-secondary); font-size: .8rem; font-weight: 700; }
.role-chip i { width: 8px; height: 8px; border-radius: 50%; background: var(--blue); }
.logout-button, .refresh-button { min-height: 38px; padding: 0 13px; border: 1px solid var(--line-subtle); border-radius: 10px; color: var(--text-primary); background: var(--surface-card); font-weight: 700; cursor: pointer; }
.logout-button:hover, .refresh-button:hover { border-color: var(--blue-border); color: var(--blue-ink); }
.platform-content { width: min(100% - 48px, 1400px); margin: 0 auto; padding: clamp(24px, 4vw, 48px) 0 42px; }
.page-heading { display: flex; align-items: flex-end; justify-content: space-between; gap: 24px; margin-bottom: 22px; }
.eyebrow { margin: 0 0 7px; color: var(--blue); font-size: .68rem; font-weight: 850; letter-spacing: .14em; }
.page-heading h1 { margin: 0; font-size: clamp(1.8rem, 3.4vw, 2.6rem); letter-spacing: -.055em; }
.page-heading p:not(.eyebrow) { margin: 8px 0 0; color: var(--text-secondary); }
.refresh-button { display: inline-flex; align-items: center; gap: 8px; white-space: nowrap; }
.refresh-button span { color: var(--blue); font-size: 1.2rem; }
.refresh-button:disabled { opacity: .65; cursor: wait; }
.scope-note { display: flex; align-items: flex-start; gap: 12px; margin-bottom: 18px; padding: 14px 16px; border: 1px solid var(--blue-border); border-radius: 14px; color: var(--text-secondary); background: var(--blue-soft); }
.scope-note p { margin: 0; font-size: .83rem; line-height: 1.55; }
.scope-icon { display: grid; width: 21px; height: 21px; flex: 0 0 21px; place-items: center; border-radius: 50%; color: #fff; background: var(--blue); font-size: .75rem; font-weight: 850; }
.status-message { padding: 46px 20px; color: var(--text-secondary); text-align: center; }
.error-message { color: var(--danger); }
.metric-grid { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 15px; }
.metric-card, .panel { min-width: 0; border: 1px solid var(--line-subtle); border-radius: 18px; background: var(--surface-card); box-shadow: var(--shadow-card); }
.metric-card { position: relative; overflow: hidden; padding: 19px 20px; }
.metric-card::after { position: absolute; right: -35px; bottom: -55px; width: 125px; height: 125px; border: 1px solid var(--tone-border); border-radius: 50%; content: ''; }
.tone-blue { --tone: var(--blue-soft); --tone-ink: var(--blue); --tone-border: var(--blue-border); }
.tone-green { --tone: var(--success-soft); --tone-ink: var(--success); --tone-border: var(--success); }
.tone-violet { --tone: #f0edfc; --tone-ink: #7659c7; --tone-border: #d9d0f6; }
.tone-amber { --tone: var(--warning-soft); --tone-ink: var(--warning); --tone-border: var(--warning); }
.tone-red { --tone: var(--danger-soft); --tone-ink: var(--danger); --tone-border: var(--danger); }
:global(html[data-theme="dark"]) .tone-violet { --tone: #30294d; --tone-ink: #b4a2ff; --tone-border: #695d91; }
.metric-top { display: flex; align-items: center; gap: 10px; color: var(--text-secondary); font-size: .78rem; font-weight: 700; }
.metric-icon { display: grid; width: 35px; height: 35px; flex: 0 0 35px; place-items: center; border: 1px solid var(--tone-border); border-radius: 50%; color: var(--tone-ink); background: var(--tone); font-size: .76rem; font-weight: 850; }
.metric-card > strong { display: block; margin-top: 16px; font-size: 2rem; letter-spacing: -.06em; line-height: 1; }
.metric-card > small { display: block; margin-top: 8px; color: var(--text-muted); font-size: .72rem; }
.overview-grid { display: grid; grid-template-columns: minmax(0, 1.35fr) minmax(260px, .65fr); gap: 16px; margin-top: 16px; }
.panel { padding: clamp(18px, 2.5vw, 25px); }
.panel-heading { display: flex; align-items: flex-start; justify-content: space-between; gap: 12px; margin-bottom: 19px; }
.panel-heading .eyebrow, .month-panel .eyebrow { margin-bottom: 5px; }
.panel h2 { margin: 0; font-size: 1.08rem; letter-spacing: -.025em; }
.total-chip { padding: 7px 10px; border: 1px solid var(--line-subtle); border-radius: 999px; color: var(--text-secondary); background: var(--surface-raised); font-size: .72rem; font-weight: 750; white-space: nowrap; }
.status-list { display: grid; gap: 15px; }
.status-label { display: grid; grid-template-columns: 9px minmax(0, 1fr) auto; align-items: center; gap: 9px; margin-bottom: 7px; }
.status-label span { color: var(--text-secondary); font-size: .8rem; }
.status-label strong { font-size: .82rem; }
.status-dot { width: 9px; height: 9px; border-radius: 50%; }
.green { background: var(--success); }
.amber { background: var(--warning); }
.red { background: var(--danger); }
.blue { background: var(--blue); }
.progress-track { height: 7px; overflow: hidden; border-radius: 20px; background: var(--surface-muted); }
.progress-track span { display: block; height: 100%; min-width: 3px; border-radius: inherit; transition: width .25s ease; }
.empty-state { padding: 30px 8px; color: var(--text-muted); font-size: .86rem; text-align: center; }
.month-panel { display: flex; flex-direction: column; }
.month-count { display: flex; flex-direction: column; gap: 6px; margin: auto 0; padding: 28px 0; }
.month-count strong { color: var(--blue); font-size: clamp(2.7rem, 5vw, 4rem); letter-spacing: -.07em; line-height: 1; }
.month-count span { color: var(--text-secondary); font-size: .84rem; }
.month-foot { display: flex; align-items: center; gap: 9px; padding-top: 14px; border-top: 1px solid var(--line-subtle); color: var(--text-muted); font-size: .75rem; }
.month-mark { display: grid; width: 25px; height: 25px; place-items: center; border-radius: 50%; color: var(--success); background: var(--success-soft); font-weight: 850; }
.data-footnote { margin: 17px 2px 0; color: var(--text-muted); font-size: .75rem; line-height: 1.55; }
@media (max-width: 900px) { .metric-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); } .overview-grid { grid-template-columns: 1fr; } }
@media (max-width: 580px) { .platform-content { width: min(100% - 28px, 1400px); padding-top: 24px; } .platform-topbar { padding-inline: 14px; gap: 9px; } .platform-brand { gap: 7px; } .platform-brand-mark { width: 34px; height: 34px; } .brand-copy small { display: none; } .platform-nav a { padding: 8px; font-size: .76rem; } .topbar-actions { gap: 8px; } .role-chip { display: none; } .logout-button { min-height: 35px; padding-inline: 10px; font-size: .78rem; } .page-heading { align-items: flex-start; flex-direction: column; } .metric-card { padding: 15px; } .metric-top { align-items: flex-start; } }
</style>
```

<a id="source-file-115"></a>
### 115 resources/js/SuperAdmin/login.vue

```vue
<template>
  <div class="platform-login-page">
    <header class="platform-login-header">
      <router-link to="/super-admin/login" class="platform-brand">
        <span class="platform-brand-mark" aria-hidden="true">P</span>
        <span><strong>CarRent</strong><small>Platform control</small></span>
      </router-link>
      <ThemeToggle />
    </header>

    <main class="platform-login-main">
      <section class="platform-intro">
        <p class="eyebrow">PLATFORM ADMINISTRATION</p>
        <h1>One clear view of the rental platform.</h1>
        <p>Review system-wide rental activity and the accounts managing the service.</p>
        <router-link to="/admin/login">Go to rental admin sign in <span aria-hidden="true">→</span></router-link>
      </section>

      <section class="platform-login-card" aria-labelledby="platformLoginTitle">
        <p class="login-kicker">Restricted access</p>
        <h2 id="platformLoginTitle">Super admin sign in</h2>
        <p class="login-helper">Sign in with your private platform administrator account.</p>

        <form @submit.prevent="handleLogin">
          <label for="superAdminEmail">Email address</label>
          <input id="superAdminEmail" v-model="form.email" type="email" autocomplete="username" placeholder="you@example.com" required />

          <label for="superAdminPassword">Password</label>
          <input id="superAdminPassword" v-model="form.password" type="password" autocomplete="current-password" placeholder="Enter your password" required />

          <button type="submit" :disabled="loading">{{ loading ? 'Signing in…' : 'Open platform dashboard' }}</button>
        </form>

        <p v-if="error" class="login-error" role="alert">{{ error }}</p>
      </section>
    </main>
  </div>
</template>

<script setup>
import { reactive, ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'

const router = useRouter()
const form = reactive({ email: '', password: '' })
const loading = ref(false)
const error = ref('')

onMounted(() => {
  sessionStorage.removeItem('super_admin_token')
  sessionStorage.removeItem('super_admin')
})

const handleLogin = async () => {
  loading.value = true
  error.value = ''

  try {
    const { data } = await api.post('/super-admin/login', form)
    sessionStorage.setItem('super_admin_token', data.token)
    sessionStorage.setItem('super_admin', JSON.stringify(data.super_admin))
    await router.replace('/super-admin/dashboard')
  } catch (err) {
    error.value = err.response?.data?.message || 'Unable to sign in. Please try again.'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.platform-login-page { min-height: 100vh; color: var(--text-primary); background: var(--surface-page); }
.platform-login-header { display: flex; min-height: 76px; align-items: center; justify-content: space-between; padding: 12px clamp(20px, 5vw, 72px); border-bottom: 1px solid var(--line-subtle); background: var(--surface-card); }
.platform-brand { display: inline-flex; align-items: center; gap: 11px; color: var(--text-primary); text-decoration: none; }
.platform-brand > span:last-child { display: grid; gap: 2px; }
.platform-brand strong { font-size: 1rem; }
.platform-brand small { color: var(--text-muted); font-size: .7rem; }
.platform-brand-mark { display: grid; width: 42px; height: 42px; place-items: center; border-radius: 14px; color: #fff; background: linear-gradient(145deg, var(--blue), #78aaff); font-weight: 850; }
.platform-login-main { display: grid; width: min(100% - 40px, 1120px); min-height: calc(100vh - 76px); grid-template-columns: minmax(0, 1fr) minmax(320px, 430px); align-items: center; gap: clamp(36px, 8vw, 100px); margin: 0 auto; padding: 56px 0; }
.platform-intro { max-width: 620px; }
.eyebrow, .login-kicker { margin: 0 0 12px; color: var(--blue); font-size: .74rem; font-weight: 800; letter-spacing: .12em; }
.platform-intro h1 { margin: 0; font-size: clamp(2.5rem, 5vw, 4.4rem); font-weight: 800; letter-spacing: -.065em; line-height: 1.02; }
.platform-intro > p:not(.eyebrow) { max-width: 540px; margin: 22px 0; color: var(--text-secondary); font-size: 1.03rem; line-height: 1.75; }
.platform-intro > a { color: var(--blue); font-weight: 750; text-decoration: none; }
.platform-intro > a:hover { text-decoration: underline; }
.platform-login-card { padding: clamp(24px, 3vw, 34px); border: 1px solid var(--line-subtle); border-radius: 20px; background: var(--surface-card); box-shadow: var(--shadow-card); }
.login-kicker { margin-bottom: 10px; }
.platform-login-card h2 { margin: 0; font-size: 1.55rem; letter-spacing: -.04em; }
.login-helper { margin: 9px 0 24px; color: var(--text-secondary); font-size: .88rem; line-height: 1.6; }
.platform-login-card form { display: grid; gap: 9px; }
.platform-login-card label { margin-top: 5px; font-size: .82rem; font-weight: 700; }
.platform-login-card input { width: 100%; min-height: 46px; margin-bottom: 6px; padding: 0 13px; border: 1px solid var(--line-subtle); border-radius: 10px; color: var(--text-primary); background: var(--surface-raised); }
.platform-login-card button { min-height: 47px; margin-top: 8px; border: 0; border-radius: 10px; color: #fff; background: var(--blue); font-weight: 750; cursor: pointer; }
.platform-login-card button:hover { background: var(--blue-hover); }
.platform-login-card button:disabled { opacity: .65; cursor: wait; }
.login-error { margin: 14px 0 0; color: var(--danger); font-size: .86rem; }
@media (max-width: 760px) { .platform-login-main { width: min(100% - 32px, 560px); grid-template-columns: 1fr; gap: 34px; padding: 46px 0; } .platform-intro h1 { font-size: clamp(2.5rem, 12vw, 3.8rem); } }
</style>
```

<a id="source-file-116"></a>
### 116 resources/js/user-mobile-main.js

```javascript
import { createApp } from 'vue'
import App from './app.vue'
import router from './user-mobile-router.js'
import axios from 'axios'
import '../css/system-theme.css'
import '../css/user-mobile.css'
import { initializeTheme } from './composables/useTheme'

document.documentElement.classList.add('drivora-mobile-app')
initializeTheme()

axios.defaults.baseURL = import.meta.env.VITE_API_BASE_URL || '/api'
axios.defaults.withCredentials = true
axios.defaults.headers.common['X-Requested-With'] = 'XMLHttpRequest'

createApp(App).use(router).mount('#app')
```

<a id="source-file-117"></a>
### 117 resources/js/user-mobile-router.js

```javascript
import { createRouter, createWebHashHistory } from 'vue-router'
import UserLayout from './Layouts/UserLayout.vue'
import UserLogin from './User/login.vue'
import UserSignUp from './User/signup.vue'
import UserVehicles from './User/vehicles.vue'
import UserReceipts from './User/receipts.vue'

const router = createRouter({
  history: createWebHashHistory(),
  routes: [
    { path: '/', redirect: '/user' },
    {
      path: '/user',
      component: UserLayout,
      children: [
        { path: '', name: 'user.login', component: UserLogin },
        { path: 'signup', name: 'user.signup', component: UserSignUp },
        { path: 'vehicles', name: 'user.vehicles', component: UserVehicles },
        { path: 'receipts', name: 'user.receipts', component: UserReceipts },
      ],
    },
    { path: '/:pathMatch(.*)*', redirect: '/user' },
  ],
})

router.beforeEach((to) => {
  const protectedUserRoutes = ['user.vehicles', 'user.receipts']
  if (protectedUserRoutes.includes(to.name) && !sessionStorage.getItem('token')) {
    return '/user'
  }
})

export default router
```

<a id="source-file-118"></a>
### 118 resources/js/User/login.vue

```vue
<template>
  <div id="home" class="login-page">
    <header class="mobile-app-header">
      <span class="mobile-app-mark" aria-hidden="true">D</span>
      <span class="mobile-app-copy"><strong>Drivora</strong><small>Car rental bookings</small></span>
      <ThemeToggle />
    </header>

    <header class="landing-header">
      <router-link to="/user" class="landing-brand" aria-label="Rafakijay Car Rental home">
        <span class="landing-brand-mark" aria-hidden="true">R</span>
        <span class="landing-brand-copy">
          <strong>Rafakijay</strong>
          <small>Car rental management</small>
        </span>
      </router-link>

      <nav class="landing-nav" aria-label="Main navigation">
        <a href="#overview" @click.prevent="scrollToSection('overview')">Overview</a>
        <a href="#about" @click.prevent="scrollToSection('about')">About us</a>
        <a href="#services" @click.prevent="scrollToSection('services')">Services</a>
        <a href="#contact" @click.prevent="scrollToSection('contact')">Contact</a>
      </nav>

      <ThemeToggle />
    </header>

    <main class="landing-main">
      <section class="login-hero" aria-labelledby="heroTitle">
        <div class="hero-copy">
          <p class="eyebrow">A smoother way to rent</p>
          <h1 id="heroTitle">Your next drive<br /><span>starts here.</span></h1>
          <p class="hero-description">
            Find a vehicle, send a booking request, and keep track of each step in one simple place.
          </p>

          <div class="hero-actions">
            <a class="hero-primary" href="#login" @click.prevent="scrollToSection('login')">Sign in to get started</a>
            <a class="hero-secondary" href="#overview" @click.prevent="scrollToSection('overview')">Explore the system</a>
          </div>

          <div class="hero-highlights" aria-label="System highlights">
            <span><i aria-hidden="true"></i> Browse the fleet</span>
            <span><i aria-hidden="true"></i> Track your booking</span>
            <span><i aria-hidden="true"></i> QR pickup and return</span>
          </div>
        </div>

        <aside id="login" class="login-box" aria-labelledby="loginTitle">
          <p class="login-kicker">Welcome back</p>
          <h2 id="loginTitle">Log in to your account</h2>
          <p class="login-intro">Sign in to view vehicles and manage your bookings.</p>

          <form @submit.prevent="handleLogin">
            <label for="userBusiness">Rental business</label>
            <select id="userBusiness" v-model="form.client_slug" required :disabled="loadingClients">
              <option value="" disabled>{{ loadingClients ? 'Loading businesses…' : 'Choose your rental business' }}</option>
              <option v-for="client in clients" :key="client.slug" :value="client.slug">{{ client.name }}</option>
            </select>

            <label for="userEmail">Email address</label>
            <input
              id="userEmail"
              v-model="form.email"
              type="email"
              name="email"
              autocomplete="email"
              placeholder="you@example.com"
              required
            />

            <label for="userPassword">Password</label>
            <input
              id="userPassword"
              v-model="form.password"
              type="password"
              name="password"
              autocomplete="current-password"
              placeholder="Enter your password"
              required
            />

            <button type="submit" class="btn-link" :disabled="loading">
              {{ loading ? 'Logging in...' : 'Log in' }}
            </button>
          </form>

          <p v-if="errorMessage" class="error-message" role="alert">
            {{ errorMessage }}
          </p>
          <button
            v-if="errorMessage && !clients.length && !loadingClients"
            class="retry-businesses"
            type="button"
            @click="loadClients"
          >
            Try again
          </button>

          <p class="signup-text">
            New to Rafakijay?
            <router-link to="/user/signup">Create an account</router-link>
          </p>
        </aside>
      </section>

      <section id="overview" class="landing-section overview-section" aria-labelledby="overviewTitle">
        <div class="section-heading">
          <p class="eyebrow">System overview</p>
          <h2 id="overviewTitle">Your rental journey, all in one place</h2>
          <p>
            Rafakijay Car Rental brings vehicle browsing, booking requests, payment proof, and pickup or return verification together.
          </p>
        </div>

        <div class="overview-grid">
          <article class="overview-card">
            <span class="overview-number">01</span>
            <h3>Choose a vehicle</h3>
            <p>Browse the fleet and review each vehicle's daily rate before sending a request.</p>
          </article>
          <article class="overview-card">
            <span class="overview-number">02</span>
            <h3>Follow your booking</h3>
            <p>Check approval status, discount review, and booking details from your account.</p>
          </article>
          <article class="overview-card">
            <span class="overview-number">03</span>
            <h3>Verify pickup and return</h3>
            <p>Use your booking QR code with the admin to record vehicle pickup and return.</p>
          </article>
        </div>
      </section>

      <section id="about" class="landing-section about-section" aria-labelledby="aboutTitle">
        <div class="about-copy">
          <p class="eyebrow">About us</p>
          <h2 id="aboutTitle">Car rental with a clearer process</h2>
          <p>
            Rafakijay Car Rental is designed to make renting easier to manage from the first vehicle search through return. Customers can submit requests and follow their status, while staff review bookings and keep vehicle records organized.
          </p>
        </div>
        <div class="about-note">
          <span class="about-note-mark" aria-hidden="true">R</span>
          <p>Simple booking. Clear updates. A more organized rental experience.</p>
        </div>
      </section>

      <section id="services" class="landing-section services-section" aria-labelledby="servicesTitle">
        <div class="section-heading">
          <p class="eyebrow">Services</p>
          <h2 id="servicesTitle">Support for every step</h2>
        </div>

        <div class="service-grid">
          <article class="service-card">
            <span class="service-icon" aria-hidden="true">01</span>
            <h3>Vehicle browsing</h3>
            <p>Explore available cars and compare daily rates before you book.</p>
          </article>
          <article class="service-card">
            <span class="service-icon" aria-hidden="true">02</span>
            <h3>Booking requests</h3>
            <p>Submit your preferred schedule and payment proof for staff review.</p>
          </article>
          <article class="service-card">
            <span class="service-icon" aria-hidden="true">03</span>
            <h3>Pickup and return checks</h3>
            <p>Present your approved booking QR code for pickup and return verification.</p>
          </article>
        </div>
      </section>

      <section id="contact" class="landing-section contact-section" aria-labelledby="contactTitle">
        <div class="contact-copy">
          <p class="eyebrow">Contact us</p>
          <h2 id="contactTitle">We’re here to help</h2>
          <p>Reach out if you have a question about vehicles, booking requests, or your account.</p>
        </div>
        <div class="contact-details">
          <a href="mailto:support@rafakijay.com">
            <span>Email</span>
            <strong>support@rafakijay.com</strong>
          </a>
          <a href="tel:+639123456789">
            <span>Phone</span>
            <strong>+63 912 345 6789</strong>
          </a>
          <div>
            <span>Address</span>
            <strong>123 Main Street, Cebu City, Philippines</strong>
          </div>
        </div>
      </section>
    </main>

    <footer class="landing-footer">
      <span>© {{ new Date().getFullYear() }} Rafakijay Car Rental</span>
      <a href="#home">Back to top ↑</a>
    </footer>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'

const router = useRouter()

const loading = ref(false)
const errorMessage = ref('')
const loadingClients = ref(true)
const clients = ref([])

const scrollToSection = (id) => {
  document.getElementById(id)?.scrollIntoView({ behavior: 'smooth', block: 'start' })
}

const form = reactive({
  client_slug: sessionStorage.getItem('client_slug') || 'rafakijay',
  email: '',
  password: '',
})

const loadClients = async () => {
  loadingClients.value = true
  errorMessage.value = ''

  try {
    const response = await api.get('/clients')
    clients.value = response.data.clients || []
    if (!clients.value.some((client) => client.slug === form.client_slug)) {
      form.client_slug = clients.value[0]?.slug || ''
    }
  } catch (err) {
    errorMessage.value = !err.response
      ? 'Could not connect to Drivora. Check your internet connection and try again. The free server may take a little time to wake.'
      : err.response.status >= 500
        ? 'The server could not load rental businesses. Check that its database is running, then try again.'
        : 'Could not load rental businesses. Please try again.'
  } finally {
    loadingClients.value = false
  }
}

onMounted(loadClients)

const handleLogin = async () => {
  loading.value = true
  errorMessage.value = ''

  try {
    const response = await api.post('/login', form)
    const token = response.data.token
    const user = response.data.user

    sessionStorage.setItem('client_slug', response.data.client.slug)
    sessionStorage.setItem('client', JSON.stringify(response.data.client))
    sessionStorage.setItem('token', token)
    sessionStorage.setItem('user', JSON.stringify(user))

    router.push('/user/vehicles')
  } catch (err) {
    console.error(err)
    errorMessage.value = err.response?.data?.message || 'Invalid email or password.'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.mobile-app-header {
  display: none;
}

.login-page {
  min-height: 100vh;
  color: var(--text-primary);
  background: var(--surface-page);
}

.landing-header {
  position: sticky;
  top: 0;
  z-index: 20;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  min-height: 76px;
  padding: 12px clamp(20px, 5vw, 72px);
  border-bottom: 1px solid var(--line-subtle);
  background: var(--surface-card);
  background: color-mix(in srgb, var(--surface-card) 94%, transparent);
  backdrop-filter: blur(16px);
}

.landing-brand {
  display: inline-flex;
  align-items: center;
  gap: 11px;
  flex: 0 0 auto;
  color: var(--text-primary);
  text-decoration: none;
}

.landing-brand-mark,
.about-note-mark {
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 14px;
  color: #fff;
  background: linear-gradient(145deg, var(--blue), #78aaff);
  font-weight: 800;
  box-shadow: 0 8px 18px rgba(37, 99, 235, 0.2);
}

.landing-brand-copy {
  display: grid;
  gap: 2px;
}

.landing-brand-copy strong {
  font-size: 1rem;
  letter-spacing: -0.02em;
}

.landing-brand-copy small {
  color: var(--text-muted);
  font-size: 0.68rem;
}

.landing-nav {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: clamp(8px, 2vw, 26px);
}

.landing-nav a {
  padding: 9px 3px;
  color: var(--text-secondary);
  font-size: 0.86rem;
  font-weight: 650;
  text-decoration: none;
  transition: color 160ms ease;
}

.landing-nav a:hover {
  color: var(--blue);
}

.landing-main {
  width: min(100% - 40px, 1180px);
  margin: 0 auto;
}

.login-hero {
  display: grid;
  grid-template-columns: minmax(0, 1.2fr) minmax(320px, 0.8fr);
  align-items: center;
  gap: clamp(36px, 8vw, 100px);
  min-height: min(720px, calc(100vh - 76px));
  padding: 64px 0 76px;
}

.hero-copy {
  max-width: 650px;
}

.eyebrow {
  margin: 0 0 14px;
  color: var(--blue);
  font-size: 0.74rem;
  font-weight: 800;
  letter-spacing: 0.13em;
  text-transform: uppercase;
}

.hero-copy h1 {
  margin: 0;
  color: var(--text-primary);
  font-size: clamp(2.7rem, 6vw, 5.2rem);
  font-weight: 800;
  letter-spacing: -0.07em;
  line-height: 0.98;
}

.hero-copy h1 span {
  color: var(--blue);
}

.hero-description {
  max-width: 530px;
  margin: 24px 0 0;
  color: var(--text-secondary);
  font-size: clamp(1rem, 1.7vw, 1.14rem);
  line-height: 1.75;
}

.hero-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  margin-top: 28px;
}

.hero-primary,
.hero-secondary {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-height: 46px;
  padding: 0 18px;
  border: 1px solid transparent;
  border-radius: 11px;
  font-size: 0.88rem;
  font-weight: 750;
  text-decoration: none;
  transition: transform 160ms ease, background-color 160ms ease, border-color 160ms ease;
}

.hero-primary {
  color: #fff;
  background: var(--blue);
  box-shadow: 0 10px 22px rgba(37, 99, 235, 0.2);
}

.hero-primary:hover {
  color: #fff;
  background: var(--blue-hover);
  transform: translateY(-1px);
}

.hero-secondary {
  color: var(--blue-ink);
  border-color: var(--blue-border);
  background: var(--blue-soft);
}

.hero-secondary:hover {
  color: var(--blue-ink);
  border-color: var(--blue);
  transform: translateY(-1px);
}

.hero-highlights {
  display: flex;
  flex-wrap: wrap;
  gap: 10px 20px;
  margin-top: 34px;
  color: var(--text-secondary);
  font-size: 0.78rem;
  font-weight: 650;
}

.hero-highlights span {
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.hero-highlights i {
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: var(--blue);
  box-shadow: 0 0 0 4px var(--blue-soft);
}

.login-box {
  width: 100%;
  padding: clamp(24px, 3vw, 34px);
}

.login-kicker {
  margin: 0 0 8px;
  color: var(--blue);
  font-size: 0.75rem;
  font-weight: 800;
  letter-spacing: 0.1em;
  text-transform: uppercase;
}

.login-box h2 {
  margin: 0;
  color: var(--text-primary);
  font-size: 1.55rem;
  letter-spacing: -0.04em;
}

.login-intro {
  margin: 9px 0 24px;
  color: var(--text-secondary);
  font-size: 0.88rem;
  line-height: 1.6;
}

.login-box form {
  display: grid;
  gap: 9px;
}

.login-box label {
  margin-top: 5px;
  color: var(--text-primary);
  font-size: 0.82rem;
  font-weight: 700;
}

.login-box input,
.login-box select {
  width: 100%;
  min-height: 46px;
  margin: 0 0 6px;
  padding: 0 13px;
  border: 1px solid var(--line-subtle);
  border-radius: 10px;
  color: var(--text-primary);
  background: var(--surface-raised);
}

.login-box .btn-link {
  width: 100%;
  min-height: 46px;
  margin-top: 8px;
  font-size: 0.9rem;
}

.signup-text {
  margin: 19px 0 0;
  color: var(--text-secondary);
  font-size: 0.82rem;
  text-align: center;
}

.signup-text a {
  margin-left: 4px;
  color: var(--blue);
  font-weight: 750;
  text-decoration: none;
}

.signup-text a:hover {
  text-decoration: underline;
}

.landing-section {
  padding: 78px 0;
  border-top: 1px solid var(--line-subtle);
  scroll-margin-top: 90px;
}

.section-heading {
  max-width: 680px;
  margin: 0 auto 32px;
  text-align: center;
}

.section-heading h2,
.about-copy h2,
.contact-copy h2 {
  margin: 0;
  color: var(--text-primary);
  font-size: clamp(1.8rem, 4vw, 2.65rem);
  letter-spacing: -0.055em;
  line-height: 1.12;
}

.section-heading > p:last-child,
.about-copy > p:last-child,
.contact-copy > p:last-child {
  margin: 14px 0 0;
  color: var(--text-secondary);
  font-size: 0.96rem;
  line-height: 1.75;
}

.overview-grid,
.service-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 16px;
}

.overview-card,
.service-card {
  min-height: 210px;
  padding: 24px;
  border: 1px solid var(--line-subtle);
  border-radius: 16px;
  background: var(--surface-card);
  box-shadow: var(--shadow-card);
}

.overview-number,
.service-icon {
  display: inline-grid;
  place-items: center;
  width: 38px;
  height: 38px;
  border-radius: 12px;
  color: var(--blue-ink);
  background: var(--blue-soft);
  font-size: 0.72rem;
  font-weight: 800;
}

.overview-card h3,
.service-card h3 {
  margin: 20px 0 8px;
  color: var(--text-primary);
  font-size: 1.05rem;
}

.overview-card p,
.service-card p {
  margin: 0;
  color: var(--text-secondary);
  font-size: 0.88rem;
  line-height: 1.7;
}

.about-section {
  display: grid;
  grid-template-columns: minmax(0, 1fr) minmax(260px, 0.72fr);
  align-items: center;
  gap: clamp(30px, 7vw, 90px);
}

.about-copy {
  max-width: 690px;
}

.about-note {
  display: flex;
  align-items: center;
  gap: 18px;
  padding: 25px;
  border: 1px solid var(--blue-border);
  border-radius: 18px;
  background: var(--blue-soft);
}

.about-note-mark {
  flex: 0 0 auto;
}

.about-note p {
  margin: 0;
  color: var(--blue-ink);
  font-size: 1rem;
  font-weight: 700;
  line-height: 1.55;
}

.contact-section {
  display: grid;
  grid-template-columns: 0.85fr 1.15fr;
  gap: 40px;
  align-items: start;
}

.contact-details {
  display: grid;
  gap: 10px;
}

.contact-details a,
.contact-details > div {
  display: grid;
  gap: 5px;
  padding: 17px 19px;
  border: 1px solid var(--line-subtle);
  border-radius: 13px;
  color: var(--text-primary);
  background: var(--surface-card);
  text-decoration: none;
  transition: border-color 160ms ease, transform 160ms ease;
}

.contact-details a:hover {
  border-color: var(--blue-border);
  transform: translateX(2px);
}

.contact-details span {
  color: var(--text-muted);
  font-size: 0.73rem;
  font-weight: 750;
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

.contact-details strong {
  color: var(--text-primary);
  font-size: 0.9rem;
  font-weight: 650;
  overflow-wrap: anywhere;
}

.landing-footer {
  display: flex;
  justify-content: space-between;
  gap: 18px;
  padding: 22px clamp(20px, 5vw, 72px);
  border-top: 1px solid var(--line-subtle);
  color: var(--text-muted);
  font-size: 0.8rem;
}

.landing-footer a {
  color: var(--blue);
  font-weight: 700;
  text-decoration: none;
}

@media (max-width: 900px) {
  .landing-header {
    gap: 14px;
    padding-inline: 20px;
  }

  .landing-nav {
    gap: 13px;
  }

  .landing-nav a {
    font-size: 0.78rem;
  }

  .login-hero {
    grid-template-columns: minmax(0, 1fr) minmax(290px, 0.8fr);
    gap: 36px;
  }
}

@media (max-width: 700px) {
  .landing-header {
    display: grid;
    grid-template-columns: 1fr auto;
    min-height: auto;
    padding: 11px 16px 0;
  }

  .landing-header > .theme-toggle {
    grid-column: 2;
    grid-row: 1;
  }

  .landing-nav {
    grid-column: 1 / -1;
    grid-row: 2;
    justify-content: flex-start;
    gap: 20px;
    overflow-x: auto;
    padding: 8px 0 10px;
    white-space: nowrap;
  }

  .landing-main {
    width: min(100% - 32px, 560px);
  }

  .login-hero {
    grid-template-columns: 1fr;
    gap: 35px;
    min-height: 0;
    padding: 52px 0 56px;
  }

  .hero-copy h1 {
    font-size: clamp(2.7rem, 13vw, 4.1rem);
  }

  .hero-highlights {
    gap: 12px 16px;
  }

  .landing-section {
    padding: 58px 0;
  }

  .overview-grid,
  .service-grid,
  .about-section,
  .contact-section {
    grid-template-columns: 1fr;
  }

  .overview-card,
  .service-card {
    min-height: auto;
  }
}

@media (prefers-reduced-motion: reduce) {
  .hero-primary,
  .hero-secondary,
  .contact-details a {
    transition: none;
  }
}
</style>
```

<a id="source-file-119"></a>
### 119 resources/js/User/receipts.vue

```vue
<template>
  <div class="receipts-page">
    <div class="background"></div>

    <main class="main-content">
      <section class="receipts-container">

        <div v-if="receipts.length > 0" id="receiptsList">
          <div
            v-for="receipt in receipts"
            :key="receipt.id"
            class="receipt-card"
          >
            <h3>Receipt No: R-{{ String(receipt.id).padStart(5, '0') }}</h3>

            <div class="receipt-details">
              <h4>Booking Information</h4>

              <p><strong>Date:</strong> {{ receipt.date }}</p>
              <p><strong>Time:</strong> {{ receipt.time }}</p>
              <p><strong>Rental length:</strong> {{ receipt.days }} {{ receipt.days === 1 ? 'day' : 'days' }}</p>
              <p><strong>Return:</strong> {{ receipt.returnDate }} · {{ receipt.returnTime }}</p>

              <p>
                <strong>Status:</strong>
                <span
                  class="status-badge"
                  :class="`status-${receipt.status}`"
                >
                  {{ receipt.status }}
                </span>
              </p>

              <p v-if="receipt.discountType">
                <strong>Discount:</strong>
                {{ discountLabel(receipt.discountType) }}
                <span class="discount-state">({{ receipt.discountStatus }})</span>
              </p>
              <p v-if="receipt.discountType && receipt.discountStatus === 'verified'">
                <strong>Daily rate after discount:</strong>
                ₱{{ formatRate(receipt.rate - receipt.discountAmount) }} / day
                <span class="discount-detail">
                  ({{ receipt.discountPercent }}% off; ₱{{ formatRate(receipt.discountAmount) }} per day)
                </span>
              </p>
              <p v-else-if="receipt.discountType && receipt.discountStatus === 'pending'" class="discount-detail">
                Estimated reduction: ₱{{ formatRate(receipt.estimatedDiscountPerDay) }} per day. Show your valid ID at pickup; the discount is applied after admin verification.
              </p>
              <p v-else-if="receipt.discountType && receipt.discountStatus === 'rejected'" class="discount-detail">
                The discount request was not approved; the regular daily rate applies.
              </p>

              <hr />

              <h4>Pickup Location</h4>
              <p><strong>Address:</strong> {{ receipt.pickupAddress || 'Contact the rental business for pickup details.' }}</p>
              <p v-if="receipt.pickupPhone"><strong>Phone:</strong> {{ receipt.pickupPhone }}</p>
              <p v-if="receipt.pickupInstructions">{{ receipt.pickupInstructions }}</p>

              <hr />

              <h4>Vehicle Details</h4>
              <p><strong>Car:</strong> {{ receipt.vehicle }}</p>
              <p><strong>Rate:</strong> ₱{{ formatRate(receipt.rate) }} / day</p>
              <p><strong>{{ receipt.discountStatus === 'verified' ? 'Total after verified discount:' : 'Estimated rental total:' }}</strong> ₱{{ formatRate(receipt.finalAmount) }}</p>
              <p v-if="receipt.discountType && receipt.discountStatus === 'pending'" class="discount-detail">Total may change after the rental admin checks your ID.</p>

              <button
                v-if="receipt.qrPayload && !receipt.returnedAt"
                type="button"
                class="qr-button"
                @click="openQr(receipt)"
              >
                {{ receipt.qrVerifiedAt ? 'Show return QR' : 'Show pickup QR' }}
              </button>
              <p v-if="receipt.qrVerifiedAt" class="qr-verified">
                Pickup verified by admin: {{ formatTimestamp(receipt.qrVerifiedAt) }}
              </p>
              <p v-if="receipt.returnedAt" class="qr-verified">
                Vehicle return recorded: {{ formatTimestamp(receipt.returnedAt) }}
              </p>

              <hr />

              <h4>Payment Receipt</h4>
              <div>
                <span v-if="receipt.proof_file">
                  <a
                    href="#"
                    @click.prevent="openImageModal(receipt.proof_url)"
                  >
                    {{ receipt.proof_file }}
                  </a>
                </span>
                <span v-else>N/A</span>
              </div>

            </div>
          </div>
        </div>

        <p v-else class="no-receipts">No receipts found.</p>

      </section>
    </main>

    <!-- IMAGE MODAL -->
    <div
      v-if="showImageModal"
      class="image-modal"
      @click.self="closeImageModal"
    >
      <div class="image-modal-content">
        <span class="close-btn" @click="closeImageModal">&times;</span>
        <img :src="modalImageUrl" alt="Receipt Image" />
      </div>
    </div>

    <div v-if="showQrModal" class="qr-modal" @click.self="closeQr">
      <section class="qr-modal-content" role="dialog" aria-modal="true" aria-labelledby="qrTitle">
        <button type="button" class="close-btn" aria-label="Close QR code" @click="closeQr">&times;</button>
        <h3 id="qrTitle">{{ selectedQrReceipt?.qrVerifiedAt ? 'Return verification' : 'Pickup verification' }}</h3>
        <p>{{ selectedQrReceipt?.qrVerifiedAt
          ? 'Show this code to the admin when you return the vehicle.'
          : 'Show this code to the admin when you collect the approved vehicle.' }}</p>
        <img v-if="qrImageUrl" :src="qrImageUrl" alt="Booking verification QR code" class="booking-qr" />
        <p v-else-if="qrError" class="qr-error">{{ qrError }}</p>
        <p v-else>Preparing your QR code…</p>
        <p v-if="selectedQrReceipt" class="qr-booking-number">
          Booking R-{{ String(selectedQrReceipt.id).padStart(5, '0') }}
        </p>
      </section>
    </div>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'
import { ref, onMounted, onBeforeUnmount } from 'vue'
import api from '@/api'
import QRCode from 'qrcode'

const router = useRouter()
const receipts = ref([])
const showImageModal = ref(false)
const modalImageUrl = ref('')
const showQrModal = ref(false)
const selectedQrReceipt = ref(null)
const qrImageUrl = ref('')
const qrError = ref('')
let receiptsPollTimer = null

const formatRate = (value) => {
  return Number(value || 0).toLocaleString(undefined, {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2,
  })
}

const formatTimestamp = (value) => new Date(value).toLocaleString()

const openImageModal = (url) => {
  modalImageUrl.value = url
  showImageModal.value = true
}

const closeImageModal = () => {
  modalImageUrl.value = ''
  showImageModal.value = false
}

const discountLabel = (type) => ({
  senior: 'Senior citizen',
  pwd: 'PWD',
}[type] || 'Discount')

const openQr = async (receipt) => {
  selectedQrReceipt.value = receipt
  qrImageUrl.value = ''
  qrError.value = ''
  showQrModal.value = true

  try {
    qrImageUrl.value = await QRCode.toDataURL(receipt.qrPayload, {
      width: 260,
      margin: 2,
      errorCorrectionLevel: 'M',
    })
  } catch (error) {
    qrError.value = 'Could not create the pickup QR. Please refresh your bookings and try again.'
  }
}

const closeQr = () => {
  showQrModal.value = false
  selectedQrReceipt.value = null
  qrImageUrl.value = ''
  qrError.value = ''
}

const fetchReceipts = async () => {
  try {
    const user = JSON.parse(sessionStorage.getItem('user'))
    const token = sessionStorage.getItem('token')

    if (!user || !token) {
      receipts.value = []
      return
    }

    const response = await api.get('/user/rentals', {
      headers: {
        Authorization: `Bearer ${token}`
      }
    })

    if (response.data?.success) {
      receipts.value = response.data.rentals.map((rental) => {
        const dateObj = rental.rental_start
          ? new Date(rental.rental_start)
          : null
        const endObj = rental.rental_end ? new Date(rental.rental_end) : null

        return {
          id: rental.id,
          vehicle: rental.vehicle,
          rate: rental.rate,
          days: Number(rental.days || 1),
          totalAmount: Number(rental.total_amount || 0),
          finalAmount: Number(rental.final_amount ?? rental.total_amount ?? 0),
          pickupAddress: rental.pickup_address,
          pickupPhone: rental.pickup_phone,
          pickupInstructions: rental.pickup_instructions,
          status: rental.status,
          discountType: rental.discount_type,
          discountStatus: rental.discount_status,
          discountPercent: rental.discount_percent,
          discountAmount: Number(rental.discount_amount || 0),
          estimatedDiscountPerDay: Number(rental.estimated_discount_per_day || 0),
          qrPayload: rental.qr_payload,
          qrVerifiedAt: rental.qr_verified_at,
          returnedAt: rental.returned_at,
          proof_file: rental.proof_file,
          proof_url: rental.proof_url,
          date: dateObj ? dateObj.toLocaleDateString() : 'N/A',
          time: dateObj
            ? dateObj.toLocaleTimeString([], {
                hour: '2-digit',
                minute: '2-digit',
              })
            : 'N/A',
          returnDate: endObj ? endObj.toLocaleDateString() : 'N/A',
          returnTime: endObj
            ? endObj.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
            : 'N/A',
        }
      })
    } else {
      receipts.value = []
    }
  } catch (error) {
    console.error('Failed to fetch receipts:', error.response?.data || error)

    if (error.response?.status === 401) {
      sessionStorage.clear()
      alert('Session expired. Please login again.')
      router.push('/user')
    }

    receipts.value = []
  }
}

onMounted(() => {
  fetchReceipts()
  receiptsPollTimer = window.setInterval(() => {
    if (document.visibilityState === 'visible') fetchReceipts()
  }, 15000)
})

onBeforeUnmount(() => {
  window.clearInterval(receiptsPollTimer)
})
</script>

<style scoped>
.receipts-page {
  box-sizing: border-box;
  position: fixed;
  top: 80px;
  left: 317px;
  width: calc(100vw - 317px);
  height: calc(100vh - 80px);
  padding: 30px;
  background: black;
  overflow-y: auto;
  overflow-x: hidden;
}

.background {
  background: inherit;
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 0;
  opacity: 0.3;
  filter: brightness(60%);
}

.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  padding: 40px;
  position: relative;
  overflow-y: auto;
  min-height: 100vh;
  z-index: 1;
}

.receipts-container {
  display: flex;
  flex-direction: column;
  gap: 200px;
}

.receipt-card {
  background: rgba(255, 255, 255, 0.1);
  border: 1px solid rgba(255, 255, 255, 0.2);
  padding: 25px;
  border-radius: 15px;
  backdrop-filter: blur(6px);
  box-shadow: 0 0 12px rgba(0, 0, 0, 0.5);
  transition: 0.3s;
}

.receipt-card:hover {
  transform: scale(1.015);
}

.receipt-card h3 {
  margin-bottom: 15px;
  font-size: 1.3rem;
  color: #ffd700;
}

.receipt-details {
  color: #fff;
}

.receipt-details h4 {
  margin: 10px 0 8px;
}

.receipt-details p {
  margin: 6px 0;
}

.receipt-details hr {
  border: none;
  border-top: 1px solid rgba(255,255,255,0.2);
  margin: 14px 0;
}

.no-receipts {
  text-align: center;
  opacity: 0.7;
  color: #fff;
}

.discount-state {
  margin-left: 4px;
  color: #ddd;
  text-transform: capitalize;
}

.discount-detail {
  color: #d8d8d8;
  font-size: 0.9rem;
}

.qr-button {
  display: inline-flex;
  margin-top: 12px;
  padding: 10px 14px;
  border: 0;
  border-radius: 8px;
  background: #ffd700;
  color: #171717;
  font-weight: 700;
  cursor: pointer;
}

.qr-button:hover {
  background: #ffe34d;
}

.qr-verified {
  margin-top: 12px;
  color: #86efac;
  font-weight: 600;
}

.status-badge {
  display: inline-block;
  padding: 6px 12px;
  border-radius: 999px;
  font-size: 12px;
  font-weight: 600;
}

.status-pending {
  background: #fff3cd;
  color: #856404;
}

.status-approved {
  background: #d4edda;
  color: #155724;
}

.status-denied {
  background: #f8d7da;
  color: #721c24;
}

.image-modal {
  position: fixed;
  inset: 0;
  background: rgba(0,0,0,0.7);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 9999;
}

.image-modal-content {
  position: relative;
  max-width: 500px;
  width: 90%;
}

.image-modal-content img {
  width: 100%;
  border-radius: 12px;
}

.close-btn {
  position: absolute;
  top: -10px;
  right: -10px;
  font-size: 28px;
  color: #fff;
  cursor: pointer;
}

.qr-modal {
  position: fixed;
  inset: 0;
  z-index: 10000;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
  background: rgba(0, 0, 0, 0.78);
}

.qr-modal-content {
  position: relative;
  width: min(100%, 390px);
  padding: 28px 22px 22px;
  border: 1px solid rgba(255, 215, 0, 0.22);
  border-radius: 16px;
  background: #1a1a1a;
  color: #fff;
  text-align: center;
  box-shadow: 0 18px 48px rgba(0, 0, 0, 0.55);
}

.qr-modal-content h3 {
  margin: 0 30px 8px;
  color: #ffd700;
}

.qr-modal-content p {
  line-height: 1.5;
}

.booking-qr {
  display: block;
  width: 260px;
  max-width: 100%;
  margin: 18px auto;
  padding: 10px;
  border-radius: 12px;
  background: #fff;
}

.qr-booking-number {
  color: #c9c9c9;
  font-size: 0.9rem;
}

.qr-error {
  color: #ffb3b3;
}
</style>
```

<a id="source-file-120"></a>
### 120 resources/js/User/signup.vue

```vue
<template>
  <div class="signup-page">
    <header class="signup-header">
      <router-link to="/user" class="signup-brand">
        <span class="signup-brand-mark" aria-hidden="true">R</span>
        <span><strong>Rafakijay</strong><small>Car rental management</small></span>
      </router-link>

      <nav aria-label="Account navigation">
        <ul>
          <li>
            <router-link to="/user">LOGIN</router-link>
          </li>
          <li>
            <router-link to="/user/signup" class="active">SIGN UP</router-link>
          </li>
        </ul>
      </nav>
      <ThemeToggle />
    </header>

    <main>
      <div class="left-section">
        <h2 class="logo-signup">
          RAFAKIJAY CAR RENTAL <br />
          MANAGEMENT SYSTEM
        </h2>

        <p class="tagline-signup">Join us today for hassle-free rentals!</p>

        <div class="signup-box">
          <h3>Create your account</h3>

          <form @submit.prevent="handleSignup">
            <select v-model="form.client_slug" aria-label="Rental business" required :disabled="loadingClients">
              <option value="" disabled>{{ loadingClients ? 'Loading businesses…' : 'Choose your rental business' }}</option>
              <option v-for="client in clients" :key="client.slug" :value="client.slug">{{ client.name }}</option>
            </select>
            <input v-model="form.name" type="text" placeholder="Full Name" required />
            <input v-model="form.email" type="email" placeholder="Email" required />
            <input v-model="form.contact" type="text" placeholder="Phone Number" required />
            <input v-model="form.license" type="text" placeholder="License No." required />
            <input v-model="form.address" type="text" placeholder="Address" required />
            <input v-model="form.password" type="password" placeholder="Password" required />
            <input
              v-model="form.password_confirmation"
              type="password"
              placeholder="Confirm Password"
              required
            />

            <div class="terms-consent">
              <input id="accepted-terms" v-model="form.accepted_terms" type="checkbox" required />
              <div>
                <label for="accepted-terms">I have read and agree to the</label>
                <button class="terms-link" type="button" @click="showTermsModal = true">Terms and Conditions</button>
              </div>
            </div>

            <button type="submit" :disabled="loading">
              {{ loading ? 'Signing Up...' : 'Sign Up' }}
            </button>
          </form>

          <p v-if="errorMessage" class="error-message">{{ errorMessage }}</p>
          <button
            v-if="errorMessage && !clients.length && !loadingClients"
            class="retry-businesses"
            type="button"
            @click="loadClients"
          >
            Try again
          </button>
        </div>
      </div>
    </main>

    <div v-if="showTermsModal" class="terms-modal" @click.self="showTermsModal = false">
      <section class="terms-panel" role="dialog" aria-modal="true" aria-labelledby="terms-title">
        <button class="terms-close" type="button" aria-label="Close terms" @click="showTermsModal = false">&times;</button>
        <p class="terms-kicker">RAFAKIJAY CAR RENTAL MANAGEMENT SYSTEM</p>
        <h2 id="terms-title">Terms and Conditions</h2>
        <p class="terms-intro">Please review these conditions before creating an account or requesting a vehicle.</p>

        <div class="terms-body">
          <section>
            <h3>1. Account information</h3>
            <p>Provide accurate name, email, phone, address, driver’s license, and account details. Keep your password private and use your account only for your own rental requests.</p>
          </section>
          <section>
            <h3>2. Booking requests and availability</h3>
            <p>A booking request records your chosen pickup date and time. A request is not confirmed until an administrator approves it. The availability calendar shows dates already booked and scheduled maintenance; dates can change until your booking is approved.</p>
            <p>The system records a pickup date and time, but does not collect a return date. The rental period and return arrangements must be confirmed with the administrator. Rates shown are daily rates.</p>
          </section>
          <section>
            <h3>3. Payment proof</h3>
            <p>Attach clear, genuine payment proof when submitting a booking. The administrator reviews it with your request. Submitting proof does not itself confirm a booking or constitute an online payment through this system.</p>
          </section>
          <section>
            <h3>4. Vehicle maintenance and booking changes</h3>
            <p>A vehicle may be unavailable on dates set aside for maintenance. If maintenance conflicts with a pending or approved booking, the administrator may contact you to agree on another date, an available replacement vehicle, or cancellation. Any payment adjustment or refund must be discussed directly with the administrator; the system does not process refunds.</p>
          </section>
          <section>
            <h3>5. Pickup and return verification</h3>
            <p>For an approved booking, show its booking QR code to the administrator at pickup and again at return. The administrator records each handover by scanning the code.</p>
          </section>
          <section>
            <h3>6. Senior and PWD discounts</h3>
            <p>Discount requests are optional and remain pending until the administrator checks the applicable valid ID at pickup. A discount is applied only after verification.</p>
          </section>
          <section>
            <h3>7. Safe and lawful use</h3>
            <p>Use the vehicle lawfully and carefully, follow the administrator’s pickup and return instructions, and promptly tell the administrator about a delay, damage, or safety concern.</p>
          </section>
          <section>
            <h3>8. Personal information</h3>
            <p>The system stores the account details and booking or payment-proof information you submit so the rental team can manage your account and requests. Submit only information needed for these purposes and contact the administrator if you need help with your records.</p>
          </section>
        </div>

        <div class="terms-actions">
          <button class="terms-accept" type="button" @click="showTermsModal = false">Close</button>
        </div>
      </section>
    </div>

    <div v-if="showSuccessModal" class="modal">
      <div class="modal-content">
        <h3>Success</h3>
        <p>Account created successfully.</p>
        <button @click="goToLogin">OK</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'
import ThemeToggle from '@/components/ThemeToggle.vue'

const router = useRouter()

const showSuccessModal = ref(false)
const showTermsModal = ref(false)
const loading = ref(false)
const errorMessage = ref('')
const loadingClients = ref(true)
const clients = ref([])

const form = reactive({
  client_slug: sessionStorage.getItem('client_slug') || 'rafakijay',
  name: '',
  email: '',
  contact: '',
  license: '',
  address: '',
  password: '',
  password_confirmation: '',
  accepted_terms: false,
})

const loadClients = async () => {
  loadingClients.value = true
  errorMessage.value = ''

  try {
    const response = await api.get('/clients')
    clients.value = response.data.clients || []
    if (!clients.value.some((client) => client.slug === form.client_slug)) {
      form.client_slug = clients.value[0]?.slug || ''
    }
  } catch (err) {
    errorMessage.value = !err.response
      ? 'Could not connect to Drivora. Check your internet connection and try again. The free server may take a little time to wake.'
      : err.response.status >= 500
        ? 'The server could not load rental businesses. Check that its database is running, then try again.'
        : 'Could not load rental businesses. Please try again.'
  } finally {
    loadingClients.value = false
  }
}

onMounted(loadClients)

const resetForm = () => {
  form.name = ''
  form.email = ''
  form.contact = ''
  form.license = ''
  form.address = ''
  form.password = ''
  form.password_confirmation = ''
  form.accepted_terms = false
}

const handleSignup = async () => {
  if (!form.accepted_terms) {
    errorMessage.value = 'Please accept the Terms and Conditions to create an account.'
    return
  }

  loading.value = true
  errorMessage.value = ''

  try {
    const payload = { ...form }
    const response = await api.post('/signup', payload)

    if (response.data?.success) {
      sessionStorage.setItem('client_slug', form.client_slug)
      const profileData = {
        name: form.name,
        email: form.email,
        contact: form.contact,
        license: form.license,
        address: form.address,
      }

      localStorage.setItem('profileInfo', JSON.stringify(profileData))

      showSuccessModal.value = true
      resetForm()
    } else {
      errorMessage.value = 'Signup failed.'
    }
  } catch (err) {
    const errors = err.response?.data?.errors

    if (errors) {
      errorMessage.value = Object.values(errors)[0][0]
    } else {
      errorMessage.value =
        err.response?.data?.message || 'Unable to create account.'
    }
  } finally {
    loading.value = false
  }
}

const goToLogin = () => {
  showSuccessModal.value = false
  router.push('/user')
}
</script>

<style scoped>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

.signup-page {
  min-height: 100vh;
  width: 100%;
  color: #fff;
  position: relative;
  background-repeat: no-repeat;
  background-position: center;
  background-size: cover;
}

header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: flex-end;
  align-items: center;
  padding: 30px 80px;
}

nav ul {
  list-style: none;
  display: flex;
  gap: 30px;
}

nav ul li a {
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  letter-spacing: 1px;
  transition: 0.3s;
}

nav ul li a:hover,
nav ul li a.active {
  color: #f1c40f;
}

main {
  position: relative;
  z-index: 2;
  min-height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  text-align: center;
  padding: 0 20px;
}

.left-section {
  width: 100%;
  max-width: 500px;
}

.logo-signup {
  font-size: 32px;
  font-weight: 800;
  font-style: italic;
  line-height: 1.2;
  color: #fff;
  margin-bottom: 15px;
  text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
}

.tagline-signup {
  font-weight: 300;
  font-size: 18px;
  margin-bottom: 30px;
}

.signup-box {
  background: rgba(255,255,255,0.15);
  padding: 30px;
  border-radius: 15px;
  backdrop-filter: blur(7px);
  max-width: 400px;
  width: 100%;
  margin: 0 auto;
}

.signup-box h3 {
  margin-bottom: 15px;
  font-weight: 600;
  color: #fff;
}

.signup-box input {
  width: 100%;
  padding: 10px;
  margin: 8px 0;
  border: none;
  border-radius: 6px;
  outline: none;
  background-color: rgba(255,255,255,0.25);
  color: #fff;
}

.signup-box input::placeholder {
  color: #eee;
}

.signup-box button {
  width: 100%;
  padding: 10px;
  background-color: rgba(255,255,255,0.7);
  color: #000;
  font-weight: 600;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}

.signup-box button:hover {
  background-color: #fff;
}

.signup-box button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.error-message {
  margin-top: 12px;
  color: #ffb3b3;
  font-size: 14px;
  text-align: center;
}

.modal {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0,0,0,0.6);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 9999;
}

.modal-content {
  background: #fff;
  padding: 25px;
  border-radius: 10px;
  text-align: center;
  width: 300px;
  color: #111;
}

.modal-content button {
  margin-top: 15px;
  padding: 8px 20px;
  cursor: pointer;
  border: none;
  border-radius: 6px;
  background: #f1c40f;
  font-weight: 600;
}
</style>

<style scoped>
.signup-page {
  min-height: 100vh;
  color: var(--text-primary);
  background: var(--surface-page);
}

.signup-page .signup-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 18px;
  min-height: 76px;
  padding: 12px clamp(20px, 5vw, 72px);
  border-bottom: 1px solid var(--line-subtle);
  background: var(--surface-card);
}

.signup-brand {
  display: inline-flex;
  align-items: center;
  gap: 11px;
  color: var(--text-primary);
  text-decoration: none;
  text-align: left;
}

.signup-brand > span:last-child {
  display: grid;
  gap: 2px;
}

.signup-brand strong {
  font-size: 1rem;
}

.signup-brand small {
  color: var(--text-muted);
  font-size: 0.68rem;
}

.signup-brand-mark {
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 14px;
  color: #fff;
  background: linear-gradient(145deg, var(--blue), #78aaff);
  font-weight: 800;
}

.signup-page nav ul {
  align-items: center;
  gap: 18px;
  margin: 0;
  padding: 0;
}

.signup-page nav ul li a {
  color: var(--text-secondary);
  font-size: 0.82rem;
  letter-spacing: 0.04em;
}

.signup-page nav ul li a:hover,
.signup-page nav ul li a.active {
  color: var(--blue);
}

.signup-page main {
  min-height: calc(100vh - 76px);
  padding: 32px 16px 54px;
}

.signup-page .logo-signup {
  font-size: clamp(1.8rem, 5vw, 2.5rem);
}

.signup-page .tagline-signup {
  color: var(--text-secondary);
  font-size: 0.95rem;
}

.signup-page .signup-box {
  padding: 28px;
}

.signup-page .signup-box h3 {
  color: var(--text-primary);
}

.signup-page .signup-box input {
  min-height: 44px;
  padding: 0 12px;
}

.signup-page .signup-box select {
  width: 100%;
  min-height: 44px;
  margin: 8px 0;
  padding: 0 12px;
  border: 1px solid var(--line-subtle);
  border-radius: 8px;
  color: var(--text-primary);
  background: var(--surface-raised);
}

.terms-consent {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  margin: 12px 0 17px;
  color: var(--text-secondary);
  font-size: .82rem;
  line-height: 1.5;
  text-align: left;
}

.signup-page .signup-box .terms-consent #accepted-terms {
  width: 17px !important;
  min-width: 17px;
  height: 17px;
  min-height: 17px !important;
  margin: 2px 0 0 !important;
  padding: 0 !important;
  accent-color: var(--blue);
}

.terms-consent label {
  margin-right: 4px;
  cursor: pointer;
}

.signup-page .signup-box .terms-link {
  width: auto !important;
  padding: 0 !important;
  border: 0 !important;
  color: var(--blue) !important;
  background: transparent !important;
  box-shadow: none !important;
  font-weight: 750;
  text-decoration: underline;
  text-underline-offset: 3px;
}

.signup-page .signup-box .terms-link:hover {
  color: var(--blue-hover) !important;
  background: transparent !important;
}

.terms-modal {
  position: fixed;
  inset: 0;
  z-index: 10000;
  display: grid;
  place-items: center;
  padding: 18px;
  background: var(--overlay);
  backdrop-filter: blur(6px);
}

.terms-panel {
  position: relative;
  display: flex;
  width: min(100%, 720px);
  max-height: min(88vh, 850px);
  flex-direction: column;
  padding: clamp(22px, 4vw, 34px);
  border: 1px solid var(--line-subtle);
  border-radius: 20px;
  color: var(--text-primary);
  background: var(--surface-card);
  box-shadow: var(--shadow-popover);
  text-align: left;
}

.terms-panel h2 { margin: 0; color: var(--text-primary); font-size: 1.6rem; letter-spacing: -.04em; }
.terms-kicker { margin: 0 0 7px; color: var(--blue); font-size: .68rem; font-weight: 800; letter-spacing: .12em; }
.terms-intro { margin: 8px 0 18px; color: var(--text-secondary); font-size: .88rem; }
.terms-body { overflow: auto; padding: 0 10px 3px 0; }
.terms-body section + section { margin-top: 16px; }
.terms-body h3 { margin: 0 0 5px; color: var(--text-primary); font-size: .92rem; }
.terms-body p { margin: 0; color: var(--text-secondary); font-size: .82rem; line-height: 1.6; }
.terms-body p + p { margin-top: 7px; }
.terms-close { position: absolute; top: 14px; right: 15px; width: 34px; height: 34px; border: 1px solid var(--line-subtle); border-radius: 50%; color: var(--text-secondary); background: var(--surface-raised); font-size: 1.3rem; cursor: pointer; }
.terms-actions { display: flex; justify-content: flex-end; padding-top: 17px; }
.terms-accept { padding: 9px 18px; border: 1px solid var(--blue); border-radius: 10px; color: #fff; background: var(--blue); font-weight: 700; cursor: pointer; }

@media (max-width: 680px) {
  .signup-page .signup-header {
    display: grid;
    grid-template-columns: minmax(0, 1fr) auto;
    gap: 10px;
    padding: 10px 14px;
  }

  .signup-page nav {
    grid-column: 1 / -1;
    grid-row: 2;
    justify-self: start;
  }

  .signup-page .theme-toggle {
    grid-column: 2;
    grid-row: 1;
  }

  .signup-page main {
    min-height: calc(100vh - 110px);
  }
}
</style>
```

<a id="source-file-121"></a>
### 121 resources/js/User/vehicles.vue

```vue
<template>
  <div class="vehicles-page">

    <main class="main-content">

      <div v-if="clientSubscription?.status === 'past_due'" class="subscription-notice past-due-notice" role="status">
        This rental business is in its subscription grace period. Some services may pause after {{ formatSubscriptionDate(clientSubscription.grace_ends_at) }}.
      </div>
      <div v-else-if="clientSubscription?.status === 'suspended'" class="subscription-notice suspended-notice" role="status">
        Booking is temporarily paused for this rental business. You can still view your existing bookings; contact the business for updates.
      </div>

      <section v-if="business?.pickup_address || business?.pickup_phone" class="pickup-location-card" aria-label="Rental business pickup details">
        <div class="pickup-location-mark" aria-hidden="true">⌖</div>
        <div>
          <p class="pickup-eyebrow">PICKUP LOCATION · {{ business.name }}</p>
          <strong>{{ business.pickup_address || 'Pickup address not set yet' }}</strong>
          <p v-if="business.pickup_phone">Questions? Call {{ business.pickup_phone }}</p>
          <p v-if="business.pickup_instructions" class="pickup-instructions">{{ business.pickup_instructions }}</p>
        </div>
      </section>

      <section class="vehicles-grid">

        <div
          v-for="vehicle in vehicles"
          :key="vehicle.id"
          class="vehicle-card"
          :class="{ unavailable: vehicle.status !== 'Available' }"
        >

          <img
            :src="vehicle.image"
            :class="{ blurred: vehicle.status !== 'Available' }"
            alt="Vehicle"
          />

          <h2>
            {{ vehicle.brand }} {{ vehicle.model }}
          </h2>

          <p class="price">
            ₱{{ formatPrice(vehicle.rate) }}
            <span>per day</span>
          </p>

          <button
            v-if="vehicle.status === 'Available'"
            class="view-btn"
            @click="openDetails(vehicle)"
          >
            See More
          </button>

          <button
            v-else
            class="unavailable-btn"
            disabled
          >
            Unavailable
          </button>

        </div>

      </section>

    </main>

    <!-- DETAILS MODAL -->
    <div
      v-if="showDetailsModal"
      class="car-details-popup"
    >
      <div class="car-details-container">

        <span
          class="close-btn"
          @click="closeDetails"
        >
          &times;
        </span>

        <img
          :src="selectedVehicle.image"
          alt="Vehicle"
        />

        <h2>
          {{ selectedVehicle.brand }}
          {{ selectedVehicle.model }}
        </h2>

        <p class="price">
          ₱{{ formatPrice(selectedVehicle.rate) }}
          <span>per day</span>
        </p>

        <div class="car-info-box">
          <h3>Car Details</h3>

          <ul>
            <li>
              <strong>Brand:</strong>
              {{ selectedVehicle.brand }}
            </li>

            <li>
              <strong>Model:</strong>
              {{ selectedVehicle.model }}
            </li>

            <li>
              <strong>Status:</strong>
              {{ selectedVehicle.status }}
            </li>
          </ul>

        </div>

        <button
          id="bookNowBtn"
          :disabled="clientSubscription?.status === 'suspended'"
          @click="openBooking"
        >
          {{ clientSubscription?.status === 'suspended' ? 'Bookings paused' : 'Book Now' }}
        </button>

      </div>
    </div>

    <!-- BOOKING MODAL -->
    <div
      v-if="showBookingModal"
      class="booking-modal"
    >
      <div class="booking-modal-content">

        <span
          class="close-btn"
          @click="closeBooking"
        >
          &times;
        </span>

        <h4>Book Vehicle</h4>

        <div class="booking-layout">
          <div class="booking-calendar-panel">
            <label>Choose a pickup date</label>
            <AvailabilityCalendar
              v-model="booking.date"
              :vehicle-id="selectedVehicle.id"
              mode="user"
              :vehicle-status="selectedVehicle.status"
              :duration-days="booking.days"
              @availability-change="booking.dateValid = $event"
            />
          </div>

          <div class="booking-fields">
            <label for="rentalDays">Rental duration</label>
            <select id="rentalDays" v-model.number="booking.days">
              <option v-for="day in 30" :key="day" :value="day">{{ day }} {{ day === 1 ? 'day' : 'days' }}</option>
            </select>
            <div v-if="booking.date" class="booking-range-summary">
              <span>Pickup <strong>{{ formatBookingDate(booking.date) }}</strong></span>
              <span>Return <strong>{{ formatBookingDate(returnDate) }}</strong></span>
              <span>Estimated rental total <strong>₱{{ formatPrice(Number(selectedVehicle.rate || 0) * booking.days) }}</strong></span>
            </div>
            <div v-if="business?.pickup_address" class="booking-pickup-details">
              <strong>Pickup at {{ business.name }}</strong>
              <span>{{ business.pickup_address }}</span>
              <span v-if="business.pickup_phone">{{ business.pickup_phone }}</span>
              <span v-if="business.pickup_instructions">{{ business.pickup_instructions }}</span>
            </div>
            <label for="pickupTime">Pickup time</label>
            <input id="pickupTime" v-model="booking.time" type="time" />

            <label for="discountType">Discount (optional)</label>
            <select id="discountType" v-model="booking.discountType">
              <option value="">No discount</option>
              <option value="senior">Senior citizen</option>
              <option value="pwd">Person with disability (PWD)</option>
            </select>
            <p v-if="booking.discountType" class="discount-note">
              The admin will check your valid ID at pickup. The discount is applied after verification.
            </p>

            <label for="proofFile">Upload payment proof</label>
            <input id="proofFile" type="file" @change="handleProofFile" />

            <button
              class="confirm-btn"
              :disabled="submitting || !booking.date || !booking.dateValid"
              @click="confirmBooking"
            >
              {{ submitting ? 'Submitting...' : 'Confirm Booking' }}
            </button>
          </div>
        </div>

      </div>
    </div>

    <!-- PROCESSING -->
    <div
      v-if="showProcessingModal"
      class="processing-modal"
    >
      <div class="processing-content">

        <template v-if="!processingDone">
          <h3>Processing your request...</h3>
          <p>Please wait</p>
        </template>

        <template v-else>
          <h3>Submitted Successfully</h3>
          <p>Waiting for admin approval</p>

          <button @click="closeProcessing">
            OK
          </button>
        </template>

      </div>
    </div>

  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/api'
import defaultCarImg from '@/assets/img/logocar.png.png'
import AvailabilityCalendar from '@/components/AvailabilityCalendar.vue'

const apiOrigin = import.meta.env.VITE_API_ORIGIN || window.location.origin

const router = useRouter()

const vehicles = ref([])
const clientSubscription = ref(null)
const business = ref(null)
const loading = ref(false)
const submitting = ref(false)

const showDetailsModal = ref(false)
const showBookingModal = ref(false)
const showProcessingModal = ref(false)
const processingDone = ref(false)

const selectedVehicle = reactive({
  id: '',
  brand: '',
  model: '',
  rate: 0,
  status: '',
  image: '',
})

const booking = reactive({
  date: '',
  days: 1,
  dateValid: false,
  time: '',
  proofFile: null,
  discountType: '',
})

const returnDate = computed(() => booking.date ? shiftIsoDate(booking.date, booking.days) : '')

function shiftIsoDate(iso, days) {
  const [year, month, day] = iso.split('-').map(Number)
  const date = new Date(year, month - 1, day)
  date.setDate(date.getDate() + Number(days))
  return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
}

const formatBookingDate = (iso) => {
  if (!iso) return '—'
  const [year, month, day] = iso.split('-').map(Number)
  return new Date(year, month - 1, day).toLocaleDateString(undefined, { dateStyle: 'medium' })
}

/* ================= PRICE FORMAT ================= */
const formatPrice = (value) => {
  return Number(value || 0).toLocaleString()
}

const formatSubscriptionDate = (value) => value
  ? new Intl.DateTimeFormat(undefined, { dateStyle: 'medium' }).format(new Date(value))
  : 'the end of the grace period'

/* ================= FETCH VEHICLES ================= */
const fetchVehicles = async () => {
  loading.value = true

  try {
    const response = await api.get('/user/vehicles')
    clientSubscription.value = response.data.client_subscription || null
    business.value = response.data.client || null

    vehicles.value = (response.data.vehicles || []).map(v => ({
      ...v,
      image: v.image_url
        ? v.image_url
        : v.image
        ? new URL(`/uploads/vehicles/${v.image}`, apiOrigin).toString()
        : defaultCarImg
    }))
  } catch (err) {
    console.error(err)

    if (err.response?.status === 401) {
      alert('Session expired. Please login again.')
      sessionStorage.clear()
      router.push('/user')
    }
  } finally {
    loading.value = false
  }
}

/* ================= LIFECYCLE ================= */
onMounted(() => {
  fetchVehicles()
})

/* ================= MODALS ================= */
const openDetails = (v) => {
  Object.assign(selectedVehicle, v)
  showDetailsModal.value = true
}

const closeDetails = () => {
  showDetailsModal.value = false
}

const openBooking = () => {
  booking.date = ''
  booking.time = ''
  booking.days = 1
  booking.dateValid = false
  booking.proofFile = null
  booking.discountType = ''
  showBookingModal.value = true
  showDetailsModal.value = false
}

const closeBooking = () => {
  showBookingModal.value = false
}

const handleProofFile = (e) => {
  booking.proofFile = e.target.files[0]
}

/* ================= SESSION CHECK ================= */
const getUser = () => {
  return JSON.parse(sessionStorage.getItem('user'))
}

/* ================= BOOKING ================= */
const confirmBooking = async () => {
  const user = getUser()

  if (!user) {
    alert('Please login first')
    router.push('/user')
    return
  }

  if (!booking.date || !booking.dateValid || !booking.time || !booking.proofFile) {
    alert('Choose an available pickup date and fill in the remaining booking details.')
    return
  }

  try {
    submitting.value = true

    showBookingModal.value = false
    showProcessingModal.value = true
    processingDone.value = false

    const formData = new FormData()

    formData.append('vehicle_id', selectedVehicle.id)
    formData.append(
      'rental_start',
      `${booking.date} ${booking.time}:00`
    )
    formData.append('rental_end', `${returnDate.value} ${booking.time}:00`)
    formData.append('proof_file', booking.proofFile)
    if (booking.discountType) {
      formData.append('discount_type', booking.discountType)
    }

    const token = sessionStorage.getItem('token')

    const res = await api.post(
      '/user/rentals',
      formData,
      {
        headers: {
          Authorization: `Bearer ${token}`,
          'Content-Type': 'multipart/form-data'
        }
      }
    )

    if (res.data?.success) {
      processingDone.value = true
    } else {
      throw new Error('Booking failed')
    }
  } catch (err) {
    console.error(err.response?.data || err)
    const validationMessage = Object.values(err.response?.data?.errors || {})[0]?.[0]
    alert(validationMessage || err.response?.data?.message || 'Booking failed')
    showProcessingModal.value = false
  } finally {
    submitting.value = false
  }
}

const closeProcessing = () => {
  showProcessingModal.value = false
  router.push('/user/receipts')
}
</script>

<style scoped>
.vehicles-page {
  box-sizing: border-box;
  position: fixed;
  top: 80px;
  left: 317px;
  width: calc(100vw - 317px);
  height: calc(100vh - 80px);
  padding: 30px;
  background: black;
  overflow-y: auto;
  overflow-x: hidden;
}

.main-content {
  display: flex;
  flex-direction: column;
  padding: 40px;
  position: relative;
  overflow-y: auto;
  min-height: 100vh;
  z-index: 1;
}

.subscription-notice { margin: 0 0 16px; padding: 13px 16px; border: 1px solid var(--line-subtle); border-radius: 12px; font-size: .82rem; line-height: 1.5; }
.past-due-notice { border-color: var(--warning); color: var(--warning); background: var(--warning-soft); }
.suspended-notice { border-color: var(--danger); color: var(--danger); background: var(--danger-soft); }
.pickup-location-card { display:flex; align-items:flex-start; gap:14px; margin:0 0 20px; padding:17px 20px; border:1px solid var(--blue-border); border-radius:16px; color:var(--text-primary); background:var(--blue-soft); }
.pickup-location-mark { display:grid; width:38px; height:38px; flex:0 0 38px; place-items:center; border-radius:12px; color:#fff; background:var(--blue); font-size:1.35rem; }
.pickup-eyebrow { margin:0 0 4px; color:var(--blue-ink); font-size:.68rem; font-weight:800; letter-spacing:.1em; }
.pickup-location-card strong { display:block; font-size:.95rem; }
.pickup-location-card p:not(.pickup-eyebrow) { margin:4px 0 0; color:var(--text-secondary); font-size:.82rem; line-height:1.5; }
.booking-range-summary,.booking-pickup-details { display:grid; gap:8px; margin:0 0 16px; padding:13px; border:1px solid var(--line-subtle); border-radius:11px; background:var(--surface-raised); color:var(--text-secondary); font-size:.82rem; }
.booking-range-summary span { display:flex; justify-content:space-between; gap:10px; }
.booking-range-summary strong,.booking-pickup-details strong { color:var(--text-primary); }
.booking-pickup-details span { color:var(--text-secondary); line-height:1.45; }

.vehicles-grid {
  margin-top: 40px;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 30px;
  justify-items: center;
}

.vehicle-card {
  background: rgba(77, 77, 77, 0.4);
  border-radius: 20px;
  backdrop-filter: blur(3px);
  text-align: center;
  padding: 20px;
  width: 270px;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  position: relative;
}

.vehicle-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 0 15px rgba(255, 215, 0, 0.3);
}

.vehicle-card img {
  width: 100%;
  height: 180px;
  object-fit: cover;
  border-radius: 12px;
  margin-bottom: 10px;
}

.vehicle-card.unavailable img.blurred {
  filter: blur(6px) brightness(0.6);
}

.vehicle-card h2 {
  font-weight: 600;
  font-size: 1.1rem;
  margin: 10px 0 5px;
  color: #fff;
}

.price {
  color: #a892ff;
  font-weight: 700;
  font-size: 1rem;
}

.price span {
  font-weight: 400;
  font-size: 0.8rem;
  color: #ccc;
}

.view-btn,
.unavailable-btn {
  margin-top: 15px;
  width: 100%;
  padding: 10px 0;
  border: none;
  border-radius: 8px;
  font-weight: 700;
  cursor: pointer;
  transition: 0.3s ease;
}

.view-btn {
  background: #ffd700;
  color: #000;
}

.view-btn:hover {
  opacity: 0.9;
}

.unavailable-btn {
  background: #fff;
  color: red;
  cursor: not-allowed;
}

.car-details-popup,
.booking-modal,
.processing-modal {
  display: flex;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.65);
  justify-content: center;
  align-items: center;
  z-index: 9999;
  padding: 20px;
}

.car-details-container,
.booking-modal-content,
.processing-content {
  background: #1b1b1b;
  color: #fff;
  padding: 18px;
  border-radius: 16px;
  width: 90%;
  max-width: 340px;
  position: relative;
  z-index: 10000;
  box-shadow: 0 0 30px rgba(0, 0, 0, 0.45);
  pointer-events: auto;
  box-sizing: border-box;
  text-align: center;
}

.car-details-container img {
  width: 100%;
  height: 150px;
  object-fit: cover;
  border-radius: 10px;
  margin-bottom: 12px;
}

.close-btn {
  position: absolute;
  top: 12px;
  right: 16px;
  font-size: 28px;
  cursor: pointer;
  color: #fff;
  z-index: 10001;
}

.booking-modal-content label {
  display: block;
  margin-top: 10px;
  font-weight: 600;
  text-align: left;
}

.booking-modal-content input {
  width: 100%;
  padding: 8px;
  margin-top: 5px;
  border-radius: 8px;
  border: none;
  outline: none;
}

.booking-modal-content select {
  width: 100%;
  padding: 10px;
  margin-top: 5px;
  border: 1px solid rgba(255, 255, 255, 0.14);
  border-radius: 8px;
  background: #292929;
  color: #fff;
}

.discount-note {
  margin: 7px 0 2px;
  color: #d3d3d3;
  font-size: 0.82rem;
  line-height: 1.45;
  text-align: left;
}

#bookNowBtn,
.confirm-btn,
.ok-btn {
  background: #ffd700;
  color: #000;
  border: none;
  padding: 10px 16px;
  border-radius: 8px;
  cursor: pointer;
  font-weight: 700;
  margin-top: 15px;
  width: 100%;
}

#bookNowBtn:hover,
.confirm-btn:hover,
.ok-btn:hover {
  opacity: 0.9;
}

.confirm-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

#bookNowBtn:disabled { opacity: .55; cursor: not-allowed; }

.booking-modal-content {
  width: min(1060px, calc(100vw - 48px));
  max-width: none;
  max-height: calc(100vh - 48px);
  overflow-y: auto;
  padding: 26px;
  background: var(--surface-card, #142238);
  color: var(--text-primary, #e8f0fb);
  text-align: left;
  border: 1px solid var(--line-subtle, #2b405d);
  box-shadow: var(--shadow-popover, 0 24px 64px rgba(0, 0, 0, .42));
}

.booking-modal {
  align-items: flex-start;
  overflow-y: auto;
  padding: calc(var(--app-header-height, 76px) + 36px) 20px 20px;
}

.booking-modal-content {
  max-height: calc(100vh - var(--app-header-height, 76px) - 56px);
  margin: 0 auto;
}

.booking-modal-content h4 {
  margin: 0 40px 18px 0;
  color: var(--text-primary, #e8f0fb);
  font-size: 1.35rem;
}

.booking-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.15fr) minmax(280px, .85fr);
  align-items: start;
  gap: 24px;
}

.booking-calendar-panel {
  min-width: 0;
  padding: 18px;
  border: 1px solid var(--line-subtle, #2b405d);
  border-radius: 16px;
  background: var(--surface-raised, #182a42);
}

.booking-calendar-panel > label {
  margin: 0 0 12px;
  font-size: 1rem;
}

.booking-fields { min-width: 0; }

.booking-fields input,
.booking-fields select {
  box-sizing: border-box;
  min-height: 48px;
  padding: 10px 12px;
  border: 1px solid var(--line-subtle, #2b405d);
  border-radius: 10px;
  background: var(--surface-muted, #1a2b43);
  color: var(--text-primary, #e8f0fb);
}

.booking-fields input[type="file"] { padding: 8px; }

.booking-fields .confirm-btn {
  margin-top: 20px;
  padding: 13px 16px;
  border-radius: 11px;
  background: var(--blue, #5b98ff);
  color: #fff;
}

.booking-fields .confirm-btn:hover { background: var(--blue-hover, #79adff); }

.discount-note { color: var(--text-secondary, #b0c1d6); }

@media (max-width: 760px) {
  .booking-modal-content {
    width: min(100%, 560px);
    max-height: calc(100vh - var(--app-header-height, 76px) - 48px);
    padding: 20px;
  }
  .booking-modal {
    padding: calc(var(--app-header-height, 76px) + 36px) 12px 12px;
  }
  .booking-layout { grid-template-columns: minmax(0, 1fr); gap: 12px; }
  .booking-calendar-panel { padding: 13px; }
  :deep(.calendar-day) { min-height: 40px; }
}
</style>
```

<a id="source-file-122"></a>
### 122 resources/views/admin/admin-login.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Admin Login | Rafakijay Car Rental</title>

  <link rel="stylesheet" href="{{asset('assets/css/adminlogin.css')}}" />
</head>

<body>
  <div class="background">
    <div class="overlay"></div>

    <header>
      <h2 class="logo">RAFAKIJAY CAR RENTAL <br> MANAGEMENT SYSTEM</h2>
    </header>

    <main>
      <div class="left-section">
        <p class="tagline">The Key to Hassle-Free Car Rentals</p>
        <p class="tagline">Admin Access Panel</p>

        <div class="login-box">
          <h3>Admin Login</h3>

          <form method="POST" action="{{ route('admin.login.submit') }}">
            @csrf

            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>

            <button type="submit" class="btn-link">Login</button>
          </form>

          @if ($errors->any())
            <div class="error">{{ $errors->first() }}</div>
          @endif

        </div>
      </div>
    </main>

  </div>
</body>
</html>
```

<a id="source-file-123"></a>
### 123 resources/views/admin/admindashboard.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{asset('assets/css/admindashboard.css')}}">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>
<body>

  <!-- Background --> 
  <div class="background"></div>

  <div class="menu-container">
    <!-- Sidebar -->
    <aside class="sidebar">
      <img src="{{asset('assets/images/logocar.png.png')}}" alt="Logo" class="logo">

      <ul>
        <li class="active">
            <img src="{{ asset('assets/images/dashboard.png.png') }}" alt="">
            <a href="{{ url('admin/dashboard') }}" class="active">Dashboard</a>
        </li>
        <li>
            <img src="{{asset('assets/images/cars.png.png')}}" alt="">
            <a href="{{ url('vehicles') }}">Vehicles</a>
        </li>
        <li>
            <img src="{{asset('assets/images/annotation.png')}}" alt="">
            <a href="{{ url('rent') }}">Rent</a>
        </li>
        <li>
            <img src="{{asset('assets/images/cash.png')}}" alt="">
            <a href="{{ url('billing') }}">Billings</a>
        </li>
        <li>
            <img src="{{asset('assets/images/profile2.png')}}" alt="">
            <a href="{{ url('ownerslist') }}">Ownerslist</a>
        </li>
      </ul>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
      <header>
        <h1>Dashboard</h1>
      </header>

      <!-- MAP SECTION -->
      <section class="dashboard-layout">

  <!-- LEFT: MAP -->
  <div class="dashboard-map">
    <h2>Our Rental Shop Location</h2>
    <iframe
      src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1007.2400853653274!2d125.49589573174583!3d9.787397809471626!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x330136bee35cc3ef%3A0x9b7f2d5a0bac57b5!2sNarciso%20Street%2C%20Surigao%2C%20Surigao%20del%20Norte!5e0!3m2!1sen!2sph!4v1765790499257!5m2!1sen!2sph"
      allowfullscreen
      loading="lazy">
    </iframe>
  </div>

  <!-- RIGHT: PIE CHARTS -->
  <div class="dashboard-cards">
    <div class="card">
      <div class="circle" style="--value:90;">
        <span>90%</span>
      </div>
      <p>Total Customers</p>
    </div>

    <div class="card">
      <div class="circle" style="--value:80;">
        <span>80%</span>
      </div>
      <p>Total Vehicle</p>
    </div>

    <div class="card">
      <div class="circle" style="--value:95;">
        <span>95%</span>
      </div>
      <p>Available Cars % Rented Cars</p>
    </div>
  </div>

</section>


    </main>
  </div>

</body>
</html>
```

<a id="source-file-124"></a>
### 124 resources/views/admin/billings.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Billings | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{ asset('assets/css/billings.css') }}">
</head>
<body>

<!-- Background -->
<div class="background"></div>

<div class="menu-container">
  <!-- Sidebar -->
  <aside class="sidebar">
    <img src="{{ asset('assets/images/logocar.png.png') }}" class="logo">

    <ul>
      <li><img src="{{ asset('assets/images/dashboard.png.png') }}"><a href="{{ url('admin/dashboard') }}">Dashboard</a></li>
      <li><img src="{{ asset('assets/images/cars.png.png') }}"><a href="{{ url('vehicles') }}">Vehicles</a></li>
      <li><img src="{{ asset('assets/images/annotation.png') }}"><a href="{{ url('rent') }}">Rent</a></li>
      <li class="active"><img src="{{ asset('assets/images/cash.png') }}"><a class="active">Billings</a></li>
      <li><img src="{{ asset('assets/images/profile2.png') }}"><a href="{{ url('ownerslist') }}">Ownerslist</a></li>
    </ul>
  </aside>

  <!-- Main Content -->
  <main class="main-content">
    <header>
      <h1>Billings</h1>
    </header>

    <section class="content-section">

      <!-- Search -->
      <div class="search-bar">
        <input type="text" placeholder="Search..." id="searchInput">
      </div>

      <!-- Table -->
      <table id="billingTable">
        <thead>
          <tr>
            <th>ID</th>
            <th>Customer</th>
            <th>Vehicle</th>
            <th>Total Amount</th>
            <th>Bill Date</th>
          </tr>
        </thead>
        <tbody>
          @foreach($billings as $billing)
          <tr data-id="{{ $billing->id }}">
            <td>{{ $billing->id }}</td>
            <td>{{ $billing->customer }}</td>
            <td>{{ $billing->vehicle }}</td>
            <td>{{ number_format($billing->total_amount, 2) }}</td>
            <td>{{ date('m/d/Y', strtotime($billing->bill_date)) }}</td>
          </tr>
          @endforeach
        </tbody>
      </table>

      <!-- Action -->
      <div class="action-buttons">
        <button id="deleteBtn">Delete</button>
      </div>

      <!-- Hidden delete form -->
      <form id="deleteForm" method="POST" style="display:none;">
        @csrf
        @method('DELETE')
      </form>

    </section>
  </main>
</div>

<script>
let selectedRow = null;

/* ROW SELECTION (SAME AS OWNERSLIST) */
document.querySelectorAll("#billingTable tbody tr").forEach(row => {
  row.addEventListener("click", () => {
    document.querySelectorAll("#billingTable tbody tr")
      .forEach(r => r.classList.remove("selected-row"));

    row.classList.add("selected-row");
    selectedRow = row;
  });
});

/* DELETE (SAME AS OWNERSLIST) */
document.getElementById("deleteBtn").addEventListener("click", () => {
  if (!selectedRow) {
    alert("Please select a billing to delete.");
    return;
  }

  if (confirm("Are you sure you want to delete this billing?")) {
    const id = selectedRow.dataset.id;
    const form = document.getElementById("deleteForm");
    form.action = `/billing/${id}`;
    form.submit();
  }
});

/* SEARCH */
document.getElementById("searchInput").addEventListener("keyup", function () {
  const filter = this.value.toLowerCase();
  document.querySelectorAll("#billingTable tbody tr").forEach(row => {
    row.style.display = row.textContent.toLowerCase().includes(filter) ? "" : "none";
  });
});
</script>

</body>
</html>
```

<a id="source-file-125"></a>
### 125 resources/views/admin/ownerslist.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Owner's List | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{ asset('assets/css/ownerslist.css') }}">
  <meta name="csrf-token" content="{{ csrf_token() }}">
</head>
<body>
  <!-- Background -->
  <div class="background"></div>

    <!-- Main Content -->
    <main class="main-content">
      <header>
        <h1>Owners List</h1>
        <div class="icons">
          <img src="{{ asset('assets/images/profile.png.png') }}" alt="Profile">
        </div>
      </header>

      <section class="content-section">
          <div class="search-bar">
  <input type="text" id="searchInput" placeholder="Search...">
</div>
        <!-- Owners Table -->
        <table>
          <thead>
            <tr>
              <th>ID</th>
              <th>Full Name</th>
              <th>Gender</th>
              <th>Birthdate</th>
              <th>Contact No.</th>
              <th>Address</th>
              <th>License No.</th>
              <th>Status</th>
              <th>Date Created</th>
            </tr>
          </thead>
          <tbody>
            @foreach($owners as $owner)
            <tr data-id="{{ $owner->id }}">
              <td>{{ $owner->id }}</td>
              <td>{{ $owner->full_name }}</td>
              <td>{{ $owner->gender }}</td>
              <td>{{ $owner->birthdate }}</td>
              <td>{{ $owner->contact_no }}</td>
              <td>{{ $owner->address }}</td>
              <td>{{ $owner->license_no }}</td>
              <td>{{ $owner->status }}</td>
              <td>{{ $owner->created_at->format('m/d/Y') }}</td>
            </tr>
            @endforeach
          </tbody>
        </table>

        <div class="action-buttons">
          <button id="deleteBtn">Delete</button>
        </div>

        <form id="deleteForm" method="POST" style="display:none;">
          @csrf
          @method('DELETE')
        </form>
      </section>
    </main>
 
  <!-- Delete Modal -->
  <div id="deleteModal" class="modal">
    <div class="modal-content small">
      <h3>Are you sure you want to delete this owner?</h3>
      <div class="modal-buttons">
        <button id="confirmDelete">Yes</button>
        <button class="closeBtn">Cancel</button>
      </div>
    </div>
  </div>

  <!-- Logout Modal -->
  <div id="logoutModal" class="modal">
    <div class="modal-content small">
      <img src="{{ asset('assets/images/profile.png.png') }}" style="width:80px; margin:0 auto; border-radius:50%;">
      <h3>Are you sure you want to log out?</h3>
      <div class="modal-buttons">
        <button id="confirmLogout">Log Out</button>
        <button class="closeBtn">Cancel</button>
      </div>
    </div>
  </div>

  <script>
    let selectedRow = null;

    // Select row
    document.querySelectorAll("table tbody tr").forEach(row => {
        row.addEventListener("click", () => {
            document.querySelectorAll("table tbody tr").forEach(r => r.classList.remove("selected-row"));
            row.classList.add("selected-row");
            selectedRow = row;
        });
    });

    // Delete button
    document.getElementById("deleteBtn").addEventListener("click", () => {
        if (!selectedRow) { alert("Please select an owner to delete."); return; }

        if (confirm("Are you sure you want to delete this owner?")) {
            let ownerId = selectedRow.dataset.id;
            let form = document.getElementById("deleteForm");
            form.action = `/owners/${ownerId}`;
            form.submit();
        }
    });


/* SEARCH (OWNERS LIST FIXED) */
document.getElementById("searchInput").addEventListener("keyup", function () {
  const filter = this.value.toLowerCase();

  document.querySelectorAll("table tbody tr").forEach(row => {
    row.style.display = row.textContent.toLowerCase().includes(filter)
      ? ""
      : "none";
  });
});
</script>

  </script>

  <script src="{{ asset('js/sidebar.js') }}"></script>
</body>
</html>
```

<a id="source-file-126"></a>
### 126 resources/views/admin/rent.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="csrf-token" content="{{ csrf_token() }}">

<title>Rent | Rafakijay Car Rental</title>

<link rel="stylesheet" href="{{ asset('assets/css/rentturn.css') }}">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

<style>
.receipt-link{
  color:#007bff;
  cursor:pointer;
  text-decoration:underline;
}

#receiptModal{
  display:none;
  position:fixed;
  top:0;
  left:0;
  width:100%;
  height:100%;
  background:rgba(0,0,0,0.6);
  justify-content:center;
  align-items:center;
  z-index:9999;
}

#receiptModal img{
  max-width:500px;
  max-height:500px;
  border-radius:10px;
  background:#fff;
  padding:10px;
}

.closeReceipt{
  position:absolute;
  top:30px;
  right:40px;
  font-size:30px;
  color:white;
  cursor:pointer;
}

.status-badge {
  display: inline-block;
  padding: 6px 12px;
  border-radius: 999px;
  font-size: 12px;
  font-weight: 600;
  text-transform: uppercase;
}

.status-pending {
  background: #fff3cd;
  color: #856404;
}

.status-approved {
  background: #d4edda;
  color: #155724;
}

.status-denied {
  background: #f8d7da;
  color: #721c24;
}
</style>
</head>

<body>

<div class="background"></div>

<main class="main-content">
<header>
<h1>Rent</h1>
</header>

<section class="content-section">

<table id="rentalTable">
<thead>
<tr>
<th>ID</th>
<th>Customer</th>
<th>Vehicle</th>
<th>Payment Receipt</th>
<th>Status</th>
<th>Action</th>
</tr>
</thead>

<tbody>
@foreach($rentals as $rental)
<tr data-id="{{ $rental->id }}">
<td>{{ $rental->id }}</td>

<td>
{{ optional($rental->customer)->name ?? optional($rental->customer)->full_name ?? 'N/A' }}
</td>

<td>
{{ optional($rental->vehicle)->brand }},
{{ optional($rental->vehicle)->model }},
{{ optional($rental->vehicle)->color }}
</td>

<td>
@if($rental->proof_file)
<span
class="receipt-link"
data-img="{{ asset('uploads/proofs/'.$rental->proof_file) }}"
>
{{ $rental->proof_file }}
</span>
@else
N/A
@endif
</td>

<td class="status-cell">
  <span class="status-badge status-{{ $rental->status }}">
    {{ ucfirst($rental->status) }}
  </span>
</td>

<td>
@if($rental->status === 'pending')
  <button class="approveBtn">Approve</button>
  <button class="denyBtn">Deny</button>
@else
  <span style="color:#777;font-weight:600;">Processed</span>
@endif
</td>

</tr>
@endforeach
</tbody>
</table>

</section>
</main>
</div>

<div id="receiptModal">
<span class="closeReceipt">&times;</span>
<img id="receiptImage">
</div>

<script>
const csrf = document.querySelector('meta[name="csrf-token"]').content;

function bindActionButtons() {
  document.querySelectorAll(".approveBtn").forEach(btn => {
    btn.onclick = function () {
      const row = this.closest("tr");
      const id = row.dataset.id;

      fetch(`/rentals/${id}/approve`, {
        method: "POST",
        headers: {
          "X-CSRF-TOKEN": csrf,
          "Accept": "application/json"
        }
      })
      .then(res => res.json())
      .then(data => {
        if (!data.success) {
          alert(data.message || "Failed to approve rental.");
          return;
        }

        row.querySelector(".status-cell").innerHTML = `
          <span class="status-badge status-approved">Approved</span>
        `;
        this.parentElement.innerHTML = `<span style="color:#777;font-weight:600;">Processed</span>`;
      })
      .catch(() => {
        alert("Something went wrong while approving.");
      });
    };
  });

  document.querySelectorAll(".denyBtn").forEach(btn => {
    btn.onclick = function () {
      const row = this.closest("tr");
      const id = row.dataset.id;

      if (!confirm("Deny this rental?")) return;

      fetch(`/rentals/${id}/deny`, {
        method: "POST",
        headers: {
          "X-CSRF-TOKEN": csrf,
          "Accept": "application/json"
        }
      })
      .then(res => res.json())
      .then(data => {
        if (!data.success) {
          alert(data.message || "Failed to deny rental.");
          return;
        }

        row.querySelector(".status-cell").innerHTML = `
          <span class="status-badge status-denied">Denied</span>
        `;
        this.parentElement.innerHTML = `<span style="color:#777;font-weight:600;">Processed</span>`;
      })
      .catch(() => {
        alert("Something went wrong while denying.");
      });
    };
  });
}

const receiptModal = document.getElementById("receiptModal");
const receiptImage = document.getElementById("receiptImage");

document.querySelectorAll(".receipt-link").forEach(link => {
  link.addEventListener("click", function () {
    receiptImage.src = this.dataset.img;
    receiptModal.style.display = "flex";
  });
});

document.querySelector(".closeReceipt").onclick = () => {
  receiptModal.style.display = "none";
};

window.onclick = (e) => {
  if (e.target === receiptModal) {
    receiptModal.style.display = "none";
  }
};

bindActionButtons();
</script>

</body>
</html>
```

<a id="source-file-127"></a>
### 127 resources/views/admin/vehicles.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Vehicles | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{asset('assets/css/vehicles.css')}}" />
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>

<body>
  <div class="background"></div>
      <section class="content-section">
        <div class="search-bar">
          <input type="text" placeholder="Search...">
        </div>

     <table id="vehicleTable">
    <thead>
        <tr>
            <th>Reg No</th>
            <th>Brand</th>
            <th>Color</th>
            <th>Model</th>
            <th>Rate</th>
            <th>Status</th>
            <th>Created</th>
        </tr>
    </thead>

    <tbody>
        @foreach ($vehicles as $v)
            <tr data-id="{{ $v->id }}">
                <td>{{ $v->reg_no }}</td>
                <td>{{ $v->brand }}</td>
                <td>{{ $v->color }}</td>
                <td>{{ $v->model }}</td>
                <td>₱{{ number_format($v->rate) }}</td>
                <td>{{ $v->status }}</td>
                <td>{{ $v->created_at->format('m/d/Y') }}</td>
            </tr>
        @endforeach
    </tbody>
</table>


        <div class="action-buttons">
          <button id="addBtn">Add</button>
          <button id="deleteBtn">Delete</button>
          <button id="updateBtn">Update</button>
        </div>
      </section>
    </main>
  </div>
<!-- ADD / UPDATE VEHICLE MODAL -->
<div id="vehicleModal" class="modal">
    <div class="modal-content">
        <h2 id="modalTitle">Add New Vehicle</h2>

        <form id="vehicleForm" method="POST" action="{{ route('vehicles.store') }}" enctype="multipart/form-data">
            @csrf
            <input type="hidden" id="formMethod" name="_method" value="POST">

            <label>Reg. No:</label>
            <input type="text" id="regNo" name="reg_no" required>

            <label>Brand:</label>
            <input type="text" id="brand" name="brand" required>

            <label>Color:</label>
            <input type="text" id="color" name="color" required>

            <label>Model:</label>
            <input type="text" id="model" name="model" required>

            <label>Rental Rate:</label>
            <input type="number" id="rate" name="rate" required>

            <label>Status:</label>
            <select id="status" name="status" required>
                <option value="Available">Available</option>
                <option value="Rented">Rented</option>
            </select>

            <!-- NEW UPLOAD FIELD -->
            <label>Vehicle Photo:</label>
            <input type="file" id="image" name="image" accept="image/*">

            <div class="modal-buttons">
                <button type="submit">Save</button>
                <button type="button" class="closeBtn">Cancel</button>
            </div>
        </form>
    </div>
</div>

 <!-- DELETE VEHICLE MODAL -->
<div id="deleteModal" class="modal">
  <div class="modal-content small">
    <h3>Delete this vehicle?</h3>

    <div class="modal-buttons">
      <form id="deleteForm" method="POST">
        @csrf
        @method('DELETE')
        <button type="submit" style="background:red;color:white;">
          Delete
        </button>
      </form>

      <button class="closeBtn">Cancel</button>
    </div>
  </div>
</div>



 <!-- LOGOUT MODAL -->
<div id="logoutModal" class="modal">
  <div class="modal-content small">
    <img src="{{ asset('assets/images/profile.png.png') }}"
         style="width:80px;margin:0 auto;border-radius:50%;">

    <h3>Are you sure you want to log out?</h3>

    <div class="modal-buttons">
      <form method="POST" action="{{ route('admin.logout') }}">
        @csrf
        <button type="submit" class="danger">Log Out</button>
      </form>

      <button class="closeBtn">Cancel</button>
    </div>
  </div>
</div>


<script>
/* ========================
     VEHICLE TABLE SELECT
======================== */
let selectedRow = null;
document.querySelector("#vehicleTable tbody").addEventListener("click", e => {
  const row = e.target.closest("tr");
  if (!row) return;
  document.querySelectorAll("#vehicleTable tbody tr").forEach(r => r.classList.remove("selected"));
  row.classList.add("selected");
  selectedRow = row;
});

/* ========================
     LIVE SEARCH
======================== */
document.querySelector(".search-bar input").addEventListener("keyup", function () {
  const filter = this.value.toLowerCase();
  document.querySelectorAll("#vehicleTable tbody tr").forEach(row => {
    row.style.display = row.textContent.toLowerCase().includes(filter) ? "" : "none";
  });
});

/* ========================
     ADD VEHICLE
======================== */
const vehicleModal = document.getElementById("vehicleModal");
const deleteModal = document.getElementById("deleteModal");
const vehicleForm = document.getElementById("vehicleForm");
const modalTitle = document.getElementById("modalTitle");
const formMethod = document.getElementById("formMethod");


let editMode = false;

document.getElementById("addBtn").onclick = () => {
    editMode = false;
    modalTitle.textContent = "Add New Vehicle";

    vehicleForm.action = "/vehicles";
    formMethod.value = "POST";

    vehicleForm.reset();
    vehicleModal.style.display = "flex";
};


/* ========================
     UPDATE VEHICLE
======================== */
document.getElementById("updateBtn").onclick = () => {
    if (!selectedRow) return alert("⚠️ Select vehicle first");

    editMode = true;
    modalTitle.textContent = "Update Vehicle";

    let id = selectedRow.dataset.id;
    vehicleForm.action = `/vehicles/${id}`;
    formMethod.value = "PUT";

    const c = selectedRow.children;
    regNo.value = c[0].textContent;
    brand.value = c[1].textContent;
    color.value = c[2].textContent;
    model.value = c[3].textContent;
    rate.value = c[4].textContent.replace("₱", "");
    status.value = c[5].textContent;

    vehicleModal.style.display = "flex";
};


/* ========================
     SAVE VEHICLE
======================== */

/* ========================
     DELETE VEHICLE
======================== */
document.getElementById("deleteBtn").onclick = () => {
  if (!selectedRow) return alert("⚠️ Select a vehicle first");

  let id = selectedRow.dataset.id;
  document.getElementById("deleteForm").action = `/vehicles/${id}`;

  deleteModal.style.display = "flex";
};



const profileIcon = document.getElementById("profileIcon");
const logoutModal = document.getElementById("logoutModal");
const confirmLogout = document.getElementById("confirmLogout");

profileIcon.addEventListener("click", () => {
  logoutModal.style.display = "flex";
});


// Close all modals
document.querySelectorAll(".closeBtn").forEach(btn => {
  btn.addEventListener("click", () => {
    vehicleModal.style.display = "none";
    deleteModal.style.display = "none";
    logoutModal.style.display = "none";
  });
});

// Click outside to close
window.addEventListener("click", (e) => {
  if (e.target === vehicleModal) vehicleModal.style.display = "none";
  if (e.target === deleteModal) deleteModal.style.display = "none";
  if (e.target === logoutModal) logoutModal.style.display = "none";
});
</script> 

</body>
</html>
```

<a id="source-file-128"></a>
### 128 resources/views/app.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CarRent</title>
    @vite('resources/js/app.js')
</head>
<body>
    <div id="app"></div>
</body>
</html>
```

<a id="source-file-129"></a>
### 129 resources/views/emails/subscription-reminder.blade.php

```php
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Drivora subscription reminder</title>
</head>
<body style="margin:0;background:#f3f7fd;color:#152b45;font-family:Arial,sans-serif;">
    <div style="max-width:600px;margin:32px auto;padding:32px;background:#fff;border:1px solid #dce6f2;border-radius:16px;">
        <p style="margin:0 0 10px;color:#2563eb;font-size:12px;font-weight:bold;letter-spacing:2px;text-transform:uppercase;">Drivora subscription</p>
        <h1 style="margin:0 0 18px;font-size:24px;">{{ $reminderType === 'due_today' ? 'Payment is due today' : ($reminderType === 'grace_period' ? 'Please renew your subscription' : 'Your subscription is coming up for renewal') }}</h1>
        <p style="line-height:1.6;">Hello {{ $client->name }},</p>
        <p style="line-height:1.6;">This is a reminder about your Drivora monthly subscription.</p>
        <div style="margin:22px 0;padding:18px;background:#f3f7fd;border-radius:12px;line-height:1.8;">
            <strong>Plan:</strong> {{ $client->plan }}<br>
            <strong>Monthly amount:</strong> ₱{{ $monthlyFee }}<br>
            <strong>Due date:</strong> {{ $dueDate ?? 'Please contact Drivora support' }}
            @if ($reminderType === 'grace_period' && $graceEndDate)
                <br><strong>Grace period ends:</strong> {{ $graceEndDate }}
            @endif
        </div>
        <p style="line-height:1.6;">Please contact your Drivora platform administrator to confirm payment and avoid interruption to your rental workspace.</p>
        <p style="margin-top:28px;color:#52677f;font-size:13px;">This is an automated subscription notice for {{ $client->name }}.</p>
    </div>
</body>
</html>
```

<a id="source-file-130"></a>
### 130 resources/views/user/about-us.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>About Us | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{asset(path: 'assets/css/user/about-us.css')}}" />
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>
<body>
  <div class="background">
    <div class="overlay"></div>

    <!-- Header with Navigation -->
    <header>
      <nav>
        <ul>
          <li><a href="login">HOME</a></li>
          <li><a href=""class="active">ABOUT US</a></li>
          <li><a href="services">SERVICES</a></li>
          <li><a href="contact">CONTACT</a></li>
        </ul>
      </nav>
    </header>

    <!-- Main Content -->
   <main>
      <div class="info-box">
        <h1>About Us</h1>
        <p>
          Rafakijay Car Rental has been providing hassle-free, reliable car rental services for years.
          Our mission is to deliver a seamless experience for our customers, from booking to drop-off.
        </p>
        <p>
          We pride ourselves on our professional service, wide vehicle selection, and competitive pricing.
        </p>
      </div>
    </main>
  </div>

  <script>
    const contactForm = document.getElementById('contactForm');
    contactForm.addEventListener('submit', (e) => {
      e.preventDefault();
      alert("Your message has been sent! We will contact you soon.");
      contactForm.reset();
    });
  </script>
</body>
</html>
```

<a id="source-file-131"></a>
### 131 resources/views/user/contact.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Contact Us | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{asset(path: 'assets/css/user/contact.css')}}" />
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>
<body>
  <div class="background">
    <div class="overlay"></div>

    <!-- Header with Navigation -->
    <header>
      <nav>
        <ul>
          <li><a href="login">HOME</a></li>
          <li><a href="aboutus">ABOUT US</a></li>
          <li><a href="services">SERVICES</a></li>
          <li><a href=""class="active">CONTACT</a></li>
        </ul>
      </nav>
    </header>

    <!-- Main Content -->
    <main>
      <div class="info-box">
        <h1>Contact Us</h1>
        <p>Email: <a href="mailto:support@rafakijay.com">support@rafakijay.com</a></p>
        <p>Phone: +63 912 345 6789</p>
        <p>Address: 123 Main Street, Cebu City, Philippines</p>

        <h3>Send us a message</h3>
        <form id="contactForm">
          <input type="text" placeholder="Your Name" required>
          <input type="email" placeholder="Your Email" required>
          <textarea placeholder="Your Message" required></textarea>
          <button type="submit">Send</button>
        </form>
      </div>
    </main>
  </div>

  <script>
    const contactForm = document.getElementById('contactForm');
    contactForm.addEventListener('submit', (e) => {
      e.preventDefault();
      alert("Your message has been sent! We will contact you soon.");
      contactForm.reset();
    });
  </script>
</body>
</html>
```

<a id="source-file-132"></a>
### 132 resources/views/user/dashboard.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{asset(path: 'assets/css/user/dashboard.css')}}">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>

<body>
  <div class="background"></div>

  <div class="menu-container">
    <!-- Sidebar -->
    <aside class="sidebar">
      <img src="{{asset(path: 'assets/images/logocar.png.png')}}" alt="Logo" class="logo">
       <ul>
        <li><img src="{{asset(path: 'assets/images/dashboard.png.png')}}" alt=""><a href=""class="active">Dashboard</a></li>
        <li><img src="{{asset(path: 'assets/images/user/images/profile2.png.png')}}" alt=""><a href="{{ url (path: 'profile')}}">Profile</a></li>
        <li><img src="{{asset(path: 'assets/images/cars.png.png')}}" alt=""><a href="{{ url (path: 'user-vehicles')}}">Vehicles</a></li>
        <li><img src="{{asset(path: 'assets/images/receipts.png.png')}}" alt=""><a href="{{ url (path: 'receipts')}}">Receipts</a></li>
      </ul>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
      <header>
        <h1>Dashboard</h1>
        <div class="icons">
          <img src="{{asset(path: 'assets/images/notification.png.png')}}" alt="Notifications">
          <img src="{{asset(path: 'assets/images/profile.png.png')}}" alt="Profile">
        </div>
      </header>

      <section class="dashboard-cards">
        <div class="card">
          <div class="circle" style="--value:90;"></div>
          <h3>90%</h3>
          <p>Total Customers</p>
        </div>

        <div class="card">
          <div class="circle" style="--value:80;"></div>
          <h3>80%</h3>
          <p>Daily Vehicles Summary</p>
        </div>

        <div class="card">
          <div class="circle" style="--value:95;"></div>
          <h3>95%</h3>
          <p>Daily Sales Summary</p>
        </div>
      </section>
    </main>
  </div>

  <!-- === NOTIFICATION POPUP === -->
  <div id="notificationPopup" class="notif-popup">
    <div class="notif-container">
      <header>
        <h2>Notifications</h2>
      </header>

      <section class="notification-panel">
        <div class="notification">
          <img src="images/notification.png.png" alt="Notification" class="notif-icon">
          <p>
            Dear Customer, you have successfully booked your transaction. 
            <a href="receipts.html">Click here to see your receipt.</a>
          </p>
        </div>
      </section>
    </div>
  </div>


  <!-- ✅ PROFILE INFORMATION & TRANSACTION HISTORY POPUP -->
  <div id="profileInfoPopup" class="profile-info-popup" 
    style="display:none; position:fixed; top:0; left:0; width:100%; height:100%;
    background:rgba(0,0,0,0.6); justify-content:center; align-items:center; z-index:9999;">
    
    <div class="popup-content" 
      style="background:#fff; padding:20px; border-radius:10px; width:400px; color:#000; max-height:80vh; overflow-y:auto;">
      
      <span id="closeProfileInfo" class="close-btn" 
        style="float:right; cursor:pointer; font-size:20px;">&times;</span>
      
      <h2 style="margin-top:0;"> User Profile</h2>

<button id="editProfileBtn" 
  style="margin:10px 0 20px; padding:8px 12px; background:#ffd700; color:black; border:none; border-radius:5px; cursor:pointer; font-weight:600;">
  ✏️ Edit Profile
</button>

<div id="userProfileDetails" style="margin-bottom:20px;">

        <p><strong>Name:</strong> <span id="profileName">Not set</span></p>
        <p><strong>Email:</strong> <span id="profileEmail">Not set</span></p>
        <p><strong>Phone:</strong> <span id="profilePhone">Not set</span></p>
        <p><strong>Address:</strong> <span id="profileAddress">Not set</span></p>
      </div>

      <!-- === EDIT PROFILE POPUP === -->
<div id="editProfilePopup" 
  style="display:none; position:fixed; top:0; left:0; width:100%; height:100%;
  background:rgba(0,0,0,0.6); justify-content:center; align-items:center; z-index:10000;">

  <div style="background:white; color:black; padding:20px; border-radius:10px; width:380px;">
    
    <span id="closeEditProfile" style="float:right; cursor:pointer; font-size:22px;">&times;</span>
    <h2>Edit Profile</h2>

    <form id="editProfileForm" style="margin-top:15px;">
      <label>Name</label>
      <input type="text" id="editName" style="width:100%; padding:8px; margin-bottom:10px;">

      <label>Email</label>
      <input type="email" id="editEmail" style="width:100%; padding:8px; margin-bottom:10px;">

      <label>Phone</label>
      <input type="text" id="editPhone" style="width:100%; padding:8px; margin-bottom:10px;">

      <label>Address</label>
      <input type="text" id="editAddress" style="width:100%; padding:8px; margin-bottom:20px;">

      <button type="submit" 
        style="width:100%; padding:10px; background:black; color:white; border:none; border-radius:5px; cursor:pointer;">
        💾 Save Changes
      </button>
    </form>
  </div>
</div>


      <h3>🧾 Transaction History</h3>
      <div id="transactionHistory" style="background:#f7f7f7; padding:10px; border-radius:5px;">
        <p>No transactions yet.</p>
      </div>

      <button id="logoutBtn" 
        style="margin-top:20px; width:100%; padding:10px; background:black; color:white; border:none; border-radius:5px; cursor:pointer;">
        🚪 Log Out
      </button>
    </div>
  </div>


  <!-- === JAVASCRIPT (ALWAYS AT THE BOTTOM) === -->
  <script src="js/dashboard.js"></script>

  <script>
    // === Notification Popup ===
    const notifBtn = document.querySelector('img[alt="Notifications"]');
    const notifPopup = document.getElementById('notificationPopup');
    const profilePopup = document.getElementById('profilePopup'); // (not used, but kept for compatibility)

    notifBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      notifPopup.style.display = notifPopup.style.display === 'flex' ? 'none' : 'flex';
      if (profilePopup) profilePopup.style.display = 'none';
    });

    window.addEventListener('click', (e) => {
      if (e.target === notifPopup) notifPopup.style.display = 'none';
    });

    // === PROFILE INFO MODAL LOGIC ===
    const profileInfoPopup = document.getElementById('profileInfoPopup');
    const closeProfileInfo = document.getElementById('closeProfileInfo');
    const logoutBtn = document.getElementById('logoutBtn');

    // When clicking the profile icon (top right)
    document.querySelector('img[alt="Profile"]').addEventListener('click', (e) => {
      e.stopPropagation();
      loadProfileInfo();
      loadTransactionHistory();
      profileInfoPopup.style.display = 'flex';
    });

    // Close the popup
    closeProfileInfo.addEventListener('click', () => {
      profileInfoPopup.style.display = 'none';
    });
    window.addEventListener('click', (e) => {
      if (e.target === profileInfoPopup) profileInfoPopup.style.display = 'none';
    });

    // Load stored user profile data
    function loadProfileInfo() {
      const profile = JSON.parse(localStorage.getItem('userProfile')) || {};
      document.getElementById('profileName').textContent = profile.name || "Not set";
      document.getElementById('profileEmail').textContent = profile.email || "Not set";
      document.getElementById('profilePhone').textContent = profile.phone || "Not set";
      document.getElementById('profileAddress').textContent = profile.address || "Not set";
    }

    // Load transaction history (bookings and rentals)
    function loadTransactionHistory() {
      const receipts = JSON.parse(localStorage.getItem('receipts')) || [];
      const container = document.getElementById('transactionHistory');
      container.innerHTML = "";

      if (receipts.length === 0) {
        container.innerHTML = "<p>No transactions yet.</p>";
        return;
      }

      receipts.forEach(r => {
        const div = document.createElement('div');
        div.style.borderBottom = "1px solid #ccc";
        div.style.padding = "5px 0";
        div.innerHTML = `
          <p><strong>${r.type}</strong> - ${r.car}</p>
          <p>Date: ${r.date} | Time: ${r.time}</p>
          <p><em>User: ${r.user}</em></p>
        `;
        container.appendChild(div);
      });
    }

    // Logout button
    logoutBtn.addEventListener('click', () => {
      if (confirm("Are you sure you want to log out?")) {
        localStorage.clear();
        alert("You have been logged out.");
        window.location.href = "login";
      }
    });

    // === EDIT PROFILE MODAL ===
const editProfileBtn = document.getElementById("editProfileBtn");
const editProfilePopup = document.getElementById("editProfilePopup");
const closeEditProfile = document.getElementById("closeEditProfile");
const editForm = document.getElementById("editProfileForm");

// Open edit profile modal
editProfileBtn.addEventListener("click", () => {
  const profile = JSON.parse(localStorage.getItem('userProfile')) || {};

  document.getElementById("editName").value = profile.name || "";
  document.getElementById("editEmail").value = profile.email || "";
  document.getElementById("editPhone").value = profile.phone || "";
  document.getElementById("editAddress").value = profile.address || "";

  editProfilePopup.style.display = "flex";
});

// Close popup
closeEditProfile.addEventListener("click", () => {
  editProfilePopup.style.display = "none";
});

window.addEventListener("click", (e) => {
  if (e.target === editProfilePopup) editProfilePopup.style.display = "none";
});

// Save updated profile
editForm.addEventListener("submit", (e) => {
  e.preventDefault();

  const updatedProfile = {
    name: document.getElementById("editName").value,
    email: document.getElementById("editEmail").value,
    phone: document.getElementById("editPhone").value,
    address: document.getElementById("editAddress").value
  };

  localStorage.setItem("userProfile", JSON.stringify(updatedProfile));

  alert("Profile updated successfully!");

  loadProfileInfo(); // refresh display
  editProfilePopup.style.display = "none";
});


  </script>
</body>
</html>
```

<a id="source-file-133"></a>
### 133 resources/views/user/login.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Rafakijay Car Rental Management System</title>

  <!-- CSS -->
  <link rel="stylesheet" href="{{ asset('assets/css/user/login.css') }}">

  <!-- Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>

<body>
  <div class="background">
    <div class="overlay"></div>

    <main>
      <div class="left-section">
        <h2 class="logo-login">RAFAKIJAY CAR RENTAL <br> MANAGEMENT SYSTEM</h2>
        <p class="tagline">The Key to Hassle-Free Car Rentals</p>

        <div class="login-box">
          <h3>Log in to your account</h3>

        <form action="{{ route('login.submit') }}" method="POST">
    @csrf
    <input type="email" name="email" placeholder="Email" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit" class="btn-link">Login</button>
</form>



          <p class="signup-text">Don’t have an account? <a href="{{ route('signup.form') }}" id="signupLink">Sign up</a></p>
        </div>
      </div>
    </main>
  </div>

  <script src="js/login.js"></script>
</body>
</html>
```

<a id="source-file-134"></a>
### 134 resources/views/user/profile.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile | Rafakijay Car Rental</title>

    <link rel="stylesheet" href="{{ asset('assets/css/user/profile.css') }}">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

</head>
<body>

<div class="background"></div>

<div class="menu-container">

    <!-- SIDEBAR -->
    <aside class="sidebar">
        <img src="{{ asset('assets/images/logocar.png.png') }}" class="logo">
        <ul>
            <li>
                <img src="{{ asset('assets/images/cars.png.png') }}">
                <a href="{{ route('user.vehicles') }}">Vehicles</a>
            </li>
            <li class="active">
                <img src="{{ asset('assets/images/user/images/profile2.png.png') }}">
                <a href="{{ route('user.profile') }}" class="active">Profile</a>
            </li>
            <li>
                <img src="{{ asset('assets/images/receipts.png.png') }}">
                <a href="{{ route('user.receipts') }}">Receipts</a>
            </li>
        </ul>
    </aside>

    <!-- MAIN -->
    <main class="main-content">
        <header>
            <h1>Profile</h1>

            <!-- PROFILE ICON -->
            <div class="icons">
                <img src="{{ asset('assets/images/user/images/profile.png.png') }}"
                     id="profileIcon"
                     alt="Profile">
            </div>
        </header>

        <!-- PROFILE FORM -->
        <section class="profile-form">
            <div class="profile-layout">

                <form id="profileForm" method="POST" action="{{ route('profile.storeAndBook') }}">
                    @csrf

                    <div class="form-columns">

                        <div class="column">
                            <input type="text" name="first_name" placeholder="First Name" required>
                            <input type="text" name="middle_name" placeholder="Middle Name">
                            <input type="text" name="last_name" placeholder="Last Name" required>

                            <select name="gender" required>
                                <option value="">Select Gender</option>
                                <option value="M">Male</option>
                                <option value="F">Female</option>
                            </select>
                        </div>

                        <div class="column">
                            <input type="date" name="birthdate" required>
                            <input type="text" name="address" placeholder="Address" required>
                            <input type="text" name="contact" placeholder="Contact" required>
                            <input type="text" name="license_number" placeholder="License Number">
                        </div>

                    </div>

                    @if($vehicle)
                        <input type="hidden" name="vehicle_id" value="{{ $vehicle->id }}">
                    @endif

                    <input type="hidden" name="pickup_date" id="pickup_date">
                    <input type="hidden" name="pickup_time" id="pickup_time">
                    <input type="hidden" name="rental_type" id="rental_type">

                    <button type="button" class="add-btn" id="openBooking">
                        Add Booking Details
                    </button>
                </form>

                @if($vehicle)
                    <div class="vehicle-summary">
                        <h3>Booking Vehicle</h3>
                        <img src="{{ asset('uploads/vehicles/'.$vehicle->image) }}" class="vehicle-img">
                        <p><strong>{{ $vehicle->brand }} {{ $vehicle->model }}</strong></p>
                        <p>Rate: ₱{{ number_format($vehicle->rate, 2) }} / day</p>
                    </div>
                @endif

            </div>
        </section>
    </main>
</div>

<!-- BOOKING POPUP -->
<div class="popup" id="bookingPopup">
    <div class="popup-box">
        <span class="close-btn" id="closeBooking">&times;</span>
        <h3>Booking Details</h3>

        <input type="date" id="b_date">
        <input type="time" id="b_time">

        <select id="b_type">
            <option value="">Select Rental Type</option>
            <option value="Whole Day">Whole Day</option>
            <option value="Half Day">Half Day</option>
        </select>

        <button class="add-btn" id="confirmBooking">Book</button>
    </div>
</div>

<!-- SUCCESS POPUP -->
<div class="popup" id="successPopup">
    <div class="popup-box">
        <h3>Booking Successful</h3>
        <p>Your booking has been saved.</p>
        <button class="add-btn" id="successOk">OK</button>
    </div>
</div>

<!-- PROFILE MODAL -->
<div id="profileModal" class="modal">
    <div class="modal-content">

        <img src="{{ asset('assets/images/user/images/profile.png.png') }}"
             style="width:80px;border-radius:50%;margin-bottom:10px;">

        <h3>User Profile</h3>

        <p><strong>Name:</strong> {{ auth()->user()->name }}</p>
        <p><strong>Email:</strong> {{ auth()->user()->email }}</p>
        <p><strong>Contact:</strong> {{ auth()->user()->contact }}</p>
        <p><strong>Address:</strong> {{ auth()->user()->address }}</p>

        <div class="modal-buttons">
            <a href="{{ route('user.profile') }}" class="btn">Edit Profile</a>

            <form method="POST" action="{{ route('logout') }}">
                @csrf
                <button type="submit" class="btn danger">Log Out</button>
            </form>

            <button class="cancelBtn">Cancel</button>
        </div>
    </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", () => {

    /* PROFILE MODAL */
    const profileIcon = document.getElementById("profileIcon");
    const profileModal = document.getElementById("profileModal");
    const cancelBtns = document.querySelectorAll(".cancelBtn");

    profileIcon.addEventListener("click", () => {
        profileModal.style.display = "flex";
    });

    cancelBtns.forEach(btn => {
        btn.addEventListener("click", () => {
            profileModal.style.display = "none";
        });
    });

    /* BOOKING LOGIC */
    const openBtn = document.getElementById("openBooking");
    const bookingPopup = document.getElementById("bookingPopup");
    const closeBookingBtn = document.getElementById("closeBooking");
    const confirmBookingBtn = document.getElementById("confirmBooking");
    const successPopup = document.getElementById("successPopup");
    const successOkBtn = document.getElementById("successOk");
    const profileForm = document.getElementById("profileForm");

    openBtn.onclick = () => {
        if (!profileForm.checkValidity()) {
            alert("Please complete the profile form.");
            return;
        }
        bookingPopup.style.display = "flex";
    };

    closeBookingBtn.onclick = () => {
        bookingPopup.style.display = "none";
    };

    confirmBookingBtn.onclick = () => {
        const date = b_date.value;
        const time = b_time.value;
        const type = b_type.value;

        if (!date || !time || !type) {
            alert("Please complete booking details.");
            return;
        }

        pickup_date.value = date;
        pickup_time.value = time;
        rental_type.value = type;

        const receipt = {
            type: "Car Rental Booking",
            date: date,
            time: time,
            duration: type,
            car_name: "{{ $vehicle ? $vehicle->brand.' '.$vehicle->model : 'N/A' }}",
            car_rate: "{{ $vehicle ? number_format($vehicle->rate, 2) : '0.00' }}",
            user: profileForm.first_name.value + " " + profileForm.last_name.value,
            gender: profileForm.gender.value,
            birthdate: profileForm.birthdate.value,
            address: profileForm.address.value,
            contact: profileForm.contact.value,
            license: profileForm.license_number.value
        };

        localStorage.setItem("latest_receipt", JSON.stringify(receipt));
        profileForm.submit();
    };

    @if(session('success'))
        successPopup.style.display = "flex";
    @endif

    successOkBtn.onclick = () => {
        window.location.href = "{{ route('user.receipts') }}";
    };

});
</script>

</body>
</html>
```

<a id="source-file-135"></a>
### 135 resources/views/user/receipts.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Receipts | Rafakijay Car Rental</title>

  <link rel="stylesheet" href="{{ asset('assets/css/user/receipts.css') }}">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

  <style>
    .status-badge {
      display: inline-block;
      padding: 6px 12px;
      border-radius: 999px;
      font-size: 12px;
      font-weight: 600;
      text-transform: uppercase;
    }

    .status-pending {
      background: #fff3cd;
      color: #856404;
    }

    .status-approved {
      background: #d4edda;
      color: #155724;
    }

    .status-denied {
      background: #f8d7da;
      color: #721c24;
    }
  </style>
</head>

<body>
<div class="background"></div>


  <main class="main-content">
    <header style="display:flex;justify-content:space-between;align-items:center;">
      <h1>Receipts</h1>
    </header>

    @if(session('success'))
      <div style="margin-bottom:15px;padding:12px;border-radius:8px;background:#e8f7e8;color:#1f7a1f;">
        {{ session('success') }}
      </div>
    @endif

    <section class="receipts-container">
      <div id="receiptsList">
        @forelse($rentals as $rental)
          <div class="receipt-card">
            <h3>Receipt No: R-{{ str_pad($rental->id, 5, '0', STR_PAD_LEFT) }}</h3>

            <div class="receipt-details">
              <h4>Booking Information</h4>
              <p><strong>Date:</strong> {{ \Carbon\Carbon::parse($rental->rental_start)->format('Y-m-d') }}</p>
              <p><strong>Time:</strong> {{ \Carbon\Carbon::parse($rental->rental_start)->format('H:i') }}</p>
              <p>
                <strong>Status:</strong>
                <span class="status-badge status-{{ $rental->status }}">
                  {{ ucfirst($rental->status) }}
                </span>
              </p>

              <hr>

              <h4>Vehicle Details</h4>
              <p><strong>Car:</strong> {{ optional($rental->vehicle)->brand }} {{ optional($rental->vehicle)->model }}</p>
              <p><strong>Rate:</strong> ₱{{ number_format(optional($rental->vehicle)->rate ?? 0, 2) }} / day</p>

              <hr>

              <h4>Payment Receipt</h4>
              <p><strong>File:</strong> {{ $rental->proof_file ?? 'N/A' }}</p>
            </div>
          </div>
        @empty
          <p class="no-receipts">No receipts found.</p>
        @endforelse
      </div>
    </section>
  </main>

</div>

</body>
</html>
```

<a id="source-file-136"></a>
### 136 resources/views/user/services.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Services | Rafakijay Car Rental</title>
  <link rel="stylesheet" href="{{asset(path: 'assets/css/user/services.css')}} " />
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>
<body>
  <div class="background">
    <div class="overlay"></div>

    <!-- Header with Navigation -->
    <header>
      <nav>
        <ul>
          <li><a href="login">HOME</a></li>
          <li><a href="aboutus">ABOUT US</a></li>
          <li><a href=""class="active">SERVICES</a></li>
          <li><a href="contact">CONTACT</a></li>
        </ul>
      </nav>
    </header>

    <!-- Main Content -->
    <main>
      <div class="info-box">
        <h1>Our Services</h1>
        <ul>
          <li>Daily, weekly, and monthly car rentals</li>
          <li>Airport pickups and drop-offs</li>
          <li>Luxury and economy vehicle options</li>
          <li>Online booking and customer support</li>
          <li>Insurance and roadside assistance</li>
        </ul>
      </div>
    </main>
  </div>

  <script>
    const contactForm = document.getElementById('contactForm');
    contactForm.addEventListener('submit', (e) => {
      e.preventDefault();
      alert("Your message has been sent! We will contact you soon.");
      contactForm.reset();
    });
  </script>
</body>
</html>
```

<a id="source-file-137"></a>
### 137 resources/views/user/signup.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sign Up | Rafakijay Car Rental</title>

    <link rel="stylesheet" href="{{asset(path: 'assets/css/user/signup.css')}}" >

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <div class="background">
        <div class="overlay"></div>

        <header>
            <nav>
                <ul>
                    <li><a href="{{ route('login.form') }}">LOGIN</a></li>
                    <li><a href="signup" class="active">SIGN UP</a></li>
                </ul>
            </nav>
        </header>

        <main>
            <div class="left-section">
                <h2 class="logo-signup">RAFAKIJAY CAR RENTAL <br> MANAGEMENT SYSTEM</h2>
                <p class="tagline-signup">Join us today for hassle-free rentals!</p>

                <div class="signup-box">
                    <h3>Create your account</h3>
                   <form action="{{ route('signup.store') }}" method="POST">
    @csrf

    <input type="text" name="name" placeholder="Full Name" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="text" name="contact" placeholder="Phone Number" required>
    <input type="text" name="address" placeholder="Address" required>
    <input type="password" name="password" placeholder="Password" required>
    <input type="password" name="password_confirmation" placeholder="Confirm Password" required>

    <button type="submit">Sign Up</button>
</form>

              @if(session('success'))
    <div id="successModal" class="modal">
        <div class="modal-content">
            <h3>Success</h3>
            <p>{{ session('success') }}</p>
            <button id="okBtn">OK</button>
        </div>
    </div>
@endif

@if(session('success'))
<script>
    document.getElementById('successModal').style.display = 'flex';

    document.getElementById('okBtn').addEventListener('click', function () {
        window.location.href = "{{ route('login.form') }}";
    });
</script>
@endif

        </main>
    </div>
</head>
</body>
```

<a id="source-file-138"></a>
### 138 resources/views/user/vehicles.blade.php

```php
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vehicles | Rafakijay Car Rental</title>

    <link rel="stylesheet" href="{{ asset('assets/css/user/vehicles.css') }}" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        .background { pointer-events: none !important; }
        header { position: relative !important; z-index: 10 !important; }
        .icons { position: relative !important; z-index: 99999 !important; }
        #profileIcon {
            cursor: pointer !important;
            pointer-events: auto !important;
            position: relative !important;
            z-index: 99999 !important;
        }

        .view-btn {
            background-color: #ffd700;
            color: #000;
            border: none;
            padding: 10px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            font-family: 'Poppins', sans-serif;
        }

        .view-btn:hover { opacity: 0.9; }

        .car-details-popup,
        .booking-modal,
        .processing-modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, 0.65);
            justify-content: center;
            align-items: center;
            z-index: 999999;
            padding: 20px;
        }

        .car-details-container,
        .booking-modal-content,
        .processing-content {
            background: #fff;
            width: 100%;
            max-width: 520px;
            border-radius: 14px;
            padding: 24px;
            position: relative;
            text-align: center;
            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.25);
            max-height: 90vh;
            overflow-y: auto;
        }

        .close-btn {
            position: absolute;
            top: 12px;
            right: 18px;
            font-size: 28px;
            cursor: pointer;
            font-weight: bold;
            color: #333;
        }

        #carImage {
            width: 100%;
            max-height: 240px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 15px;
        }

        #carName { margin: 10px 0 5px; font-size: 24px; }

        #carPrice {
            font-size: 20px;
            font-weight: 600;
            color: #222;
            margin-bottom: 18px;
        }

        .car-info-box {
            text-align: left;
            background: #f8f8f8;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 18px;
        }

        .car-info-box h3 { margin: 0 0 12px; font-size: 18px; }
        #carFeatures { margin: 0; padding-left: 18px; }
        #carFeatures li { margin-bottom: 8px; font-size: 14px; color: #333; }

        .action-buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-bottom: 16px;
            flex-wrap: wrap;
        }

        #bookNowBtn,
        .confirm-btn,
        .ok-btn {
            min-width: 140px;
            background-color: #ffd700;
            color: #000;
            border: none;
            border-radius: 6px;
            padding: 10px 16px;
            cursor: pointer;
            font-weight: 600;
            font-family: 'Poppins', sans-serif;
        }

        .booking-fields {
            text-align: left;
            background: #f4f4f4;
            border-radius: 10px;
            padding: 15px;
            margin-top: 10px;
        }

        .booking-fields h4 {
            margin: 0 0 12px;
            font-size: 17px;
            text-align: center;
        }

        .booking-fields label {
            display: block;
            margin: 10px 0 6px;
            font-weight: 600;
            font-size: 14px;
        }

        .booking-fields input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-family: 'Poppins', sans-serif;
            margin-bottom: 10px;
            box-sizing: border-box;
        }

        .confirm-btn { width: 100%; margin-top: 8px; }
        .ok-btn { margin-top: 15px; }

        .unavailable { opacity: 0.8; }
        .blurred { filter: blur(2px); }

        .processing-content h3 { margin: 0 0 10px; font-size: 22px; }
        .processing-content p { margin: 0; font-size: 15px; color: #555; }

        @media (max-width: 600px) {
            .car-details-container,
            .booking-modal-content {
                padding: 18px;
            }

            .action-buttons { flex-direction: column; }

            #bookNowBtn,
            .confirm-btn,
            .ok-btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>

<div class="background"></div>

<div class="menu-container">
    <aside class="sidebar">
        <img src="{{ asset('assets/images/user/images/logocar.png.png') }}" class="logo" alt="Logo">
        <ul>
            <li class="active">
                <img src="{{ asset('assets/images/user/images/cars.png.png') }}" alt="Vehicles Icon">
                <a href="{{ route('user.vehicles') }}" class="active">Vehicles</a>
            </li>
            <li>
                <img src="{{ asset('assets/images/user/images/profile2.png.png') }}" alt="Profile Icon">
                <a href="{{ route('user.profile') }}">Profile</a>
            </li>
            <li>
                <img src="{{ asset('assets/images/receipts.png.png') }}" alt="Receipts Icon">
                <a href="{{ route('user.receipts') }}">Receipts</a>
            </li>
        </ul>
    </aside>

    <main class="main-content">
        <header>
            <h1>Vehicles</h1>
            <div class="icons">
                <img src="{{ asset('assets/images/user/images/profile.png.png') }}" id="profileIcon" alt="Profile">
            </div>
        </header>

        <section class="vehicles-grid">
            @foreach($vehicles as $vehicle)
                <div
                    class="vehicle-card {{ $vehicle->status !== 'Available' ? 'unavailable' : '' }}"
                    data-car-id="{{ $vehicle->id }}"
                    data-brand="{{ $vehicle->brand }}"
                    data-model="{{ $vehicle->model }}"
                    data-rate="{{ number_format($vehicle->rate, 2) }}"
                    data-seats="{{ $vehicle->seats ?? 5 }}"
                    data-transmission="{{ $vehicle->transmission ?? 'Automatic' }}"
                    data-fuel="{{ $vehicle->fuel ?? 'Gasoline' }}"
                    data-status="{{ $vehicle->status }}"
                    data-image="{{ $vehicle->image ? asset('uploads/vehicles/'.$vehicle->image).'?v='.time() : asset('assets/images/default-car.png') }}"
                >
                    <img
                        src="{{ $vehicle->image ? asset('uploads/vehicles/'.$vehicle->image).'?v='.time() : asset('assets/images/default-car.png') }}"
                        class="{{ $vehicle->status !== 'Available' ? 'blurred' : '' }}"
                        alt="Vehicle"
                    >

                    <h2>{{ $vehicle->brand }} {{ $vehicle->model }}</h2>

                    <p class="price">
                        ₱{{ number_format($vehicle->rate, 2) }} <span>per day</span>
                    </p>

                    @if($vehicle->status === 'Available')
                        <button class="view-btn" type="button">See More</button>
                    @else
                        <button class="unavailable-btn" type="button" disabled>Unavailable</button>
                    @endif
                </div>
            @endforeach
        </section>
    </main>
</div>

<div id="carDetailsPopup" class="car-details-popup">
    <div class="car-details-container">
        <span id="closeCarDetails" class="close-btn">&times;</span>

        <img id="carImage" src="" alt="Vehicle Image">
        <h2 id="carName"></h2>
        <p class="price" id="carPrice"></p>

        <div class="car-info-box">
            <h3>Car Details</h3>
            <ul id="carFeatures"></ul>
        </div>

        <div class="action-buttons">
            <button id="bookNowBtn" type="button">Book Now</button>
        </div>
    </div>
</div>

<div id="bookingModal" class="booking-modal">
    <div class="booking-modal-content">
        <span id="closeBookingModal" class="close-btn">&times;</span>

        <form id="bookNowForm" action="{{ route('rentals.store') }}" method="POST" enctype="multipart/form-data">
            @csrf
            <input type="hidden" name="vehicle_id" id="bookVehicleId">

            <div class="booking-fields">
                <h4>Book Vehicle</h4>

                <label for="bookDate">Select Date</label>
                <input type="date" id="bookDate" name="date" required>

                <label for="bookTime">Select Time</label>
                <input type="time" id="bookTime" name="time" required>

                <label for="bookProof">Upload File or Image</label>
                <input
                    type="file"
                    id="bookProof"
                    name="proof_file"
                    accept="image/*,.pdf,.doc,.docx"
                    required
                >

                <button id="confirmBookBtn" class="confirm-btn" type="submit">
                    Confirm Booking
                </button>
            </div>
        </form>
    </div>
</div>

<div id="processingModal" class="processing-modal">
    <div class="processing-content" id="processingContent">
        <h3>Your transaction is being processed.</h3>
        <p>Please wait...</p>
    </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const carDetailsPopup = document.getElementById("carDetailsPopup");
    const closeCarDetails = document.getElementById("closeCarDetails");
    const carImage = document.getElementById("carImage");
    const carName = document.getElementById("carName");
    const carPrice = document.getElementById("carPrice");
    const carFeatures = document.getElementById("carFeatures");
    const bookNowBtn = document.getElementById("bookNowBtn");

    const bookingModal = document.getElementById("bookingModal");
    const closeBookingModal = document.getElementById("closeBookingModal");
    const bookNowForm = document.getElementById("bookNowForm");
    const processingModal = document.getElementById("processingModal");
    const processingContent = document.getElementById("processingContent");

    const bookVehicleId = document.getElementById("bookVehicleId");
    const bookDate = document.getElementById("bookDate");
    const bookTime = document.getElementById("bookTime");
    const bookProof = document.getElementById("bookProof");

    let selectedVehicleId = null;

    document.querySelectorAll(".vehicle-card .view-btn").forEach(btn => {
        btn.addEventListener("click", () => {
            const card = btn.closest(".vehicle-card");
            if (!card) return;

            selectedVehicleId = card.dataset.carId || "";
            const brand = card.dataset.brand || "";
            const model = card.dataset.model || "";
            const rate = card.dataset.rate || "0.00";
            const seats = card.dataset.seats || "5";
            const transmission = card.dataset.transmission || "Automatic";
            const fuel = card.dataset.fuel || "Gasoline";
            const status = card.dataset.status || "Available";
            const image = card.dataset.image || "";

            carImage.src = image;
            carName.textContent = `${brand} ${model}`.trim();
            carPrice.innerHTML = "₱" + rate + ' <span>per day</span>';

            carFeatures.innerHTML = `
                <li><strong>Brand:</strong> ${brand}</li>
                <li><strong>Model:</strong> ${model}</li>
                <li><strong>Seats:</strong> ${seats}</li>
                <li><strong>Transmission:</strong> ${transmission}</li>
                <li><strong>Fuel:</strong> ${fuel}</li>
                <li><strong>Status:</strong> ${status}</li>
            `;

            carDetailsPopup.style.display = "flex";
        });
    });

    closeCarDetails.addEventListener("click", () => {
        carDetailsPopup.style.display = "none";
    });

    closeBookingModal.addEventListener("click", () => {
        bookingModal.style.display = "none";
    });

    bookNowBtn.addEventListener("click", () => {
        if (!selectedVehicleId) return;

        bookVehicleId.value = selectedVehicleId;
        bookDate.value = "";
        bookTime.value = "";
        bookProof.value = "";

        carDetailsPopup.style.display = "none";
        bookingModal.style.display = "flex";
    });

    window.addEventListener("click", (e) => {
        if (e.target === carDetailsPopup) {
            carDetailsPopup.style.display = "none";
        }

        if (e.target === bookingModal) {
            bookingModal.style.display = "none";
        }
    });

    bookNowForm.addEventListener("submit", (e) => {
        if (!bookDate.value || !bookTime.value || !bookProof.value) {
            e.preventDefault();
            alert("Please select booking date, time, and upload a file or image.");
            return;
        }

        e.preventDefault();

        bookingModal.style.display = "none";
        processingModal.style.display = "flex";

        processingContent.innerHTML = `
            <h3>Your transaction is being processed.</h3>
            <p>Please wait...</p>
        `;

        setTimeout(() => {
            processingContent.innerHTML = `
                <h3>Your transaction is being processed.</h3>
                <p>Please wait...</p>
                <button id="okBtn" class="ok-btn" type="button">OK</button>
            `;

            document.getElementById("okBtn").addEventListener("click", () => {
                bookNowForm.submit();
            });
        }, 1500);
    });
});
</script>

</body>
</html>
```

<a id="source-file-139"></a>
### 139 resources/views/welcome.blade.php

```php
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <title>{{ config('app.name', 'Laravel') }}</title>

        <!-- Fonts -->
        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=instrument-sans:400,500,600" rel="stylesheet" />

        <!-- Styles / Scripts -->
        @if (file_exists(public_path('build/manifest.json')) || file_exists(public_path('hot')))
            @vite(['resources/css/app.css', 'resources/js/app.js'])
        @else
            <style>
                /*! tailwindcss v4.0.7 | MIT License | https://tailwindcss.com */@layer theme{:root,:host{--font-sans:'Instrument Sans',ui-sans-serif,system-ui,sans-serif,"Apple Color Emoji","Segoe UI Emoji","Segoe UI Symbol","Noto Color Emoji";--font-serif:ui-serif,Georgia,Cambria,"Times New Roman",Times,serif;--font-mono:ui-monospace,SFMono-Regular,Menlo,Monaco,Consolas,"Liberation Mono","Courier New",monospace;--color-red-50:oklch(.971 .013 17.38);--color-red-100:oklch(.936 .032 17.717);--color-red-200:oklch(.885 .062 18.334);--color-red-300:oklch(.808 .114 19.571);--color-red-400:oklch(.704 .191 22.216);--color-red-500:oklch(.637 .237 25.331);--color-red-600:oklch(.577 .245 27.325);--color-red-700:oklch(.505 .213 27.518);--color-red-800:oklch(.444 .177 26.899);--color-red-900:oklch(.396 .141 25.723);--color-red-950:oklch(.258 .092 26.042);--color-orange-50:oklch(.98 .016 73.684);--color-orange-100:oklch(.954 .038 75.164);--color-orange-200:oklch(.901 .076 70.697);--color-orange-300:oklch(.837 .128 66.29);--color-orange-400:oklch(.75 .183 55.934);--color-orange-500:oklch(.705 .213 47.604);--color-orange-600:oklch(.646 .222 41.116);--color-orange-700:oklch(.553 .195 38.402);--color-orange-800:oklch(.47 .157 37.304);--color-orange-900:oklch(.408 .123 38.172);--color-orange-950:oklch(.266 .079 36.259);--color-amber-50:oklch(.987 .022 95.277);--color-amber-100:oklch(.962 .059 95.617);--color-amber-200:oklch(.924 .12 95.746);--color-amber-300:oklch(.879 .169 91.605);--color-amber-400:oklch(.828 .189 84.429);--color-amber-500:oklch(.769 .188 70.08);--color-amber-600:oklch(.666 .179 58.318);--color-amber-700:oklch(.555 .163 48.998);--color-amber-800:oklch(.473 .137 46.201);--color-amber-900:oklch(.414 .112 45.904);--color-amber-950:oklch(.279 .077 45.635);--color-yellow-50:oklch(.987 .026 102.212);--color-yellow-100:oklch(.973 .071 103.193);--color-yellow-200:oklch(.945 .129 101.54);--color-yellow-300:oklch(.905 .182 98.111);--color-yellow-400:oklch(.852 .199 91.936);--color-yellow-500:oklch(.795 .184 86.047);--color-yellow-600:oklch(.681 .162 75.834);--color-yellow-700:oklch(.554 .135 66.442);--color-yellow-800:oklch(.476 .114 61.907);--color-yellow-900:oklch(.421 .095 57.708);--color-yellow-950:oklch(.286 .066 53.813);--color-lime-50:oklch(.986 .031 120.757);--color-lime-100:oklch(.967 .067 122.328);--color-lime-200:oklch(.938 .127 124.321);--color-lime-300:oklch(.897 .196 126.665);--color-lime-400:oklch(.841 .238 128.85);--color-lime-500:oklch(.768 .233 130.85);--color-lime-600:oklch(.648 .2 131.684);--color-lime-700:oklch(.532 .157 131.589);--color-lime-800:oklch(.453 .124 130.933);--color-lime-900:oklch(.405 .101 131.063);--color-lime-950:oklch(.274 .072 132.109);--color-green-50:oklch(.982 .018 155.826);--color-green-100:oklch(.962 .044 156.743);--color-green-200:oklch(.925 .084 155.995);--color-green-300:oklch(.871 .15 154.449);--color-green-400:oklch(.792 .209 151.711);--color-green-500:oklch(.723 .219 149.579);--color-green-600:oklch(.627 .194 149.214);--color-green-700:oklch(.527 .154 150.069);--color-green-800:oklch(.448 .119 151.328);--color-green-900:oklch(.393 .095 152.535);--color-green-950:oklch(.266 .065 152.934);--color-emerald-50:oklch(.979 .021 166.113);--color-emerald-100:oklch(.95 .052 163.051);--color-emerald-200:oklch(.905 .093 164.15);--color-emerald-300:oklch(.845 .143 164.978);--color-emerald-400:oklch(.765 .177 163.223);--color-emerald-500:oklch(.696 .17 162.48);--color-emerald-600:oklch(.596 .145 163.225);--color-emerald-700:oklch(.508 .118 165.612);--color-emerald-800:oklch(.432 .095 166.913);--color-emerald-900:oklch(.378 .077 168.94);--color-emerald-950:oklch(.262 .051 172.552);--color-teal-50:oklch(.984 .014 180.72);--color-teal-100:oklch(.953 .051 180.801);--color-teal-200:oklch(.91 .096 180.426);--color-teal-300:oklch(.855 .138 181.071);--color-teal-400:oklch(.777 .152 181.912);--color-teal-500:oklch(.704 .14 182.503);--color-teal-600:oklch(.6 .118 184.704);--color-teal-700:oklch(.511 .096 186.391);--color-teal-800:oklch(.437 .078 188.216);--color-teal-900:oklch(.386 .063 188.416);--color-teal-950:oklch(.277 .046 192.524);--color-cyan-50:oklch(.984 .019 200.873);--color-cyan-100:oklch(.956 .045 203.388);--color-cyan-200:oklch(.917 .08 205.041);--color-cyan-300:oklch(.865 .127 207.078);--color-cyan-400:oklch(.789 .154 211.53);--color-cyan-500:oklch(.715 .143 215.221);--color-cyan-600:oklch(.609 .126 221.723);--color-cyan-700:oklch(.52 .105 223.128);--color-cyan-800:oklch(.45 .085 224.283);--color-cyan-900:oklch(.398 .07 227.392);--color-cyan-950:oklch(.302 .056 229.695);--color-sky-50:oklch(.977 .013 236.62);--color-sky-100:oklch(.951 .026 236.824);--color-sky-200:oklch(.901 .058 230.902);--color-sky-300:oklch(.828 .111 230.318);--color-sky-400:oklch(.746 .16 232.661);--color-sky-500:oklch(.685 .169 237.323);--color-sky-600:oklch(.588 .158 241.966);--color-sky-700:oklch(.5 .134 242.749);--color-sky-800:oklch(.443 .11 240.79);--color-sky-900:oklch(.391 .09 240.876);--color-sky-950:oklch(.293 .066 243.157);--color-blue-50:oklch(.97 .014 254.604);--color-blue-100:oklch(.932 .032 255.585);--color-blue-200:oklch(.882 .059 254.128);--color-blue-300:oklch(.809 .105 251.813);--color-blue-400:oklch(.707 .165 254.624);--color-blue-500:oklch(.623 .214 259.815);--color-blue-600:oklch(.546 .245 262.881);--color-blue-700:oklch(.488 .243 264.376);--color-blue-800:oklch(.424 .199 265.638);--color-blue-900:oklch(.379 .146 265.522);--color-blue-950:oklch(.282 .091 267.935);--color-indigo-50:oklch(.962 .018 272.314);--color-indigo-100:oklch(.93 .034 272.788);--color-indigo-200:oklch(.87 .065 274.039);--color-indigo-300:oklch(.785 .115 274.713);--color-indigo-400:oklch(.673 .182 276.935);--color-indigo-500:oklch(.585 .233 277.117);--color-indigo-600:oklch(.511 .262 276.966);--color-indigo-700:oklch(.457 .24 277.023);--color-indigo-800:oklch(.398 .195 277.366);--color-indigo-900:oklch(.359 .144 278.697);--color-indigo-950:oklch(.257 .09 281.288);--color-violet-50:oklch(.969 .016 293.756);--color-violet-100:oklch(.943 .029 294.588);--color-violet-200:oklch(.894 .057 293.283);--color-violet-300:oklch(.811 .111 293.571);--color-violet-400:oklch(.702 .183 293.541);--color-violet-500:oklch(.606 .25 292.717);--color-violet-600:oklch(.541 .281 293.009);--color-violet-700:oklch(.491 .27 292.581);--color-violet-800:oklch(.432 .232 292.759);--color-violet-900:oklch(.38 .189 293.745);--color-violet-950:oklch(.283 .141 291.089);--color-purple-50:oklch(.977 .014 308.299);--color-purple-100:oklch(.946 .033 307.174);--color-purple-200:oklch(.902 .063 306.703);--color-purple-300:oklch(.827 .119 306.383);--color-purple-400:oklch(.714 .203 305.504);--color-purple-500:oklch(.627 .265 303.9);--color-purple-600:oklch(.558 .288 302.321);--color-purple-700:oklch(.496 .265 301.924);--color-purple-800:oklch(.438 .218 303.724);--color-purple-900:oklch(.381 .176 304.987);--color-purple-950:oklch(.291 .149 302.717);--color-fuchsia-50:oklch(.977 .017 320.058);--color-fuchsia-100:oklch(.952 .037 318.852);--color-fuchsia-200:oklch(.903 .076 319.62);--color-fuchsia-300:oklch(.833 .145 321.434);--color-fuchsia-400:oklch(.74 .238 322.16);--color-fuchsia-500:oklch(.667 .295 322.15);--color-fuchsia-600:oklch(.591 .293 322.896);--color-fuchsia-700:oklch(.518 .253 323.949);--color-fuchsia-800:oklch(.452 .211 324.591);--color-fuchsia-900:oklch(.401 .17 325.612);--color-fuchsia-950:oklch(.293 .136 325.661);--color-pink-50:oklch(.971 .014 343.198);--color-pink-100:oklch(.948 .028 342.258);--color-pink-200:oklch(.899 .061 343.231);--color-pink-300:oklch(.823 .12 346.018);--color-pink-400:oklch(.718 .202 349.761);--color-pink-500:oklch(.656 .241 354.308);--color-pink-600:oklch(.592 .249 .584);--color-pink-700:oklch(.525 .223 3.958);--color-pink-800:oklch(.459 .187 3.815);--color-pink-900:oklch(.408 .153 2.432);--color-pink-950:oklch(.284 .109 3.907);--color-rose-50:oklch(.969 .015 12.422);--color-rose-100:oklch(.941 .03 12.58);--color-rose-200:oklch(.892 .058 10.001);--color-rose-300:oklch(.81 .117 11.638);--color-rose-400:oklch(.712 .194 13.428);--color-rose-500:oklch(.645 .246 16.439);--color-rose-600:oklch(.586 .253 17.585);--color-rose-700:oklch(.514 .222 16.935);--color-rose-800:oklch(.455 .188 13.697);--color-rose-900:oklch(.41 .159 10.272);--color-rose-950:oklch(.271 .105 12.094);--color-slate-50:oklch(.984 .003 247.858);--color-slate-100:oklch(.968 .007 247.896);--color-slate-200:oklch(.929 .013 255.508);--color-slate-300:oklch(.869 .022 252.894);--color-slate-400:oklch(.704 .04 256.788);--color-slate-500:oklch(.554 .046 257.417);--color-slate-600:oklch(.446 .043 257.281);--color-slate-700:oklch(.372 .044 257.287);--color-slate-800:oklch(.279 .041 260.031);--color-slate-900:oklch(.208 .042 265.755);--color-slate-950:oklch(.129 .042 264.695);--color-gray-50:oklch(.985 .002 247.839);--color-gray-100:oklch(.967 .003 264.542);--color-gray-200:oklch(.928 .006 264.531);--color-gray-300:oklch(.872 .01 258.338);--color-gray-400:oklch(.707 .022 261.325);--color-gray-500:oklch(.551 .027 264.364);--color-gray-600:oklch(.446 .03 256.802);--color-gray-700:oklch(.373 .034 259.733);--color-gray-800:oklch(.278 .033 256.848);--color-gray-900:oklch(.21 .034 264.665);--color-gray-950:oklch(.13 .028 261.692);--color-zinc-50:oklch(.985 0 0);--color-zinc-100:oklch(.967 .001 286.375);--color-zinc-200:oklch(.92 .004 286.32);--color-zinc-300:oklch(.871 .006 286.286);--color-zinc-400:oklch(.705 .015 286.067);--color-zinc-500:oklch(.552 .016 285.938);--color-zinc-600:oklch(.442 .017 285.786);--color-zinc-700:oklch(.37 .013 285.805);--color-zinc-800:oklch(.274 .006 286.033);--color-zinc-900:oklch(.21 .006 285.885);--color-zinc-950:oklch(.141 .005 285.823);--color-neutral-50:oklch(.985 0 0);--color-neutral-100:oklch(.97 0 0);--color-neutral-200:oklch(.922 0 0);--color-neutral-300:oklch(.87 0 0);--color-neutral-400:oklch(.708 0 0);--color-neutral-500:oklch(.556 0 0);--color-neutral-600:oklch(.439 0 0);--color-neutral-700:oklch(.371 0 0);--color-neutral-800:oklch(.269 0 0);--color-neutral-900:oklch(.205 0 0);--color-neutral-950:oklch(.145 0 0);--color-stone-50:oklch(.985 .001 106.423);--color-stone-100:oklch(.97 .001 106.424);--color-stone-200:oklch(.923 .003 48.717);--color-stone-300:oklch(.869 .005 56.366);--color-stone-400:oklch(.709 .01 56.259);--color-stone-500:oklch(.553 .013 58.071);--color-stone-600:oklch(.444 .011 73.639);--color-stone-700:oklch(.374 .01 67.558);--color-stone-800:oklch(.268 .007 34.298);--color-stone-900:oklch(.216 .006 56.043);--color-stone-950:oklch(.147 .004 49.25);--color-black:#000;--color-white:#fff;--spacing:.25rem;--breakpoint-sm:40rem;--breakpoint-md:48rem;--breakpoint-lg:64rem;--breakpoint-xl:80rem;--breakpoint-2xl:96rem;--container-3xs:16rem;--container-2xs:18rem;--container-xs:20rem;--container-sm:24rem;--container-md:28rem;--container-lg:32rem;--container-xl:36rem;--container-2xl:42rem;--container-3xl:48rem;--container-4xl:56rem;--container-5xl:64rem;--container-6xl:72rem;--container-7xl:80rem;--text-xs:.75rem;--text-xs--line-height:calc(1/.75);--text-sm:.875rem;--text-sm--line-height:calc(1.25/.875);--text-base:1rem;--text-base--line-height: 1.5 ;--text-lg:1.125rem;--text-lg--line-height:calc(1.75/1.125);--text-xl:1.25rem;--text-xl--line-height:calc(1.75/1.25);--text-2xl:1.5rem;--text-2xl--line-height:calc(2/1.5);--text-3xl:1.875rem;--text-3xl--line-height: 1.2 ;--text-4xl:2.25rem;--text-4xl--line-height:calc(2.5/2.25);--text-5xl:3rem;--text-5xl--line-height:1;--text-6xl:3.75rem;--text-6xl--line-height:1;--text-7xl:4.5rem;--text-7xl--line-height:1;--text-8xl:6rem;--text-8xl--line-height:1;--text-9xl:8rem;--text-9xl--line-height:1;--font-weight-thin:100;--font-weight-extralight:200;--font-weight-light:300;--font-weight-normal:400;--font-weight-medium:500;--font-weight-semibold:600;--font-weight-bold:700;--font-weight-extrabold:800;--font-weight-black:900;--tracking-tighter:-.05em;--tracking-tight:-.025em;--tracking-normal:0em;--tracking-wide:.025em;--tracking-wider:.05em;--tracking-widest:.1em;--leading-tight:1.25;--leading-snug:1.375;--leading-normal:1.5;--leading-relaxed:1.625;--leading-loose:2;--radius-xs:.125rem;--radius-sm:.25rem;--radius-md:.375rem;--radius-lg:.5rem;--radius-xl:.75rem;--radius-2xl:1rem;--radius-3xl:1.5rem;--radius-4xl:2rem;--shadow-2xs:0 1px #0000000d;--shadow-xs:0 1px 2px 0 #0000000d;--shadow-sm:0 1px 3px 0 #0000001a,0 1px 2px -1px #0000001a;--shadow-md:0 4px 6px -1px #0000001a,0 2px 4px -2px #0000001a;--shadow-lg:0 10px 15px -3px #0000001a,0 4px 6px -4px #0000001a;--shadow-xl:0 20px 25px -5px #0000001a,0 8px 10px -6px #0000001a;--shadow-2xl:0 25px 50px -12px #00000040;--inset-shadow-2xs:inset 0 1px #0000000d;--inset-shadow-xs:inset 0 1px 1px #0000000d;--inset-shadow-sm:inset 0 2px 4px #0000000d;--drop-shadow-xs:0 1px 1px #0000000d;--drop-shadow-sm:0 1px 2px #00000026;--drop-shadow-md:0 3px 3px #0000001f;--drop-shadow-lg:0 4px 4px #00000026;--drop-shadow-xl:0 9px 7px #0000001a;--drop-shadow-2xl:0 25px 25px #00000026;--ease-in:cubic-bezier(.4,0,1,1);--ease-out:cubic-bezier(0,0,.2,1);--ease-in-out:cubic-bezier(.4,0,.2,1);--animate-spin:spin 1s linear infinite;--animate-ping:ping 1s cubic-bezier(0,0,.2,1)infinite;--animate-pulse:pulse 2s cubic-bezier(.4,0,.6,1)infinite;--animate-bounce:bounce 1s infinite;--blur-xs:4px;--blur-sm:8px;--blur-md:12px;--blur-lg:16px;--blur-xl:24px;--blur-2xl:40px;--blur-3xl:64px;--perspective-dramatic:100px;--perspective-near:300px;--perspective-normal:500px;--perspective-midrange:800px;--perspective-distant:1200px;--aspect-video:16/9;--default-transition-duration:.15s;--default-transition-timing-function:cubic-bezier(.4,0,.2,1);--default-font-family:var(--font-sans);--default-font-feature-settings:var(--font-sans--font-feature-settings);--default-font-variation-settings:var(--font-sans--font-variation-settings);--default-mono-font-family:var(--font-mono);--default-mono-font-feature-settings:var(--font-mono--font-feature-settings);--default-mono-font-variation-settings:var(--font-mono--font-variation-settings)}}@layer base{*,:after,:before,::backdrop{box-sizing:border-box;border:0 solid;margin:0;padding:0}::file-selector-button{box-sizing:border-box;border:0 solid;margin:0;padding:0}html,:host{-webkit-text-size-adjust:100%;-moz-tab-size:4;tab-size:4;line-height:1.5;font-family:var(--default-font-family,ui-sans-serif,system-ui,sans-serif,"Apple Color Emoji","Segoe UI Emoji","Segoe UI Symbol","Noto Color Emoji");font-feature-settings:var(--default-font-feature-settings,normal);font-variation-settings:var(--default-font-variation-settings,normal);-webkit-tap-highlight-color:transparent}body{line-height:inherit}hr{height:0;color:inherit;border-top-width:1px}abbr:where([title]){-webkit-text-decoration:underline dotted;text-decoration:underline dotted}h1,h2,h3,h4,h5,h6{font-size:inherit;font-weight:inherit}a{color:inherit;-webkit-text-decoration:inherit;text-decoration:inherit}b,strong{font-weight:bolder}code,kbd,samp,pre{font-family:var(--default-mono-font-family,ui-monospace,SFMono-Regular,Menlo,Monaco,Consolas,"Liberation Mono","Courier New",monospace);font-feature-settings:var(--default-mono-font-feature-settings,normal);font-variation-settings:var(--default-mono-font-variation-settings,normal);font-size:1em}small{font-size:80%}sub,sup{vertical-align:baseline;font-size:75%;line-height:0;position:relative}sub{bottom:-.25em}sup{top:-.5em}table{text-indent:0;border-color:inherit;border-collapse:collapse}:-moz-focusring{outline:auto}progress{vertical-align:baseline}summary{display:list-item}ol,ul,menu{list-style:none}img,svg,video,canvas,audio,iframe,embed,object{vertical-align:middle;display:block}img,video{max-width:100%;height:auto}button,input,select,optgroup,textarea{font:inherit;font-feature-settings:inherit;font-variation-settings:inherit;letter-spacing:inherit;color:inherit;opacity:1;background-color:#0000;border-radius:0}::file-selector-button{font:inherit;font-feature-settings:inherit;font-variation-settings:inherit;letter-spacing:inherit;color:inherit;opacity:1;background-color:#0000;border-radius:0}:where(select:is([multiple],[size])) optgroup{font-weight:bolder}:where(select:is([multiple],[size])) optgroup option{padding-inline-start:20px}::file-selector-button{margin-inline-end:4px}::placeholder{opacity:1;color:color-mix(in oklab,currentColor 50%,transparent)}textarea{resize:vertical}::-webkit-search-decoration{-webkit-appearance:none}::-webkit-date-and-time-value{min-height:1lh;text-align:inherit}::-webkit-datetime-edit{display:inline-flex}::-webkit-datetime-edit-fields-wrapper{padding:0}::-webkit-datetime-edit{padding-block:0}::-webkit-datetime-edit-year-field{padding-block:0}::-webkit-datetime-edit-month-field{padding-block:0}::-webkit-datetime-edit-day-field{padding-block:0}::-webkit-datetime-edit-hour-field{padding-block:0}::-webkit-datetime-edit-minute-field{padding-block:0}::-webkit-datetime-edit-second-field{padding-block:0}::-webkit-datetime-edit-millisecond-field{padding-block:0}::-webkit-datetime-edit-meridiem-field{padding-block:0}:-moz-ui-invalid{box-shadow:none}button,input:where([type=button],[type=reset],[type=submit]){-webkit-appearance:button;-moz-appearance:button;appearance:button}::file-selector-button{-webkit-appearance:button;-moz-appearance:button;appearance:button}::-webkit-inner-spin-button{height:auto}::-webkit-outer-spin-button{height:auto}[hidden]:where(:not([hidden=until-found])){display:none!important}}@layer components;@layer utilities{.absolute{position:absolute}.relative{position:relative}.static{position:static}.inset-0{inset:calc(var(--spacing)*0)}.-mt-\[4\.9rem\]{margin-top:-4.9rem}.-mb-px{margin-bottom:-1px}.mb-1{margin-bottom:calc(var(--spacing)*1)}.mb-2{margin-bottom:calc(var(--spacing)*2)}.mb-4{margin-bottom:calc(var(--spacing)*4)}.mb-6{margin-bottom:calc(var(--spacing)*6)}.-ml-8{margin-left:calc(var(--spacing)*-8)}.flex{display:flex}.hidden{display:none}.inline-block{display:inline-block}.inline-flex{display:inline-flex}.table{display:table}.aspect-\[335\/376\]{aspect-ratio:335/376}.h-1{height:calc(var(--spacing)*1)}.h-1\.5{height:calc(var(--spacing)*1.5)}.h-2{height:calc(var(--spacing)*2)}.h-2\.5{height:calc(var(--spacing)*2.5)}.h-3{height:calc(var(--spacing)*3)}.h-3\.5{height:calc(var(--spacing)*3.5)}.h-14{height:calc(var(--spacing)*14)}.h-14\.5{height:calc(var(--spacing)*14.5)}.min-h-screen{min-height:100vh}.w-1{width:calc(var(--spacing)*1)}.w-1\.5{width:calc(var(--spacing)*1.5)}.w-2{width:calc(var(--spacing)*2)}.w-2\.5{width:calc(var(--spacing)*2.5)}.w-3{width:calc(var(--spacing)*3)}.w-3\.5{width:calc(var(--spacing)*3.5)}.w-\[448px\]{width:448px}.w-full{width:100%}.max-w-\[335px\]{max-width:335px}.max-w-none{max-width:none}.flex-1{flex:1}.shrink-0{flex-shrink:0}.translate-y-0{--tw-translate-y:calc(var(--spacing)*0);translate:var(--tw-translate-x)var(--tw-translate-y)}.transform{transform:var(--tw-rotate-x)var(--tw-rotate-y)var(--tw-rotate-z)var(--tw-skew-x)var(--tw-skew-y)}.flex-col{flex-direction:column}.flex-col-reverse{flex-direction:column-reverse}.items-center{align-items:center}.justify-center{justify-content:center}.justify-end{justify-content:flex-end}.gap-3{gap:calc(var(--spacing)*3)}.gap-4{gap:calc(var(--spacing)*4)}:where(.space-x-1>:not(:last-child)){--tw-space-x-reverse:0;margin-inline-start:calc(calc(var(--spacing)*1)*var(--tw-space-x-reverse));margin-inline-end:calc(calc(var(--spacing)*1)*calc(1 - var(--tw-space-x-reverse)))}.overflow-hidden{overflow:hidden}.rounded-full{border-radius:3.40282e38px}.rounded-sm{border-radius:var(--radius-sm)}.rounded-t-lg{border-top-left-radius:var(--radius-lg);border-top-right-radius:var(--radius-lg)}.rounded-br-lg{border-bottom-right-radius:var(--radius-lg)}.rounded-bl-lg{border-bottom-left-radius:var(--radius-lg)}.border{border-style:var(--tw-border-style);border-width:1px}.border-\[\#19140035\]{border-color:#19140035}.border-\[\#e3e3e0\]{border-color:#e3e3e0}.border-black{border-color:var(--color-black)}.border-transparent{border-color:#0000}.bg-\[\#1b1b18\]{background-color:#1b1b18}.bg-\[\#FDFDFC\]{background-color:#fdfdfc}.bg-\[\#dbdbd7\]{background-color:#dbdbd7}.bg-\[\#fff2f2\]{background-color:#fff2f2}.bg-white{background-color:var(--color-white)}.p-6{padding:calc(var(--spacing)*6)}.px-5{padding-inline:calc(var(--spacing)*5)}.py-1{padding-block:calc(var(--spacing)*1)}.py-1\.5{padding-block:calc(var(--spacing)*1.5)}.py-2{padding-block:calc(var(--spacing)*2)}.pb-12{padding-bottom:calc(var(--spacing)*12)}.text-sm{font-size:var(--text-sm);line-height:var(--tw-leading,var(--text-sm--line-height))}.text-\[13px\]{font-size:13px}.leading-\[20px\]{--tw-leading:20px;line-height:20px}.leading-normal{--tw-leading:var(--leading-normal);line-height:var(--leading-normal)}.font-medium{--tw-font-weight:var(--font-weight-medium);font-weight:var(--font-weight-medium)}.text-\[\#1b1b18\]{color:#1b1b18}.text-\[\#706f6c\]{color:#706f6c}.text-\[\#F53003\],.text-\[\#f53003\]{color:#f53003}.text-white{color:var(--color-white)}.underline{text-decoration-line:underline}.underline-offset-4{text-underline-offset:4px}.opacity-100{opacity:1}.shadow-\[0px_0px_1px_0px_rgba\(0\,0\,0\,0\.03\)\,0px_1px_2px_0px_rgba\(0\,0\,0\,0\.06\)\]{--tw-shadow:0px 0px 1px 0px var(--tw-shadow-color,#00000008),0px 1px 2px 0px var(--tw-shadow-color,#0000000f);box-shadow:var(--tw-inset-shadow),var(--tw-inset-ring-shadow),var(--tw-ring-offset-shadow),var(--tw-ring-shadow),var(--tw-shadow)}.shadow-\[inset_0px_0px_0px_1px_rgba\(26\,26\,0\,0\.16\)\]{--tw-shadow:inset 0px 0px 0px 1px var(--tw-shadow-color,#1a1a0029);box-shadow:var(--tw-inset-shadow),var(--tw-inset-ring-shadow),var(--tw-ring-offset-shadow),var(--tw-ring-shadow),var(--tw-shadow)}.\!filter{filter:var(--tw-blur,)var(--tw-brightness,)var(--tw-contrast,)var(--tw-grayscale,)var(--tw-hue-rotate,)var(--tw-invert,)var(--tw-saturate,)var(--tw-sepia,)var(--tw-drop-shadow,)!important}.filter{filter:var(--tw-blur,)var(--tw-brightness,)var(--tw-contrast,)var(--tw-grayscale,)var(--tw-hue-rotate,)var(--tw-invert,)var(--tw-saturate,)var(--tw-sepia,)var(--tw-drop-shadow,)}.transition-all{transition-property:all;transition-timing-function:var(--tw-ease,var(--default-transition-timing-function));transition-duration:var(--tw-duration,var(--default-transition-duration))}.transition-opacity{transition-property:opacity;transition-timing-function:var(--tw-ease,var(--default-transition-timing-function));transition-duration:var(--tw-duration,var(--default-transition-duration))}.delay-300{transition-delay:.3s}.duration-750{--tw-duration:.75s;transition-duration:.75s}.not-has-\[nav\]\:hidden:not(:has(:is(nav))){display:none}.before\:absolute:before{content:var(--tw-content);position:absolute}.before\:top-0:before{content:var(--tw-content);top:calc(var(--spacing)*0)}.before\:top-1\/2:before{content:var(--tw-content);top:50%}.before\:bottom-0:before{content:var(--tw-content);bottom:calc(var(--spacing)*0)}.before\:bottom-1\/2:before{content:var(--tw-content);bottom:50%}.before\:left-\[0\.4rem\]:before{content:var(--tw-content);left:.4rem}.before\:border-l:before{content:var(--tw-content);border-left-style:var(--tw-border-style);border-left-width:1px}.before\:border-\[\#e3e3e0\]:before{content:var(--tw-content);border-color:#e3e3e0}@media (hover:hover){.hover\:border-\[\#1915014a\]:hover{border-color:#1915014a}.hover\:border-\[\#19140035\]:hover{border-color:#19140035}.hover\:border-black:hover{border-color:var(--color-black)}.hover\:bg-black:hover{background-color:var(--color-black)}}@media (width>=64rem){.lg\:-mt-\[6\.6rem\]{margin-top:-6.6rem}.lg\:mb-0{margin-bottom:calc(var(--spacing)*0)}.lg\:mb-6{margin-bottom:calc(var(--spacing)*6)}.lg\:-ml-px{margin-left:-1px}.lg\:ml-0{margin-left:calc(var(--spacing)*0)}.lg\:block{display:block}.lg\:aspect-auto{aspect-ratio:auto}.lg\:w-\[438px\]{width:438px}.lg\:max-w-4xl{max-width:var(--container-4xl)}.lg\:grow{flex-grow:1}.lg\:flex-row{flex-direction:row}.lg\:justify-center{justify-content:center}.lg\:rounded-t-none{border-top-left-radius:0;border-top-right-radius:0}.lg\:rounded-tl-lg{border-top-left-radius:var(--radius-lg)}.lg\:rounded-r-lg{border-top-right-radius:var(--radius-lg);border-bottom-right-radius:var(--radius-lg)}.lg\:rounded-br-none{border-bottom-right-radius:0}.lg\:p-8{padding:calc(var(--spacing)*8)}.lg\:p-20{padding:calc(var(--spacing)*20)}}@media (prefers-color-scheme:dark){.dark\:block{display:block}.dark\:hidden{display:none}.dark\:border-\[\#3E3E3A\]{border-color:#3e3e3a}.dark\:border-\[\#eeeeec\]{border-color:#eeeeec}.dark\:bg-\[\#0a0a0a\]{background-color:#0a0a0a}.dark\:bg-\[\#1D0002\]{background-color:#1d0002}.dark\:bg-\[\#3E3E3A\]{background-color:#3e3e3a}.dark\:bg-\[\#161615\]{background-color:#161615}.dark\:bg-\[\#eeeeec\]{background-color:#eeeeec}.dark\:text-\[\#1C1C1A\]{color:#1c1c1a}.dark\:text-\[\#A1A09A\]{color:#a1a09a}.dark\:text-\[\#EDEDEC\]{color:#ededec}.dark\:text-\[\#F61500\]{color:#f61500}.dark\:text-\[\#FF4433\]{color:#f43}.dark\:shadow-\[inset_0px_0px_0px_1px_\#fffaed2d\]{--tw-shadow:inset 0px 0px 0px 1px var(--tw-shadow-color,#fffaed2d);box-shadow:var(--tw-inset-shadow),var(--tw-inset-ring-shadow),var(--tw-ring-offset-shadow),var(--tw-ring-shadow),var(--tw-shadow)}.dark\:before\:border-\[\#3E3E3A\]:before{content:var(--tw-content);border-color:#3e3e3a}@media (hover:hover){.dark\:hover\:border-\[\#3E3E3A\]:hover{border-color:#3e3e3a}.dark\:hover\:border-\[\#62605b\]:hover{border-color:#62605b}.dark\:hover\:border-white:hover{border-color:var(--color-white)}.dark\:hover\:bg-white:hover{background-color:var(--color-white)}}}@starting-style{.starting\:translate-y-4{--tw-translate-y:calc(var(--spacing)*4);translate:var(--tw-translate-x)var(--tw-translate-y)}}@starting-style{.starting\:translate-y-6{--tw-translate-y:calc(var(--spacing)*6);translate:var(--tw-translate-x)var(--tw-translate-y)}}@starting-style{.starting\:opacity-0{opacity:0}}}@keyframes spin{to{transform:rotate(360deg)}}@keyframes ping{75%,to{opacity:0;transform:scale(2)}}@keyframes pulse{50%{opacity:.5}}@keyframes bounce{0%,to{animation-timing-function:cubic-bezier(.8,0,1,1);transform:translateY(-25%)}50%{animation-timing-function:cubic-bezier(0,0,.2,1);transform:none}}@property --tw-translate-x{syntax:"*";inherits:false;initial-value:0}@property --tw-translate-y{syntax:"*";inherits:false;initial-value:0}@property --tw-translate-z{syntax:"*";inherits:false;initial-value:0}@property --tw-rotate-x{syntax:"*";inherits:false;initial-value:rotateX(0)}@property --tw-rotate-y{syntax:"*";inherits:false;initial-value:rotateY(0)}@property --tw-rotate-z{syntax:"*";inherits:false;initial-value:rotateZ(0)}@property --tw-skew-x{syntax:"*";inherits:false;initial-value:skewX(0)}@property --tw-skew-y{syntax:"*";inherits:false;initial-value:skewY(0)}@property --tw-space-x-reverse{syntax:"*";inherits:false;initial-value:0}@property --tw-border-style{syntax:"*";inherits:false;initial-value:solid}@property --tw-leading{syntax:"*";inherits:false}@property --tw-font-weight{syntax:"*";inherits:false}@property --tw-shadow{syntax:"*";inherits:false;initial-value:0 0 #0000}@property --tw-shadow-color{syntax:"*";inherits:false}@property --tw-inset-shadow{syntax:"*";inherits:false;initial-value:0 0 #0000}@property --tw-inset-shadow-color{syntax:"*";inherits:false}@property --tw-ring-color{syntax:"*";inherits:false}@property --tw-ring-shadow{syntax:"*";inherits:false;initial-value:0 0 #0000}@property --tw-inset-ring-color{syntax:"*";inherits:false}@property --tw-inset-ring-shadow{syntax:"*";inherits:false;initial-value:0 0 #0000}@property --tw-ring-inset{syntax:"*";inherits:false}@property --tw-ring-offset-width{syntax:"<length>";inherits:false;initial-value:0}@property --tw-ring-offset-color{syntax:"*";inherits:false;initial-value:#fff}@property --tw-ring-offset-shadow{syntax:"*";inherits:false;initial-value:0 0 #0000}@property --tw-blur{syntax:"*";inherits:false}@property --tw-brightness{syntax:"*";inherits:false}@property --tw-contrast{syntax:"*";inherits:false}@property --tw-grayscale{syntax:"*";inherits:false}@property --tw-hue-rotate{syntax:"*";inherits:false}@property --tw-invert{syntax:"*";inherits:false}@property --tw-opacity{syntax:"*";inherits:false}@property --tw-saturate{syntax:"*";inherits:false}@property --tw-sepia{syntax:"*";inherits:false}@property --tw-drop-shadow{syntax:"*";inherits:false}@property --tw-duration{syntax:"*";inherits:false}@property --tw-content{syntax:"*";inherits:false;initial-value:""}
            </style>
        @endif
    </head>
    <body class="bg-[#FDFDFC] dark:bg-[#0a0a0a] text-[#1b1b18] flex p-6 lg:p-8 items-center lg:justify-center min-h-screen flex-col">
        <header class="w-full lg:max-w-4xl max-w-[335px] text-sm mb-6 not-has-[nav]:hidden">
            @if (Route::has('login'))
                <nav class="flex items-center justify-end gap-4">
                    @auth
                        <a
                            href="{{ url('/dashboard') }}"
                            class="inline-block px-5 py-1.5 dark:text-[#EDEDEC] border-[#19140035] hover:border-[#1915014a] border text-[#1b1b18] dark:border-[#3E3E3A] dark:hover:border-[#62605b] rounded-sm text-sm leading-normal"
                        >
                            Dashboard
                        </a>
                    @else
                        <a
                            href="{{ route('login') }}"
                            class="inline-block px-5 py-1.5 dark:text-[#EDEDEC] text-[#1b1b18] border border-transparent hover:border-[#19140035] dark:hover:border-[#3E3E3A] rounded-sm text-sm leading-normal"
                        >
                            Log in
                        </a>

                        @if (Route::has('register'))
                            <a
                                href="{{ route('register') }}"
                                class="inline-block px-5 py-1.5 dark:text-[#EDEDEC] border-[#19140035] hover:border-[#1915014a] border text-[#1b1b18] dark:border-[#3E3E3A] dark:hover:border-[#62605b] rounded-sm text-sm leading-normal">
                                Register
                            </a>
                        @endif
                    @endauth
                </nav>
            @endif
        </header>
        <div class="flex items-center justify-center w-full transition-opacity opacity-100 duration-750 lg:grow starting:opacity-0">
            <main class="flex max-w-[335px] w-full flex-col-reverse lg:max-w-4xl lg:flex-row">
                <div class="text-[13px] leading-[20px] flex-1 p-6 pb-12 lg:p-20 bg-white dark:bg-[#161615] dark:text-[#EDEDEC] shadow-[inset_0px_0px_0px_1px_rgba(26,26,0,0.16)] dark:shadow-[inset_0px_0px_0px_1px_#fffaed2d] rounded-bl-lg rounded-br-lg lg:rounded-tl-lg lg:rounded-br-none">
                    <h1 class="mb-1 font-medium">Let's get started</h1>
                    <p class="mb-2 text-[#706f6c] dark:text-[#A1A09A]">Laravel has an incredibly rich ecosystem. <br>We suggest starting with the following.</p>
                    <ul class="flex flex-col mb-4 lg:mb-6">
                        <li class="flex items-center gap-4 py-2 relative before:border-l before:border-[#e3e3e0] dark:before:border-[#3E3E3A] before:top-1/2 before:bottom-0 before:left-[0.4rem] before:absolute">
                            <span class="relative py-1 bg-white dark:bg-[#161615]">
                                <span class="flex items-center justify-center rounded-full bg-[#FDFDFC] dark:bg-[#161615] shadow-[0px_0px_1px_0px_rgba(0,0,0,0.03),0px_1px_2px_0px_rgba(0,0,0,0.06)] w-3.5 h-3.5 border dark:border-[#3E3E3A] border-[#e3e3e0]">
                                    <span class="rounded-full bg-[#dbdbd7] dark:bg-[#3E3E3A] w-1.5 h-1.5"></span>
                                </span>
                            </span>
                            <span>
                                Read the
                                <a href="https://laravel.com/docs" target="_blank" class="inline-flex items-center space-x-1 font-medium underline underline-offset-4 text-[#f53003] dark:text-[#FF4433] ml-1">
                                    <span>Documentation</span>
                                    <svg
                                        width="10"
                                        height="11"
                                        viewBox="0 0 10 11"
                                        fill="none"
                                        xmlns="http://www.w3.org/2000/svg"
                                        class="w-2.5 h-2.5"
                                    >
                                        <path
                                            d="M7.70833 6.95834V2.79167H3.54167M2.5 8L7.5 3.00001"
                                            stroke="currentColor"
                                            stroke-linecap="square"
                                        />
                                    </svg>
                                </a>
                            </span>
                        </li>
                        <li class="flex items-center gap-4 py-2 relative before:border-l before:border-[#e3e3e0] dark:before:border-[#3E3E3A] before:bottom-1/2 before:top-0 before:left-[0.4rem] before:absolute">
                            <span class="relative py-1 bg-white dark:bg-[#161615]">
                                <span class="flex items-center justify-center rounded-full bg-[#FDFDFC] dark:bg-[#161615] shadow-[0px_0px_1px_0px_rgba(0,0,0,0.03),0px_1px_2px_0px_rgba(0,0,0,0.06)] w-3.5 h-3.5 border dark:border-[#3E3E3A] border-[#e3e3e0]">
                                    <span class="rounded-full bg-[#dbdbd7] dark:bg-[#3E3E3A] w-1.5 h-1.5"></span>
                                </span>
                            </span>
                            <span>
                                Watch video tutorials at
                                <a href="https://laracasts.com" target="_blank" class="inline-flex items-center space-x-1 font-medium underline underline-offset-4 text-[#f53003] dark:text-[#FF4433] ml-1">
                                    <span>Laracasts</span>
                                    <svg
                                        width="10"
                                        height="11"
                                        viewBox="0 0 10 11"
                                        fill="none"
                                        xmlns="http://www.w3.org/2000/svg"
                                        class="w-2.5 h-2.5"
                                    >
                                        <path
                                            d="M7.70833 6.95834V2.79167H3.54167M2.5 8L7.5 3.00001"
                                            stroke="currentColor"
                                            stroke-linecap="square"
                                        />
                                    </svg>
                                </a>
                            </span>
                        </li>
                    </ul>
                    <ul class="flex gap-3 text-sm leading-normal">
                        <li>
                            <a href="https://cloud.laravel.com" target="_blank" class="inline-block dark:bg-[#eeeeec] dark:border-[#eeeeec] dark:text-[#1C1C1A] dark:hover:bg-white dark:hover:border-white hover:bg-black hover:border-black px-5 py-1.5 bg-[#1b1b18] rounded-sm border border-black text-white text-sm leading-normal">
                                Deploy now
                            </a>
                        </li>
                    </ul>
                </div>
                <div class="bg-[#fff2f2] dark:bg-[#1D0002] relative lg:-ml-px -mb-px lg:mb-0 rounded-t-lg lg:rounded-t-none lg:rounded-r-lg aspect-[335/376] lg:aspect-auto w-full lg:w-[438px] shrink-0 overflow-hidden">
                    {{-- Laravel Logo --}}
                    <svg class="w-full text-[#F53003] dark:text-[#F61500] transition-all translate-y-0 opacity-100 max-w-none duration-750 starting:opacity-0 starting:translate-y-6" viewBox="0 0 438 104" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M17.2036 -3H0V102.197H49.5189V86.7187H17.2036V-3Z" fill="currentColor" />
                        <path d="M110.256 41.6337C108.061 38.1275 104.945 35.3731 100.905 33.3681C96.8667 31.3647 92.8016 30.3618 88.7131 30.3618C83.4247 30.3618 78.5885 31.3389 74.201 33.2923C69.8111 35.2456 66.0474 37.928 62.9059 41.3333C59.7643 44.7401 57.3198 48.6726 55.5754 53.1293C53.8287 57.589 52.9572 62.274 52.9572 67.1813C52.9572 72.1925 53.8287 76.8995 55.5754 81.3069C57.3191 85.7173 59.7636 89.6241 62.9059 93.0293C66.0474 96.4361 69.8119 99.1155 74.201 101.069C78.5885 103.022 83.4247 103.999 88.7131 103.999C92.8016 103.999 96.8667 102.997 100.905 100.994C104.945 98.9911 108.061 96.2359 110.256 92.7282V102.195H126.563V32.1642H110.256V41.6337ZM108.76 75.7472C107.762 78.4531 106.366 80.8078 104.572 82.8112C102.776 84.8161 100.606 86.4183 98.0637 87.6206C95.5202 88.823 92.7004 89.4238 89.6103 89.4238C86.5178 89.4238 83.7252 88.823 81.2324 87.6206C78.7388 86.4183 76.5949 84.8161 74.7998 82.8112C73.004 80.8078 71.6319 78.4531 70.6856 75.7472C69.7356 73.0421 69.2644 70.1868 69.2644 67.1821C69.2644 64.1758 69.7356 61.3205 70.6856 58.6154C71.6319 55.9102 73.004 53.5571 74.7998 51.5522C76.5949 49.5495 78.738 47.9451 81.2324 46.7427C83.7252 45.5404 86.5178 44.9396 89.6103 44.9396C92.7012 44.9396 95.5202 45.5404 98.0637 46.7427C100.606 47.9451 102.776 49.5487 104.572 51.5522C106.367 53.5571 107.762 55.9102 108.76 58.6154C109.756 61.3205 110.256 64.1758 110.256 67.1821C110.256 70.1868 109.756 73.0421 108.76 75.7472Z" fill="currentColor" />
                        <path d="M242.805 41.6337C240.611 38.1275 237.494 35.3731 233.455 33.3681C229.416 31.3647 225.351 30.3618 221.262 30.3618C215.974 30.3618 211.138 31.3389 206.75 33.2923C202.36 35.2456 198.597 37.928 195.455 41.3333C192.314 44.7401 189.869 48.6726 188.125 53.1293C186.378 57.589 185.507 62.274 185.507 67.1813C185.507 72.1925 186.378 76.8995 188.125 81.3069C189.868 85.7173 192.313 89.6241 195.455 93.0293C198.597 96.4361 202.361 99.1155 206.75 101.069C211.138 103.022 215.974 103.999 221.262 103.999C225.351 103.999 229.416 102.997 233.455 100.994C237.494 98.9911 240.611 96.2359 242.805 92.7282V102.195H259.112V32.1642H242.805V41.6337ZM241.31 75.7472C240.312 78.4531 238.916 80.8078 237.122 82.8112C235.326 84.8161 233.156 86.4183 230.614 87.6206C228.07 88.823 225.251 89.4238 222.16 89.4238C219.068 89.4238 216.275 88.823 213.782 87.6206C211.289 86.4183 209.145 84.8161 207.35 82.8112C205.554 80.8078 204.182 78.4531 203.236 75.7472C202.286 73.0421 201.814 70.1868 201.814 67.1821C201.814 64.1758 202.286 61.3205 203.236 58.6154C204.182 55.9102 205.554 53.5571 207.35 51.5522C209.145 49.5495 211.288 47.9451 213.782 46.7427C216.275 45.5404 219.068 44.9396 222.16 44.9396C225.251 44.9396 228.07 45.5404 230.614 46.7427C233.156 47.9451 235.326 49.5487 237.122 51.5522C238.917 53.5571 240.312 55.9102 241.31 58.6154C242.306 61.3205 242.806 64.1758 242.806 67.1821C242.805 70.1868 242.305 73.0421 241.31 75.7472Z" fill="currentColor" />
                        <path d="M438 -3H421.694V102.197H438V-3Z" fill="currentColor" />
                        <path d="M139.43 102.197H155.735V48.2834H183.712V32.1665H139.43V102.197Z" fill="currentColor" />
                        <path d="M324.49 32.1665L303.995 85.794L283.498 32.1665H266.983L293.748 102.197H314.242L341.006 32.1665H324.49Z" fill="currentColor" />
                        <path d="M376.571 30.3656C356.603 30.3656 340.797 46.8497 340.797 67.1828C340.797 89.6597 356.094 104 378.661 104C391.29 104 399.354 99.1488 409.206 88.5848L398.189 80.0226C398.183 80.031 389.874 90.9895 377.468 90.9895C363.048 90.9895 356.977 79.3111 356.977 73.269H411.075C413.917 50.1328 398.775 30.3656 376.571 30.3656ZM357.02 61.0967C357.145 59.7487 359.023 43.3761 376.442 43.3761C393.861 43.3761 395.978 59.7464 396.099 61.0967H357.02Z" fill="currentColor" />
                    </svg>

                    {{-- Light Mode 12 SVG --}}
                    <svg class="w-[448px] max-w-none relative -mt-[4.9rem] -ml-8 lg:ml-0 lg:-mt-[6.6rem] dark:hidden" viewBox="0 0 440 376" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M188.263 355.73L188.595 355.73C195.441 348.845 205.766 339.761 219.569 328.477C232.93 317.193 242.978 308.205 249.714 301.511C256.34 294.626 260.867 287.358 263.296 279.708C265.725 272.058 264.565 264.121 259.816 255.896C254.516 246.716 247.062 239.352 237.454 233.805C227.957 228.067 217.908 225.198 207.307 225.198C196.927 225.197 190.136 227.97 186.934 233.516C183.621 238.872 184.726 246.331 190.247 255.894L125.647 255.891C116.371 239.825 112.395 225.481 113.72 212.858C115.265 200.235 121.559 190.481 132.602 183.596C143.754 176.52 158.607 172.982 177.159 172.983C196.594 172.984 215.863 176.523 234.968 183.6C253.961 190.486 271.299 200.241 286.98 212.864C302.661 225.488 315.14 239.833 324.416 255.899C333.03 270.817 336.841 283.918 335.847 295.203C335.075 306.487 331.376 316.336 324.75 324.751C318.346 333.167 308.408 343.494 294.936 355.734L377.094 355.737L405.917 405.656L217.087 405.649L188.263 355.73Z" fill="black" />
                            <path d="M9.11884 226.339L-13.7396 226.338L-42.7286 176.132L43.0733 176.135L175.595 405.649L112.651 405.647L9.11884 226.339Z" fill="black" />
                            <path d="M188.263 355.73L188.595 355.73C195.441 348.845 205.766 339.761 219.569 328.477C232.93 317.193 242.978 308.205 249.714 301.511C256.34 294.626 260.867 287.358 263.296 279.708C265.725 272.058 264.565 264.121 259.816 255.896C254.516 246.716 247.062 239.352 237.454 233.805C227.957 228.067 217.908 225.198 207.307 225.198C196.927 225.197 190.136 227.97 186.934 233.516C183.621 238.872 184.726 246.331 190.247 255.894L125.647 255.891C116.371 239.825 112.395 225.481 113.72 212.858C115.265 200.235 121.559 190.481 132.602 183.596C143.754 176.52 158.607 172.982 177.159 172.983C196.594 172.984 215.863 176.523 234.968 183.6C253.961 190.486 271.299 200.241 286.98 212.864C302.661 225.488 315.14 239.833 324.416 255.899C333.03 270.817 336.841 283.918 335.847 295.203C335.075 306.487 331.376 316.336 324.75 324.751C318.346 333.167 308.408 343.494 294.936 355.734L377.094 355.737L405.917 405.656L217.087 405.649L188.263 355.73Z" stroke="#1B1B18" stroke-width="1" />
                            <path d="M9.11884 226.339L-13.7396 226.338L-42.7286 176.132L43.0733 176.135L175.595 405.649L112.651 405.647L9.11884 226.339Z" stroke="#1B1B18" stroke-width="1" />
                            <path d="M204.592 327.449L204.923 327.449C211.769 320.564 222.094 311.479 235.897 300.196C249.258 288.912 259.306 279.923 266.042 273.23C272.668 266.345 277.195 259.077 279.624 251.427C282.053 243.777 280.893 235.839 276.145 227.615C270.844 218.435 263.39 211.071 253.782 205.524C244.285 199.786 234.236 196.917 223.635 196.916C213.255 196.916 206.464 199.689 203.262 205.235C199.949 210.59 201.054 218.049 206.575 227.612L141.975 227.61C132.699 211.544 128.723 197.2 130.048 184.577C131.593 171.954 137.887 162.2 148.93 155.315C160.083 148.239 174.935 144.701 193.487 144.702C212.922 144.703 232.192 148.242 251.296 155.319C270.289 162.205 287.627 171.96 303.308 184.583C318.989 197.207 331.468 211.552 340.745 227.618C349.358 242.536 353.169 255.637 352.175 266.921C351.403 278.205 347.704 288.055 341.078 296.47C334.674 304.885 324.736 315.213 311.264 327.453L393.422 327.456L422.246 377.375L233.415 377.368L204.592 327.449Z" fill="#F8B803" />
                            <path d="M25.447 198.058L2.58852 198.057L-26.4005 147.851L59.4015 147.854L191.923 377.368L128.979 377.365L25.447 198.058Z" fill="#F8B803" />
                            <path d="M204.592 327.449L204.923 327.449C211.769 320.564 222.094 311.479 235.897 300.196C249.258 288.912 259.306 279.923 266.042 273.23C272.668 266.345 277.195 259.077 279.624 251.427C282.053 243.777 280.893 235.839 276.145 227.615C270.844 218.435 263.39 211.071 253.782 205.524C244.285 199.786 234.236 196.917 223.635 196.916C213.255 196.916 206.464 199.689 203.262 205.235C199.949 210.59 201.054 218.049 206.575 227.612L141.975 227.61C132.699 211.544 128.723 197.2 130.048 184.577C131.593 171.954 137.887 162.2 148.93 155.315C160.083 148.239 174.935 144.701 193.487 144.702C212.922 144.703 232.192 148.242 251.296 155.319C270.289 162.205 287.627 171.96 303.308 184.583C318.989 197.207 331.468 211.552 340.745 227.618C349.358 242.536 353.169 255.637 352.175 266.921C351.403 278.205 347.704 288.055 341.078 296.47C334.674 304.885 324.736 315.213 311.264 327.453L393.422 327.456L422.246 377.375L233.415 377.368L204.592 327.449Z" stroke="#1B1B18" stroke-width="1" />
                            <path d="M25.447 198.058L2.58852 198.057L-26.4005 147.851L59.4015 147.854L191.923 377.368L128.979 377.365L25.447 198.058Z" stroke="#1B1B18" stroke-width="1" />
                        </g>
                        <g style="mix-blend-mode: hard-light" class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M217.342 305.363L217.673 305.363C224.519 298.478 234.844 289.393 248.647 278.11C262.008 266.826 272.056 257.837 278.792 251.144C285.418 244.259 289.945 236.991 292.374 229.341C294.803 221.691 293.643 213.753 288.895 205.529C283.594 196.349 276.14 188.985 266.532 183.438C257.035 177.7 246.986 174.831 236.385 174.83C226.005 174.83 219.214 177.603 216.012 183.149C212.699 188.504 213.804 195.963 219.325 205.527L154.725 205.524C145.449 189.458 141.473 175.114 142.798 162.491C144.343 149.868 150.637 140.114 161.68 133.229C172.833 126.153 187.685 122.615 206.237 122.616C225.672 122.617 244.942 126.156 264.046 133.233C283.039 140.119 300.377 149.874 316.058 162.497C331.739 175.121 344.218 189.466 353.495 205.532C362.108 220.45 365.919 233.551 364.925 244.835C364.153 256.12 360.454 265.969 353.828 274.384C347.424 282.799 337.486 293.127 324.014 305.367L406.172 305.37L434.996 355.289L246.165 355.282L217.342 305.363Z" fill="#F0ACB8" />
                            <path d="M38.197 175.972L15.3385 175.971L-13.6505 125.765L72.1515 125.768L204.673 355.282L141.729 355.279L38.197 175.972Z" fill="#F0ACB8" />
                            <path d="M217.342 305.363L217.673 305.363C224.519 298.478 234.844 289.393 248.647 278.11C262.008 266.826 272.056 257.837 278.792 251.144C285.418 244.259 289.945 236.991 292.374 229.341C294.803 221.691 293.643 213.753 288.895 205.529C283.594 196.349 276.14 188.985 266.532 183.438C257.035 177.7 246.986 174.831 236.385 174.83C226.005 174.83 219.214 177.603 216.012 183.149C212.699 188.504 213.804 195.963 219.325 205.527L154.725 205.524C145.449 189.458 141.473 175.114 142.798 162.491C144.343 149.868 150.637 140.114 161.68 133.229C172.833 126.153 187.685 122.615 206.237 122.616C225.672 122.617 244.942 126.156 264.046 133.233C283.039 140.119 300.377 149.874 316.058 162.497C331.739 175.121 344.218 189.466 353.495 205.532C362.108 220.45 365.919 233.551 364.925 244.835C364.153 256.12 360.454 265.969 353.828 274.384C347.424 282.799 337.486 293.127 324.014 305.367L406.172 305.37L434.996 355.289L246.165 355.282L217.342 305.363Z" stroke="#1B1B18" stroke-width="1" />
                            <path d="M38.197 175.972L15.3385 175.971L-13.6505 125.765L72.1515 125.768L204.673 355.282L141.729 355.279L38.197 175.972Z" stroke="#1B1B18" stroke-width="1" />
                        </g>
                        <g style="mix-blend-mode: plus-darker" class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M230.951 281.792L231.282 281.793C238.128 274.907 248.453 265.823 262.256 254.539C275.617 243.256 285.666 234.267 292.402 227.573C299.027 220.688 303.554 213.421 305.983 205.771C308.412 198.12 307.253 190.183 302.504 181.959C297.203 172.778 289.749 165.415 280.142 159.868C270.645 154.13 260.596 151.26 249.995 151.26C239.615 151.26 232.823 154.033 229.621 159.579C226.309 164.934 227.413 172.393 232.935 181.956L168.335 181.954C159.058 165.888 155.082 151.543 156.407 138.92C157.953 126.298 164.247 116.544 175.289 109.659C186.442 102.583 201.294 99.045 219.846 99.0457C239.281 99.0464 258.551 102.585 277.655 109.663C296.649 116.549 313.986 126.303 329.667 138.927C345.349 151.551 357.827 165.895 367.104 181.961C375.718 196.88 379.528 209.981 378.535 221.265C377.762 232.549 374.063 242.399 367.438 250.814C361.033 259.229 351.095 269.557 337.624 281.796L419.782 281.8L448.605 331.719L259.774 331.712L230.951 281.792Z" fill="#F3BEC7" />
                            <path d="M51.8063 152.402L28.9479 152.401L-0.0411453 102.195L85.7608 102.198L218.282 331.711L155.339 331.709L51.8063 152.402Z" fill="#F3BEC7" />
                            <path d="M230.951 281.792L231.282 281.793C238.128 274.907 248.453 265.823 262.256 254.539C275.617 243.256 285.666 234.267 292.402 227.573C299.027 220.688 303.554 213.421 305.983 205.771C308.412 198.12 307.253 190.183 302.504 181.959C297.203 172.778 289.749 165.415 280.142 159.868C270.645 154.13 260.596 151.26 249.995 151.26C239.615 151.26 232.823 154.033 229.621 159.579C226.309 164.934 227.413 172.393 232.935 181.956L168.335 181.954C159.058 165.888 155.082 151.543 156.407 138.92C157.953 126.298 164.247 116.544 175.289 109.659C186.442 102.583 201.294 99.045 219.846 99.0457C239.281 99.0464 258.551 102.585 277.655 109.663C296.649 116.549 313.986 126.303 329.667 138.927C345.349 151.551 357.827 165.895 367.104 181.961C375.718 196.88 379.528 209.981 378.535 221.265C377.762 232.549 374.063 242.399 367.438 250.814C361.033 259.229 351.095 269.557 337.624 281.796L419.782 281.8L448.605 331.719L259.774 331.712L230.951 281.792Z" stroke="#1B1B18" stroke-width="1" />
                            <path d="M51.8063 152.402L28.9479 152.401L-0.0411453 102.195L85.7608 102.198L218.282 331.711L155.339 331.709L51.8063 152.402Z" stroke="#1B1B18" stroke-width="1" />
                        </g>
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M188.467 355.363L188.798 355.363C195.644 348.478 205.969 339.393 219.772 328.11C233.133 316.826 243.181 307.837 249.917 301.144C253.696 297.217 256.792 293.166 259.205 288.991C261.024 285.845 262.455 282.628 263.499 279.341C265.928 271.691 264.768 263.753 260.02 255.529C254.719 246.349 247.265 238.985 237.657 233.438C228.16 227.7 218.111 224.831 207.51 224.83C197.13 224.83 190.339 227.603 187.137 233.149C183.824 238.504 184.929 245.963 190.45 255.527L125.851 255.524C116.574 239.458 112.598 225.114 113.923 212.491C114.615 206.836 116.261 201.756 118.859 197.253C122.061 191.704 126.709 187.03 132.805 183.229C143.958 176.153 158.81 172.615 177.362 172.616C196.797 172.617 216.067 176.156 235.171 183.233C254.164 190.119 271.502 199.874 287.183 212.497C302.864 225.121 315.343 239.466 324.62 255.532C333.233 270.45 337.044 283.551 336.05 294.835C335.46 303.459 333.16 311.245 329.151 318.194C327.915 320.337 326.515 322.4 324.953 324.384C318.549 332.799 308.611 343.127 295.139 355.367L377.297 355.37L406.121 405.289L217.29 405.282L188.467 355.363Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M9.32197 225.972L-13.5365 225.971L-42.5255 175.765L43.2765 175.768L175.798 405.282L112.854 405.279L9.32197 225.972Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M345.247 111.915C329.566 99.2919 312.229 89.5371 293.235 82.6512L235.167 183.228C254.161 190.114 271.498 199.869 287.179 212.492L345.247 111.915Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M382.686 154.964C373.41 138.898 360.931 124.553 345.25 111.93L287.182 212.506C302.863 225.13 315.342 239.475 324.618 255.541L382.686 154.964Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M293.243 82.6472C274.139 75.57 254.869 72.031 235.434 72.0303L177.366 172.607C196.801 172.608 216.071 176.147 235.175 183.224L293.243 82.6472Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M394.118 194.257C395.112 182.973 391.301 169.872 382.688 154.953L324.619 255.53C333.233 270.448 337.044 283.55 336.05 294.834L394.118 194.257Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M235.432 72.0311C216.88 72.0304 202.027 75.5681 190.875 82.6442L132.806 183.221C143.959 176.145 158.812 172.607 177.363 172.608L235.432 72.0311Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M265.59 124.25C276.191 124.251 286.24 127.12 295.737 132.858L237.669 233.435C228.172 227.697 218.123 224.828 207.522 224.827L265.59 124.25Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M295.719 132.859C305.326 138.406 312.78 145.77 318.081 154.95L260.013 255.527C254.712 246.347 247.258 238.983 237.651 233.436L295.719 132.859Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M387.218 217.608C391.227 210.66 393.527 202.874 394.117 194.25L336.049 294.827C335.459 303.451 333.159 311.237 329.15 318.185L387.218 217.608Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M245.211 132.577C248.413 127.03 255.204 124.257 265.584 124.258L207.516 224.835C197.136 224.834 190.345 227.607 187.143 233.154L245.211 132.577Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M318.094 154.945C322.842 163.17 324.002 171.107 321.573 178.757L263.505 279.334C265.934 271.684 264.774 263.746 260.026 255.522L318.094 154.945Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M176.925 96.6737C180.127 91.1249 184.776 86.4503 190.871 82.6499L132.803 183.227C126.708 187.027 122.059 191.702 118.857 197.25L176.925 96.6737Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M387.226 217.606C385.989 219.749 384.59 221.813 383.028 223.797L324.96 324.373C326.522 322.39 327.921 320.326 329.157 318.183L387.226 217.606Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M317.269 188.408C319.087 185.262 320.519 182.045 321.562 178.758L263.494 279.335C262.451 282.622 261.019 285.839 259.201 288.985L317.269 188.408Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M245.208 132.573C241.895 137.928 243 145.387 248.522 154.95L190.454 255.527C184.932 245.964 183.827 238.505 187.14 233.15L245.208 132.573Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M176.93 96.6719C174.331 101.175 172.686 106.255 171.993 111.91L113.925 212.487C114.618 206.831 116.263 201.752 118.862 197.249L176.93 96.6719Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M317.266 188.413C314.853 192.589 311.757 196.64 307.978 200.566L249.91 301.143C253.689 297.216 256.785 293.166 259.198 288.99L317.266 188.413Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M464.198 304.708L435.375 254.789L377.307 355.366L406.13 405.285L464.198 304.708Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M353.209 254.787C366.68 242.548 376.618 232.22 383.023 223.805L324.955 324.382C318.55 332.797 308.612 343.124 295.141 355.364L353.209 254.787Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M435.37 254.787L353.212 254.784L295.144 355.361L377.302 355.364L435.37 254.787Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M183.921 154.947L248.521 154.95L190.453 255.527L125.853 255.524L183.921 154.947Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M171.992 111.914C170.668 124.537 174.643 138.881 183.92 154.947L125.852 255.524C116.575 239.458 112.599 225.114 113.924 212.491L171.992 111.914Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M307.987 200.562C301.251 207.256 291.203 216.244 277.842 227.528L219.774 328.105C233.135 316.821 243.183 307.832 249.919 301.139L307.987 200.562Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M15.5469 75.1797L44.5359 125.386L-13.5321 225.963L-42.5212 175.756L15.5469 75.1797Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M277.836 227.536C264.033 238.82 253.708 247.904 246.862 254.789L188.794 355.366C195.64 348.481 205.965 339.397 219.768 328.113L277.836 227.536Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M275.358 304.706L464.189 304.713L406.12 405.29L217.29 405.283L275.358 304.706Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M44.5279 125.39L67.3864 125.39L9.31834 225.967L-13.5401 225.966L44.5279 125.39Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M101.341 75.1911L233.863 304.705L175.795 405.282L43.2733 175.768L101.341 75.1911ZM15.5431 75.19L-42.525 175.767L43.277 175.77L101.345 75.1932L15.5431 75.19Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M246.866 254.784L246.534 254.784L188.466 355.361L188.798 355.361L246.866 254.784Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M246.539 254.781L275.362 304.701L217.294 405.277L188.471 355.358L246.539 254.781Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M67.3906 125.391L170.923 304.698L112.855 405.275L9.32257 225.967L67.3906 125.391Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                            <path d="M170.921 304.699L233.865 304.701L175.797 405.278L112.853 405.276L170.921 304.699Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="bevel" />
                        </g>
                        <g style="mix-blend-mode: hard-light" class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M246.544 254.79L246.875 254.79C253.722 247.905 264.046 238.82 277.849 227.537C291.21 216.253 301.259 207.264 307.995 200.57C314.62 193.685 319.147 186.418 321.577 178.768C324.006 171.117 322.846 163.18 318.097 154.956C312.796 145.775 305.342 138.412 295.735 132.865C286.238 127.127 276.189 124.258 265.588 124.257C255.208 124.257 248.416 127.03 245.214 132.576C241.902 137.931 243.006 145.39 248.528 154.953L183.928 154.951C174.652 138.885 170.676 124.541 172 111.918C173.546 99.2946 179.84 89.5408 190.882 82.6559C202.035 75.5798 216.887 72.0421 235.439 72.0428C254.874 72.0435 274.144 75.5825 293.248 82.6598C312.242 89.5457 329.579 99.3005 345.261 111.924C360.942 124.548 373.421 138.892 382.697 154.958C391.311 169.877 395.121 182.978 394.128 194.262C393.355 205.546 389.656 215.396 383.031 223.811C376.627 232.226 366.688 242.554 353.217 254.794L435.375 254.797L464.198 304.716L275.367 304.709L246.544 254.79Z" fill="#F0ACB8" />
                            <path d="M246.544 254.79L246.875 254.79C253.722 247.905 264.046 238.82 277.849 227.537C291.21 216.253 301.259 207.264 307.995 200.57C314.62 193.685 319.147 186.418 321.577 178.768C324.006 171.117 322.846 163.18 318.097 154.956C312.796 145.775 305.342 138.412 295.735 132.865C286.238 127.127 276.189 124.258 265.588 124.257C255.208 124.257 248.416 127.03 245.214 132.576C241.902 137.931 243.006 145.39 248.528 154.953L183.928 154.951C174.652 138.885 170.676 124.541 172 111.918C173.546 99.2946 179.84 89.5408 190.882 82.6559C202.035 75.5798 216.887 72.0421 235.439 72.0428C254.874 72.0435 274.144 75.5825 293.248 82.6598C312.242 89.5457 329.579 99.3005 345.261 111.924C360.942 124.548 373.421 138.892 382.697 154.958C391.311 169.877 395.121 182.978 394.128 194.262C393.355 205.546 389.656 215.396 383.031 223.811C376.627 232.226 366.688 242.554 353.217 254.794L435.375 254.797L464.198 304.716L275.367 304.709L246.544 254.79Z" stroke="#1B1B18" stroke-width="1" stroke-linejoin="round" />
                        </g>
                        <g style="mix-blend-mode: hard-light" class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M67.41 125.402L44.5515 125.401L15.5625 75.1953L101.364 75.1985L233.886 304.712L170.942 304.71L67.41 125.402Z" fill="#F0ACB8" />
                            <path d="M67.41 125.402L44.5515 125.401L15.5625 75.1953L101.364 75.1985L233.886 304.712L170.942 304.71L67.41 125.402Z" stroke="#1B1B18" stroke-width="1" />
                        </g>
                    </svg>

                    {{-- Dark Mode 12 SVG --}}
                    <svg class="w-[448px] max-w-none relative -mt-[4.9rem] -ml-8 lg:ml-0 lg:-mt-[6.6rem] hidden dark:block" viewBox="0 0 440 376" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M188.263 355.73L188.595 355.73C195.441 348.845 205.766 339.761 219.569 328.477C232.93 317.193 242.978 308.205 249.714 301.511C256.34 294.626 260.867 287.358 263.296 279.708C265.725 272.058 264.565 264.121 259.816 255.896C254.516 246.716 247.062 239.352 237.454 233.805C227.957 228.067 217.908 225.198 207.307 225.198C196.927 225.197 190.136 227.97 186.934 233.516C183.621 238.872 184.726 246.331 190.247 255.894L125.647 255.891C116.371 239.825 112.395 225.481 113.72 212.858C115.265 200.235 121.559 190.481 132.602 183.596C143.754 176.52 158.607 172.982 177.159 172.983C196.594 172.984 215.863 176.523 234.968 183.6C253.961 190.486 271.299 200.241 286.98 212.864C302.661 225.488 315.14 239.833 324.416 255.899C333.03 270.817 336.841 283.918 335.847 295.203C335.075 306.487 331.376 316.336 324.75 324.751C318.346 333.167 308.408 343.494 294.936 355.734L377.094 355.737L405.917 405.656L217.087 405.649L188.263 355.73Z" fill="black"/>
                            <path d="M9.11884 226.339L-13.7396 226.338L-42.7286 176.132L43.0733 176.135L175.595 405.649L112.651 405.647L9.11884 226.339Z" fill="black"/>
                            <path d="M188.263 355.73L188.595 355.73C195.441 348.845 205.766 339.761 219.569 328.477C232.93 317.193 242.978 308.205 249.714 301.511C256.34 294.626 260.867 287.358 263.296 279.708C265.725 272.058 264.565 264.121 259.816 255.896C254.516 246.716 247.062 239.352 237.454 233.805C227.957 228.067 217.908 225.198 207.307 225.198C196.927 225.197 190.136 227.97 186.934 233.516C183.621 238.872 184.726 246.331 190.247 255.894L125.647 255.891C116.371 239.825 112.395 225.481 113.72 212.858C115.265 200.235 121.559 190.481 132.602 183.596C143.754 176.52 158.607 172.982 177.159 172.983C196.594 172.984 215.863 176.523 234.968 183.6C253.961 190.486 271.299 200.241 286.98 212.864C302.661 225.488 315.14 239.833 324.416 255.899C333.03 270.817 336.841 283.918 335.847 295.203C335.075 306.487 331.376 316.336 324.75 324.751C318.346 333.167 308.408 343.494 294.936 355.734L377.094 355.737L405.917 405.656L217.087 405.649L188.263 355.73Z" stroke="#FF750F" stroke-width="1"/>
                            <path d="M9.11884 226.339L-13.7396 226.338L-42.7286 176.132L43.0733 176.135L175.595 405.649L112.651 405.647L9.11884 226.339Z" stroke="#FF750F" stroke-width="1"/>
                            <path d="M204.592 327.449L204.923 327.449C211.769 320.564 222.094 311.479 235.897 300.196C249.258 288.912 259.306 279.923 266.042 273.23C272.668 266.345 277.195 259.077 279.624 251.427C282.053 243.777 280.893 235.839 276.145 227.615C270.844 218.435 263.39 211.071 253.782 205.524C244.285 199.786 234.236 196.917 223.635 196.916C213.255 196.916 206.464 199.689 203.262 205.235C199.949 210.59 201.054 218.049 206.575 227.612L141.975 227.61C132.699 211.544 128.723 197.2 130.048 184.577C131.593 171.954 137.887 162.2 148.93 155.315C160.083 148.239 174.935 144.701 193.487 144.702C212.922 144.703 232.192 148.242 251.296 155.319C270.289 162.205 287.627 171.96 303.308 184.583C318.989 197.207 331.468 211.552 340.745 227.618C349.358 242.536 353.169 255.637 352.175 266.921C351.403 278.205 347.704 288.055 341.078 296.47C334.674 304.885 324.736 315.213 311.264 327.453L393.422 327.456L422.246 377.375L233.415 377.368L204.592 327.449Z" fill="#391800"/>
                            <path d="M25.447 198.058L2.58852 198.057L-26.4005 147.851L59.4015 147.854L191.923 377.368L128.979 377.365L25.447 198.058Z" fill="#391800"/>
                            <path d="M204.592 327.449L204.923 327.449C211.769 320.564 222.094 311.479 235.897 300.196C249.258 288.912 259.306 279.923 266.042 273.23C272.668 266.345 277.195 259.077 279.624 251.427C282.053 243.777 280.893 235.839 276.145 227.615C270.844 218.435 263.39 211.071 253.782 205.524C244.285 199.786 234.236 196.917 223.635 196.916C213.255 196.916 206.464 199.689 203.262 205.235C199.949 210.59 201.054 218.049 206.575 227.612L141.975 227.61C132.699 211.544 128.723 197.2 130.048 184.577C131.593 171.954 137.887 162.2 148.93 155.315C160.083 148.239 174.935 144.701 193.487 144.702C212.922 144.703 232.192 148.242 251.296 155.319C270.289 162.205 287.627 171.96 303.308 184.583C318.989 197.207 331.468 211.552 340.745 227.618C349.358 242.536 353.169 255.637 352.175 266.921C351.403 278.205 347.704 288.055 341.078 296.47C334.674 304.885 324.736 315.213 311.264 327.453L393.422 327.456L422.246 377.375L233.415 377.368L204.592 327.449Z" stroke="#FF750F" stroke-width="1"/>
                            <path d="M25.447 198.058L2.58852 198.057L-26.4005 147.851L59.4015 147.854L191.923 377.368L128.979 377.365L25.447 198.058Z" stroke="#FF750F" stroke-width="1"/>
                        </g>
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4" style="mix-blend-mode:hard-light">
                            <path d="M217.342 305.363L217.673 305.363C224.519 298.478 234.844 289.393 248.647 278.11C262.008 266.826 272.056 257.837 278.792 251.144C285.418 244.259 289.945 236.991 292.374 229.341C294.803 221.691 293.643 213.753 288.895 205.529C283.594 196.349 276.14 188.985 266.532 183.438C257.035 177.7 246.986 174.831 236.385 174.83C226.005 174.83 219.214 177.603 216.012 183.149C212.699 188.504 213.804 195.963 219.325 205.527L154.725 205.524C145.449 189.458 141.473 175.114 142.798 162.491C144.343 149.868 150.637 140.114 161.68 133.229C172.833 126.153 187.685 122.615 206.237 122.616C225.672 122.617 244.942 126.156 264.046 133.233C283.039 140.119 300.377 149.874 316.058 162.497C331.739 175.121 344.218 189.466 353.495 205.532C362.108 220.45 365.919 233.551 364.925 244.835C364.153 256.12 360.454 265.969 353.828 274.384C347.424 282.799 337.486 293.127 324.014 305.367L406.172 305.37L434.996 355.289L246.165 355.282L217.342 305.363Z" fill="#733000"/>
                            <path d="M38.197 175.972L15.3385 175.971L-13.6505 125.765L72.1515 125.768L204.673 355.282L141.729 355.279L38.197 175.972Z" fill="#733000"/>
                            <path d="M217.342 305.363L217.673 305.363C224.519 298.478 234.844 289.393 248.647 278.11C262.008 266.826 272.056 257.837 278.792 251.144C285.418 244.259 289.945 236.991 292.374 229.341C294.803 221.691 293.643 213.753 288.895 205.529C283.594 196.349 276.14 188.985 266.532 183.438C257.035 177.7 246.986 174.831 236.385 174.83C226.005 174.83 219.214 177.603 216.012 183.149C212.699 188.504 213.804 195.963 219.325 205.527L154.725 205.524C145.449 189.458 141.473 175.114 142.798 162.491C144.343 149.868 150.637 140.114 161.68 133.229C172.833 126.153 187.685 122.615 206.237 122.616C225.672 122.617 244.942 126.156 264.046 133.233C283.039 140.119 300.377 149.874 316.058 162.497C331.739 175.121 344.218 189.466 353.495 205.532C362.108 220.45 365.919 233.551 364.925 244.835C364.153 256.12 360.454 265.969 353.828 274.384C347.424 282.799 337.486 293.127 324.014 305.367L406.172 305.37L434.996 355.289L246.165 355.282L217.342 305.363Z" stroke="#FF750F" stroke-width="1"/>
                            <path d="M38.197 175.972L15.3385 175.971L-13.6505 125.765L72.1515 125.768L204.673 355.282L141.729 355.279L38.197 175.972Z" stroke="#FF750F" stroke-width="1"/>
                        </g>
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M217.342 305.363L217.673 305.363C224.519 298.478 234.844 289.393 248.647 278.11C262.008 266.826 272.056 257.837 278.792 251.144C285.418 244.259 289.945 236.991 292.374 229.341C294.803 221.691 293.643 213.753 288.895 205.529C283.594 196.349 276.14 188.985 266.532 183.438C257.035 177.7 246.986 174.831 236.385 174.83C226.005 174.83 219.214 177.603 216.012 183.149C212.699 188.504 213.804 195.963 219.325 205.527L154.726 205.524C145.449 189.458 141.473 175.114 142.798 162.491C144.343 149.868 150.637 140.114 161.68 133.229C172.833 126.153 187.685 122.615 206.237 122.616C225.672 122.617 244.942 126.156 264.046 133.233C283.039 140.119 300.377 149.874 316.058 162.497C331.739 175.121 344.218 189.466 353.495 205.532C362.108 220.45 365.919 233.551 364.925 244.835C364.153 256.12 360.454 265.969 353.828 274.384C347.424 282.799 337.486 293.127 324.014 305.367L406.172 305.37L434.996 355.289L246.165 355.282L217.342 305.363Z" stroke="#FF750F" stroke-width="1"/>
                            <path d="M38.197 175.972L15.3385 175.971L-13.6505 125.765L72.1515 125.768L204.673 355.282L141.729 355.279L38.197 175.972Z" stroke="#FF750F" stroke-width="1"/>
                        </g>
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4">
                            <path d="M188.467 355.363L188.798 355.363C195.644 348.478 205.969 339.393 219.772 328.11C233.133 316.826 243.181 307.837 249.917 301.144C253.696 297.217 256.792 293.166 259.205 288.991C261.024 285.845 262.455 282.628 263.499 279.341C265.928 271.691 264.768 263.753 260.02 255.529C254.719 246.349 247.265 238.985 237.657 233.438C228.16 227.7 218.111 224.831 207.51 224.83C197.13 224.83 190.339 227.603 187.137 233.149C183.824 238.504 184.929 245.963 190.45 255.527L125.851 255.524C116.574 239.458 112.598 225.114 113.923 212.491C114.615 206.836 116.261 201.756 118.859 197.253C122.061 191.704 126.709 187.03 132.805 183.229C143.958 176.153 158.81 172.615 177.362 172.616C196.797 172.617 216.067 176.156 235.171 183.233C254.164 190.119 271.502 199.874 287.183 212.497C302.864 225.121 315.343 239.466 324.62 255.532C333.233 270.45 337.044 283.551 336.05 294.835C335.46 303.459 333.16 311.245 329.151 318.194C327.915 320.337 326.515 322.4 324.953 324.384C318.549 332.799 308.611 343.127 295.139 355.367L377.297 355.37L406.121 405.289L217.29 405.282L188.467 355.363Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M9.32197 225.972L-13.5365 225.971L-42.5255 175.765L43.2765 175.768L175.798 405.282L112.854 405.279L9.32197 225.972Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M345.247 111.915C329.566 99.2919 312.229 89.5371 293.235 82.6512L235.167 183.228C254.161 190.114 271.498 199.869 287.179 212.492L345.247 111.915Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M382.686 154.964C373.41 138.898 360.931 124.553 345.25 111.93L287.182 212.506C302.863 225.13 315.342 239.475 324.618 255.541L382.686 154.964Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M293.243 82.6472C274.139 75.57 254.869 72.031 235.434 72.0303L177.366 172.607C196.801 172.608 216.071 176.147 235.175 183.224L293.243 82.6472Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M394.118 194.257C395.112 182.973 391.301 169.872 382.688 154.953L324.619 255.53C333.233 270.448 337.044 283.55 336.05 294.834L394.118 194.257Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M235.432 72.0311C216.88 72.0304 202.027 75.5681 190.875 82.6442L132.806 183.221C143.959 176.145 158.812 172.607 177.363 172.608L235.432 72.0311Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M265.59 124.25C276.191 124.251 286.24 127.12 295.737 132.858L237.669 233.435C228.172 227.697 218.123 224.828 207.522 224.827L265.59 124.25Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M295.719 132.859C305.326 138.406 312.78 145.77 318.081 154.95L260.013 255.527C254.712 246.347 247.258 238.983 237.651 233.436L295.719 132.859Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M387.218 217.608C391.227 210.66 393.527 202.874 394.117 194.25L336.049 294.827C335.459 303.451 333.159 311.237 329.15 318.185L387.218 217.608Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M245.211 132.577C248.413 127.03 255.204 124.257 265.584 124.258L207.516 224.835C197.136 224.834 190.345 227.607 187.143 233.154L245.211 132.577Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M318.094 154.945C322.842 163.17 324.002 171.107 321.573 178.757L263.505 279.334C265.934 271.684 264.774 263.746 260.026 255.522L318.094 154.945Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M176.925 96.6737C180.127 91.1249 184.776 86.4503 190.871 82.6499L132.803 183.227C126.708 187.027 122.059 191.702 118.857 197.25L176.925 96.6737Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M387.226 217.606C385.989 219.749 384.59 221.813 383.028 223.797L324.96 324.373C326.522 322.39 327.921 320.326 329.157 318.183L387.226 217.606Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M317.269 188.408C319.087 185.262 320.519 182.045 321.562 178.758L263.494 279.335C262.451 282.622 261.019 285.839 259.201 288.985L317.269 188.408Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M245.208 132.573C241.895 137.928 243 145.387 248.522 154.95L190.454 255.527C184.932 245.964 183.827 238.505 187.14 233.15L245.208 132.573Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M176.93 96.6719C174.331 101.175 172.686 106.255 171.993 111.91L113.925 212.487C114.618 206.831 116.263 201.752 118.862 197.249L176.93 96.6719Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M317.266 188.413C314.853 192.589 311.757 196.64 307.978 200.566L249.91 301.143C253.689 297.216 256.785 293.166 259.198 288.99L317.266 188.413Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M464.198 304.708L435.375 254.789L377.307 355.366L406.13 405.285L464.198 304.708Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M353.209 254.787C366.68 242.548 376.618 232.22 383.023 223.805L324.955 324.382C318.55 332.797 308.612 343.124 295.141 355.364L353.209 254.787Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M435.37 254.787L353.212 254.784L295.144 355.361L377.302 355.364L435.37 254.787Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M183.921 154.947L248.521 154.95L190.453 255.527L125.853 255.524L183.921 154.947Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M171.992 111.914C170.668 124.537 174.643 138.881 183.92 154.947L125.852 255.524C116.575 239.458 112.599 225.114 113.924 212.491L171.992 111.914Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M307.987 200.562C301.251 207.256 291.203 216.244 277.842 227.528L219.774 328.105C233.135 316.821 243.183 307.832 249.919 301.139L307.987 200.562Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M15.5469 75.1797L44.5359 125.386L-13.5321 225.963L-42.5212 175.756L15.5469 75.1797Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M277.836 227.536C264.033 238.82 253.708 247.904 246.862 254.789L188.794 355.366C195.64 348.481 205.965 339.397 219.768 328.113L277.836 227.536Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M275.358 304.706L464.189 304.713L406.12 405.29L217.29 405.283L275.358 304.706Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M44.5279 125.39L67.3864 125.39L9.31834 225.967L-13.5401 225.966L44.5279 125.39Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M101.341 75.1911L233.863 304.705L175.795 405.282L43.2733 175.768L101.341 75.1911ZM15.5431 75.19L-42.525 175.767L43.277 175.77L101.345 75.1932L15.5431 75.19Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M246.866 254.784L246.534 254.784L188.466 355.361L188.798 355.361L246.866 254.784Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M246.539 254.781L275.362 304.701L217.294 405.277L188.471 355.358L246.539 254.781Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M67.3906 125.391L170.923 304.698L112.855 405.275L9.32257 225.967L67.3906 125.391Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                            <path d="M170.921 304.699L233.865 304.701L175.797 405.278L112.853 405.276L170.921 304.699Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="bevel"/>
                        </g>
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4" style="mix-blend-mode:hard-light">
                            <path d="M246.544 254.79L246.875 254.79C253.722 247.905 264.046 238.82 277.849 227.537C291.21 216.253 301.259 207.264 307.995 200.57C314.62 193.685 319.147 186.418 321.577 178.768C324.006 171.117 322.846 163.18 318.097 154.956C312.796 145.775 305.342 138.412 295.735 132.865C286.238 127.127 276.189 124.258 265.588 124.257C255.208 124.257 248.416 127.03 245.214 132.576C241.902 137.931 243.006 145.39 248.528 154.953L183.928 154.951C174.652 138.885 170.676 124.541 172 111.918C173.546 99.2946 179.84 89.5408 190.882 82.6559C202.035 75.5798 216.887 72.0421 235.439 72.0428C254.874 72.0435 274.144 75.5825 293.248 82.6598C312.242 89.5457 329.579 99.3005 345.261 111.924C360.942 124.548 373.421 138.892 382.697 154.958C391.311 169.877 395.121 182.978 394.128 194.262C393.355 205.546 389.656 215.396 383.031 223.811C376.627 232.226 366.688 242.554 353.217 254.794L435.375 254.797L464.198 304.716L275.367 304.709L246.544 254.79Z" fill="#4B0600"/>
                            <path d="M246.544 254.79L246.875 254.79C253.722 247.905 264.046 238.82 277.849 227.537C291.21 216.253 301.259 207.264 307.995 200.57C314.62 193.685 319.147 186.418 321.577 178.768C324.006 171.117 322.846 163.18 318.097 154.956C312.796 145.775 305.342 138.412 295.735 132.865C286.238 127.127 276.189 124.258 265.588 124.257C255.208 124.257 248.416 127.03 245.214 132.576C241.902 137.931 243.006 145.39 248.528 154.953L183.928 154.951C174.652 138.885 170.676 124.541 172 111.918C173.546 99.2946 179.84 89.5408 190.882 82.6559C202.035 75.5798 216.887 72.0421 235.439 72.0428C254.874 72.0435 274.144 75.5825 293.248 82.6598C312.242 89.5457 329.579 99.3005 345.261 111.924C360.942 124.548 373.421 138.892 382.697 154.958C391.311 169.877 395.121 182.978 394.128 194.262C393.355 205.546 389.656 215.396 383.031 223.811C376.627 232.226 366.688 242.554 353.217 254.794L435.375 254.797L464.198 304.716L275.367 304.709L246.544 254.79Z" stroke="#FF750F" stroke-width="1" stroke-linejoin="round"/>
                        </g>
                        <g class="transition-all delay-300 translate-y-0 opacity-100 duration-750 starting:opacity-0 starting:translate-y-4" style="mix-blend-mode:hard-light">
                            <path d="M67.41 125.402L44.5515 125.401L15.5625 75.1953L101.364 75.1985L233.886 304.712L170.942 304.71L67.41 125.402Z" fill="#4B0600"/>
                            <path d="M67.41 125.402L44.5515 125.401L15.5625 75.1953L101.364 75.1985L233.886 304.712L170.942 304.71L67.41 125.402Z" stroke="#FF750F" stroke-width="1"/>
                        </g>
                    </svg>
                    <div class="absolute inset-0 rounded-t-lg lg:rounded-t-none lg:rounded-r-lg shadow-[inset_0px_0px_0px_1px_rgba(26,26,0,0.16)] dark:shadow-[inset_0px_0px_0px_1px_#fffaed2d]"></div>
                </div>
            </main>
        </div>

        @if (Route::has('login'))
            <div class="h-14.5 hidden lg:block"></div>
        @endif
    </body>
</html>
```

## Public entry points

<a id="source-file-140"></a>
### 140 public/assets/css/admindashboard.css

```css

/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  overflow-y: auto; 
  min-height: 100vh;
  color: white;
  position: relative;
}


/* === BACKGROUND === */
html, body {
  height: 100%;
}

.menu-container {
  display: flex;
  min-height: 100vh; /* ensures it covers the full viewport height */
  position: relative;
  z-index: 1;
}


/* === MAIN CONTENT === */
.main-content {
  margin-left: 300px;       /* prevents content from being hidden under sidebar */
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  padding: 40px;
  position: relative;
  overflow-y: auto;         /* allow only content area to scroll, not sidebar */
}

/* === HEADER === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === DASHBOARD CARDS === */
.dashboard-cards {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 60px;
  background: rgba(77, 77, 77, 0.4);
  border-radius: 20px;
  backdrop-filter: blur(3px);
  padding: 60px;
  margin-top: 40px;
}

.card {
  text-align: center;
}

.card h3 {
  font-size: 1.6rem;
  font-weight: 700;
  margin-top: 15px;
}

.card p {
  font-size: 1rem;
  color: #ccc;
}

/* === CIRCLE PROGRESS === */
/* === CIRCLE PROGRESS === */
/* === CIRCLE PROGRESS === */
.circle {
  --size: 120px;
  width: var(--size);
  height: var(--size);
  border-radius: 50%;
  background: conic-gradient(#ffd700 calc(var(--value) * 1%), #333 0%);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 15px auto;
  position: relative;
  color: #ffd700;
  font-weight: 700;
  font-size: 1.4rem;
}

/* === CIRCLE PROGRESS === */
.circle {
  --size: 120px;
  width: var(--size);
  height: var(--size);
  border-radius: 50%;
  background: conic-gradient(#ffd700 calc(var(--value) * 1%), #333 0%);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 15px auto;
  position: relative;
  color: #ffd700;
  font-weight: 700;
  font-size: 1.4rem;
}

.circle::before {
  content: '';
  position: absolute;
  width: calc(var(--size) - 20px);
  height: calc(var(--size) - 20px);
  background: #0e0e0e;
  border-radius: 50%;
  z-index: 0;
}

.circle span {
  position: relative;
  z-index: 1;
}

a{
  color: white;
  text-decoration: none;
}

.active{
  color:#ffd700;
}
/* ===== PROFILE LOGOUT MODAL ===== */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  text-align: center;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 320px;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}
/* MAIN DASHBOARD LAYOUT */
.dashboard-layout {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 25px;
  margin-top: 20px;
  align-items: stretch;
}

/* MAP */
.dashboard-map {
  background: #111;
  padding: 15px;
  border-radius: 12px;
}

.dashboard-map iframe {
  width: 100%;
  height: 100%;
  min-height: 350px;
  border-radius: 10px;
  border: none;
}

/* PIE CHARTS */
.dashboard-cards {
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  gap: 20px;
}

.card {
  background: #111;
  padding: 20px;
  border-radius: 12px;
  text-align: center;
}
```

<a id="source-file-141"></a>
### 141 public/assets/css/adminlogin.css

```css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body, html {
  height: 100%;
  width: 100%;
  color: #fff;
}

/* ✅ Background image setup */
.background {
  background: url("../images/cimage.png.png") no-repeat center center/cover;
  height: 100vh;
  width: 100%;
  position: relative;
}

/* Dark overlay for readability */
.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.6);
  z-index: 1;
}

/* Header */
header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 30px 80px;
}

header .logo {
  font-size: 28px;
  font-weight: 800;
  line-height: 1.2;
  text-align: center;
}

/* Main content */
main {
  position: relative;
  z-index: 2;
  height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
}

.left-section {
  max-width: 400px;
  text-align: center;
}

.tagline {
  font-weight: 300;
  margin-bottom: 20px;
  font-size: 16px;
}

/* Login Box */
.login-box {
  background: rgba(255,255,255,0.1);
  padding: 30px;
  border-radius: 10px;
  backdrop-filter: blur(5px);
}

.login-box h3 {
  margin-bottom: 15px;
  font-weight: 600;
}

.login-box input {
  width: 100%;
  padding: 10px;
  margin: 8px 0;
  border: none;
  border-radius: 6px;
  outline: none;
  background-color: rgba(255,255,255,0.3);
  color: #fff;
}

.login-box input::placeholder {
  color: #ddd;
}

.login-box button {
  width: 100%;
  padding: 10px;
  background-color: rgba(255,255,255,0.7);
  color: #000;
  font-weight: 600;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}

.login-box button:hover {
  background-color: #fff;
}
.btn-link {
  display: inline-block;
  padding: 10px 20px;
  background: #ffd700;
  color: black;
  text-decoration: none;
  border-radius: 5px;
}
.btn-link:hover {
  background: white;
}
 
```

<a id="source-file-142"></a>
### 142 public/assets/css/billings.css

```css
/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  color: white;
  min-height: 100vh;
  overflow-y: auto;
  position: relative;
}

/* === BACKGROUND (VISUAL ONLY, NEVER BLOCK CLICKS) === */
.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: fixed;
  inset: 0;
  opacity: 0.3;
  filter: brightness(50%);
  z-index: 0;
  pointer-events: none; /* 🔥 KEY FIX */
}

/* === MAIN LAYOUT === */
.menu-container {
  display: flex;
  min-height: 100vh;
  position: relative;
  z-index: 10; /* above background */
}

/* === SIDEBAR === */
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 300px;
  height: 100vh;
  background: rgba(0, 0, 0, 0.7);
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  z-index: 20;
}

.sidebar .logo {
  width: 150px;
  margin-bottom: 40px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 15px;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 28px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
  color: #ffd700;
}

/* === MAIN CONTENT === */
.main-content {
  margin-left: 300px;
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  padding: 40px;
  position: relative;
  overflow-y: auto;
  z-index: 30;
}

/* === HEADER === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  filter: brightness(0) invert(1);
}

/* === CONTENT SECTION === */
.content-section {
  margin-top: 40px;
  background: rgba(0, 0, 0, 0.6);
  border-radius: 15px;
  padding: 40px;
  backdrop-filter: blur(3px);
  position: relative;
  z-index: 40;
}

/* === SEARCH BAR === */
.search-bar {
  margin-bottom: 20px;
}

.search-bar input {
  width: 25%;
  padding: 8px 15px;
  border-radius: 6px;
  border: none;
  outline: none;
  background: rgba(255, 255, 255, 0.1);
  color: white;
}

/* === TABLE === */
table {
  width: 100%;
  border-collapse: collapse;
  background: rgba(255, 255, 255, 0.08);
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 25px;
}

thead {
  background: rgba(255, 255, 255, 0.15);
}

th, td {
  padding: 12px 18px;
  font-size: 0.95rem;
}

tbody tr {
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  cursor: pointer;
}

tbody tr:hover {
  background: rgba(255, 255, 255, 0.08);
}

/* === SELECTED ROW === */
#billingTable tbody tr.selected {
  background-color: rgba(255, 215, 0, 0.25);
}

#billingTable tbody tr.selected td {
  color: #fff;
}

/* === ACTION BUTTONS (DELETE FIXED) === */
.action-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
  position: relative;
  z-index: 100;
}

.action-buttons button {
  background: #fff;
  color: #000;
  border: none;
  padding: 8px 20px;
  font-weight: 600;
  border-radius: 4px;
  cursor: pointer;
}

.action-buttons button:hover {
  background: #ffd700;
}

/* === MODALS === */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 30px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
  text-align: center;
}

.modal-content.small {
  width: 320px;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
}

.modal-buttons button:hover {
  background: white;
}

/* === LINKS === */
a {
  color: white;
  text-decoration: none;
}

.active {
  color: #ffd700;
}
.selected-row {
  background: rgba(255, 215, 0, 0.3) !important;
}
```

<a id="source-file-143"></a>
### 143 public/assets/css/customers.css

```css
/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  color: white;
  min-height: 100vh;
  overflow-y: auto;
  position: relative;
}

/* === BACKGROUND === */
.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: absolute;
  inset: 0;
  opacity: 0.3;
  filter: brightness(50%);
  z-index: 0;
}

/* === MAIN LAYOUT === */
.menu-container {
  display: flex;
  min-height: 100vh;
  position: relative;
  z-index: 1;
}

/* === SIDEBAR === */
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 300px;
  height: 100vh;
  background: rgba(0, 0, 0, 0.7);
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
}

.sidebar .logo {
  width: 150px;
  margin-bottom: 40px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 15px;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 28px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
  color: #ffd700;
}

/* === MAIN CONTENT === */
.main-content {
  margin-left: 300px;
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  padding: 40px;
  position: relative;
  overflow-y: auto;
  z-index: 1;
}

/* === HEADER === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === CONTENT SECTION === */
.content-section {
  margin-top: 40px;
  background: rgba(0, 0, 0, 0.6);
  border-radius: 15px;
  padding: 40px;
  backdrop-filter: blur(3px);
}

/* === TABLE === */
table {
  width: 100%;
  border-collapse: collapse;
  background: rgba(255, 255, 255, 0.08);
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 25px;
}

thead {
  background: rgba(255, 255, 255, 0.15);
}

th, td {
  text-align: left;
  padding: 12px 18px;
  font-size: 0.95rem;
}

th {
  font-weight: 600;
  letter-spacing: 0.5px;
}

tbody tr {
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  transition: background 0.3s;
}

tbody tr:hover {
  background: rgba(255, 255, 255, 0.1);
}


/* === ACTION BUTTONS === */
.action-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
}

.action-buttons button {
  background: #fff;
  color: #000;
  border: none;
  padding: 8px 20px;
  font-weight: 600;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-buttons button:hover {
  background: #ffd700;
  color: #000;
  box-shadow: 0 0 10px #ffd700;
}
a{
  color: white;
  text-decoration: none;
}

.active{
  color:#ffd700;
}

/* === MODAL STYLES === */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.6);
  justify-content: center;
  align-items: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

.modal-content {
  background: rgba(30, 30, 30, 0.95);
  padding: 30px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  color: white;
  box-shadow: 0 0 15px rgba(255, 215, 0, 0.3);
  position: relative;
}

.modal-content h2 {
  margin-bottom: 15px;
  color: #ffd700;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  padding-bottom: 8px;
}

.close-btn {
  position: absolute;
  top: 10px;
  right: 15px;
  font-size: 24px;
  color: #fff;
  cursor: pointer;
  transition: color 0.3s ease;
}

.close-btn:hover {
  color: #ffd700;
}

.notification-list {
  list-style: none;
  padding: 0;
}

.notification-list li {
  background: rgba(255, 255, 255, 0.08);
  margin-bottom: 10px;
  padding: 10px 15px;
  border-radius: 6px;
  font-size: 0.95rem;
  transition: background 0.3s ease;
}

.notification-list li:hover {
  background: rgba(255, 255, 255, 0.15);
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}
/* === ADD & DELETE BUTTONS === */
.add-btn, .delete-btn {
  background: #ffd700;
  color: #000;
  border: none;
  padding: 6px 14px;
  font-weight: 600;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  margin-right: 8px;
}

.add-btn:hover {
  background: #fff;
  box-shadow: 0 0 10px #ffd700;
}

.delete-btn {
  background: #ff4d4d;
  color: #fff;
}

.delete-btn:hover {
  background: #ff6666;
  box-shadow: 0 0 10px #ff4d4d;
}

/* MATCH SEARCH BAR */
.search-bar {
  display: 20%;
  align-items: center;
  margin-bottom: 20px;
}

.search-bar input {
  flex: 1;
  padding: 8px 15px;
  border-radius: 6px;
  border: none;
  outline: none;
  font-size: 0.9rem;
  background: rgba(255,255,255,0.1);
  color: white;
}

/* REMOVE ACTION BUTTONS FROM ROWS */
td button {
  display: none;
}

/* USE BILLINGS BUTTON FORMAT */
.action-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
  margin-top: 10px;
}

.action-buttons button {
  background: #fff;
  color: #000;
  border: none;
  padding: 8px 20px;
  font-weight: 600;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-buttons button:hover {
  background: #ffd700;
  box-shadow: 0 0 10px #ffd700;
}

/* ===== PROFILE LOGOUT MODAL ===== */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  text-align: center;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 320px;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}

.customer-form-grid {
  display: grid;
  grid-template-columns: 150px 1fr;
  gap: 10px 15px;
  align-items: center;
}

/* Input fields */
.customer-form-grid input {
  width: 100%;
  padding: 8px;
  border-radius: 5px;
  border: none;
}

/* Buttons row */
.modal-buttons {
  margin-top: 20px;
  display: flex;
  justify-content: center;
  gap: 20px;
}

```

<a id="source-file-144"></a>
### 144 public/assets/css/ownerslist.css

```css
/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  color: white;
  min-height: 100vh;
  overflow-y: auto;
  position: relative;
}

/* === BACKGROUND === */
.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: absolute;
  inset: 0;
  opacity: 0.3;
  filter: brightness(50%);
  z-index: 0;
}

/* === MAIN LAYOUT === */
.menu-container {
  display: flex;
  min-height: 100vh;
  position: relative;
  z-index: 1;
}

/* === SIDEBAR === */
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 300px;
  height: 100vh;
  background: rgba(0, 0, 0, 0.7);
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
}

.sidebar .logo {
  width: 150px;
  margin-bottom: 40px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 15px;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 28px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
  color: #ffd700;
}

/* === MAIN CONTENT === */
.main-content {
  margin-left: 300px;
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  padding: 40px;
  position: relative;
  overflow-y: auto;
  z-index: 1;
}

/* === HEADER === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === CONTENT SECTION === */
.content-section {
  margin-top: 40px;
  background: rgba(0, 0, 0, 0.6);
  border-radius: 15px;
  padding: 40px;
  backdrop-filter: blur(3px);
}

/* === SEARCH BAR === */
.search-bar {
  display: 20%;
  align-items: center;
  gap: 10px;
  margin-bottom: 20px;
}

.search-bar input {
  flex: 1;
  padding: 8px 15px;
  border-radius: 6px;
  border: none;
  outline: none;
  font-size: 0.9rem;
  background: rgba(255, 255, 255, 0.1);
  color: white;
}

/* === TABLE === */
table {
  width: 100%;
  border-collapse: collapse;
  background: rgba(255, 255, 255, 0.08);
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 25px;
}

thead {
  background: rgba(255, 255, 255, 0.15);
}

th, td {
  text-align: left;
  padding: 12px 18px;
  font-size: 0.95rem;
}

th {
  font-weight: 600;
  letter-spacing: 0.5px;
}

tbody tr {
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  transition: background 0.3s;
}

tbody tr:hover {
  background: rgba(255, 255, 255, 0.1);
}

/* === ACTION BUTTONS === */
.action-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
}

.action-buttons button {
  background: #fff;
  color: #000;
  border: none;
  padding: 8px 20px;
  font-weight: 600;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-buttons button:hover {
  background: #ffd700;
  color: #000;
  box-shadow: 0 0 10px #ffd700;
}
a{
  color: white;
  text-decoration: none;
}

.active{
  color:#ffd700;
}
/* ===== PROFILE LOGOUT MODAL ===== */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  text-align: center;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 320px;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0,0,0,0.7);
  justify-content: center;
  align-items: center;
  z-index: 999;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 350px;
  text-align: center;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.selected-row {
  background: rgba(255, 215, 0, 0.3) !important;
}
```

<a id="source-file-145"></a>
### 145 public/assets/css/rentturn.css

```css
/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  color: white;
  min-height: 100vh;
  overflow-y: auto;
  position: relative;
}

/* === BACKGROUND === */
.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: absolute;
  inset: 0;
  opacity: 0.3;
  filter: brightness(50%);
  z-index: 0;
}

/* === MAIN LAYOUT === */
.menu-container {
  display: flex;
  min-height: 100vh;
  position: relative;
  z-index: 1;
}

/* === SIDEBAR === */
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 300px;
  height: 100vh;
  background: rgba(0, 0, 0, 0.7);
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  align-items: flex-start;
}

.sidebar .logo {
  width: 150px;
  margin-bottom: 40px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 15px;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 28px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
  color: #ffd700;
}

/* === MAIN CONTENT === */
.main-content {
  margin-left: 300px;
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  padding: 40px;
  position: relative;
  overflow-y: auto;
  z-index: 1;
}

/* === HEADER === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === CONTENT SECTION === */
.content-section {
  margin-top: 40px;
  background: rgba(0, 0, 0, 0.6);
  border-radius: 15px;
  padding: 40px;
  backdrop-filter: blur(3px);
}

/* === TABLE === */
table {
  width: 100%;
  border-collapse: collapse;
  background: rgba(255, 255, 255, 0.08);
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 25px;
}

thead {
  background: rgba(255, 255, 255, 0.15);
}

th, td {
  text-align: left;
  padding: 12px 18px;
  font-size: 0.95rem;
}

th {
  font-weight: 600;
  letter-spacing: 0.5px;
}

tbody tr {
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  transition: background 0.3s;
}

tbody tr:hover {
  background: rgba(255, 255, 255, 0.1);
}

/* === ACTION BUTTONS === */
.action-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
}

.action-buttons button {
  background: #fff;
  color: #000;
  border: none;
  padding: 8px 20px;
  font-weight: 600;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-buttons button:hover {
  background: #ffd700;
  color: #000;
  box-shadow: 0 0 10px #ffd700;
}
a{
  color: white;
  text-decoration: none;
}

.active{
  color:#ffd700;
}
/* ===== PROFILE LOGOUT MODAL ===== */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  text-align: center;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 320px;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}

#approveBtn:hover {
  background: #ffd700;
  color: black;
}

#denyBtn:hover {
  background: #ffd700; 
  color: white;
}

/* ===============================
   ADD BILL MODAL OVERLAY
================================ */
.modal {
    display: none;
    position: fixed;
    z-index: 999;
    inset: 0;
    background: rgba(0, 0, 0, 0.65);
    justify-content: center;
    align-items: center;
}

/* ===============================
   MODAL BOX
================================ */
.modal-content {
    background: #1f1f1f;
    width: 420px;
    padding: 25px 30px;
    border-radius: 14px;
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6);
    animation: modalFadeIn 0.3s ease;
}

/* ===============================
   TITLE
================================ */
.modal-content h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #f1f1f1;
    font-weight: 600;
}

/* ===============================
   FORM ELEMENTS
================================ */
.modal-content label {
    display: block;
    margin-bottom: 6px;
    font-size: 13px;
    color: #bdbdbd;
}

.modal-content input {
    width: 100%;
    padding: 10px 12px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: none;
    outline: none;
    background: #2b2b2b;
    color: #fff;
    font-size: 14px;
}

/* Readonly fields */
.modal-content input[readonly] {
    background: #252525;
    color: #aaa;
    cursor: not-allowed;
}

/* ===============================
   BUTTONS
================================ */
.modal-buttons {
    display: flex;
    justify-content: space-between;
    gap: 10px;
}

.modal-buttons button {
    flex: 1;
    padding: 10px 0;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    font-weight: 500;
}

/* Save */
.modal-buttons button[type="submit"] {
    background: linear-gradient(135deg, #2ecc71, #27ae60);
    color: #fff;
}

/* Cancel */
.modal-buttons .closeBtn {
    background: #444;
    color: #ddd;
}

.modal-buttons button:hover {
    opacity: 0.9;
}

/* ===============================
   ADD BILL BUTTON (TABLE)
================================ */
.addBillBtn {
    background: linear-gradient(135deg, #f1c40f, #f39c12);
    color: #222;
    border: none;
    padding: 6px 14px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 13px;
    font-weight: 500;
}

.addBillBtn:hover {
    opacity: 0.85;
}

/* ===============================
   ANIMATION
================================ */
@keyframes modalFadeIn {
    from {
        transform: translateY(-20px);
        opacity: 0;
    }
    to {
        transform: translateY(0);
        opacity: 1;
    }
}
tr.selected {
  background: rgba(255, 215, 0, 0.3);
}

tr.approved {
  background: rgba(0, 255, 0, 0.25);
}
```

<a id="source-file-146"></a>
### 146 public/assets/css/user/about-us.css

```css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body, html {
  height: 100%;
  width: 100%;
  color: #fff;
}
.background {
    background: url("/assets/images/user/images/cimage.png.png") 
                no-repeat center center / cover;
}


.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.6);
  z-index: 1;
}

header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: flex-end;
  align-items: center;
  padding: 30px 80px;
}

nav ul {
  list-style: none;
  display: flex;
  gap: 30px;
}

nav ul li a {
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  letter-spacing: 1px;
  transition: 0.3s;
}

nav ul li a:hover {
  color: #f1c40f;
}

main {
  position: relative;
  z-index: 2;
  height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  text-align: center;
  padding: 0 20px;
}

.info-box {
  background: rgba(255, 255, 255, 0.1);
  padding: 30px;
  border-radius: 10px;
  backdrop-filter: blur(5px);
  max-width: 500px;
  width: 100%;
  margin: 0 auto;
  text-align: center;
}

.info-box h1 {
  font-size: 36px;
  font-weight: 700;
  margin-bottom: 20px;
}

.info-box p {
  font-size: 18px;
  margin-bottom: 15px;
}

.info-box a {
  color: #f1c40f;
  text-decoration: none;
}

.info-box a:hover {
  text-decoration: underline;
}

a{
  color: white;
  text-decoration: none;
}

.active{
  color: #ffd700;
}
```

<a id="source-file-147"></a>
### 147 public/assets/css/user/contact.css

```css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body, html {
  height: 100%;
  width: 100%;
  color: #fff;
}
.background {
    background: url("/assets/images/user/images/cimage.png.png") 
                no-repeat center center / cover;
}



/* Dark overlay for readability */
.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.6);
  z-index: 1;
}

/* Header */
header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: flex-end;
  align-items: center;
  padding: 30px 80px;
}

nav ul {
  list-style: none;
  display: flex;
  gap: 30px;
}

nav ul li a {
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  letter-spacing: 1px;
  transition: 0.3s;
}

nav ul li a:hover {
  color: #f1c40f;
}

/* Main content */
main {
  position: relative;
  z-index: 2;
  height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  text-align: center;
  padding: 0 20px;
}

/* Info box */
.info-box {
  background: rgba(255, 255, 255, 0.1);
  padding: 30px;
  border-radius: 10px;
  backdrop-filter: blur(5px);
  max-width: 500px;
  width: 100%;
  margin: 0 auto;
  text-align: center;
}

.info-box h1 {
  font-size: 36px;
  font-weight: 700;
  margin-bottom: 20px;
}

.info-box p {
  font-size: 18px;
  margin-bottom: 15px;
}

.info-box a {
  color: #f1c40f;
  text-decoration: none;
}

.info-box a:hover {
  text-decoration: underline;
}

.info-box form {
  display: flex;
  flex-direction: column;
}

.info-box input, .info-box textarea {
  padding: 10px;
  margin: 8px 0;
  border: none;
  border-radius: 6px;
  outline: none;
  background-color: rgba(255, 255, 255, 0.3);
  color: #fff;
}

.info-box textarea {
  resize: vertical;
  height: 150px;
}

.info-box button {
  padding: 10px;
  background-color: rgba(255, 255, 255, 0.7);
  color: #000;
  font-weight: 600;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}

.info-box button:hover {
  background-color: #fff;
}


a{
  color: white;
  text-decoration: none;
}

.active{
  color: #ffd700;
}
```

<a id="source-file-148"></a>
### 148 public/assets/css/user/dashboard.css

```css
/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  overflow: hidden;
  height: 100vh;
  color: white;
  position: relative;
}

/* === BACKGROUND === */
.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 0;
  opacity: 0.3;
  filter: brightness(60%);
}

/* === LAYOUT === */
.menu-container {
  display: flex;
  height: 100vh;
  position: relative;
  z-index: 1;
}

/* === SIDEBAR === */
.sidebar {
  width: 270px;
  background: rgba(0, 0, 0, 0.7);
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  gap: 40px;
}

.sidebar .logo {
  width: 150px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 25px;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 25px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
  color: #ffd700;
}

a{
  color: white;
  text-decoration: none;
}

.active{
  color: #ffd700;
}

/* === MAIN CONTENT === */
.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  padding: 40px;
  position: relative;
}

/* === HEADER === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === CENTERED DASHBOARD CARDS === */
.dashboard-cards {
  flex: 1;
  display: flex;
  justify-content: center;   /* center horizontally */
  align-items: center;       /* center vertically */
  gap: 60px;
  background: rgba(77, 77, 77, 0.4);
  border-radius: 20px;
  backdrop-filter: blur(3px);
  padding: 60px;
  margin-top: 40px;
}

.card {
  text-align: center;
}

.card h3 {
  font-size: 1.6rem;
  font-weight: 700;
  margin-top: 15px;
}

.card p {
  font-size: 1rem;
  color: #ccc;
}

/* === CIRCLE PROGRESS === */
.circle {
  --size: 120px;
  width: var(--size);
  height: var(--size);
  border-radius: 50%;
  background: conic-gradient(#ffd700 calc(var(--value) * 1%), #333 0%);
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto;
  position: relative;
}

.circle::before {
  content: '';
  position: absolute;
  width: calc(var(--size) - 20px);
  height: calc(var(--size) - 20px);
  background: #0e0e0e;
  border-radius: 50%;
}

/* === NOTIFICATION POPUP === */
.notif-popup {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.4);
  backdrop-filter: blur(2px);
  z-index: 999;
}

.notif-container {
  background: rgba(77, 77, 77, 0.25);
  backdrop-filter: blur(5px);
  border-radius: 15px;
  border: 1px solid rgba(255, 255, 255, 0.2);
  color: white;
  padding: 25px 35px;
  width: 400px;
  max-height: 500px;
  overflow-y: auto;
  position: absolute;
  top: 90px; /* below your topbar */
  right: 60px; /* adjust if needed */
  animation: slideDown 0.3s ease;
}

@keyframes slideDown {
  from { opacity: 0; transform: translateY(-20px); }
  to { opacity: 1; transform: translateY(0); }
}

.notif-container header h2 {
  font-size: 1.3rem;
  font-weight: 600;
  margin-bottom: 15px;
}

.notification-panel {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.notification {
  display: flex;
  align-items: flex-start;
  gap: 15px;
  background: rgba(255, 255, 255, 0.08);
  padding: 15px;
  border-radius: 10px;
  border: 1px solid rgba(255, 255, 255, 0.2);
}

.notif-icon {
  width: 24px;
  height: 24px;
  filter: brightness(0) invert(1);
}

.notification a {
  color: #ffd700;
  text-decoration: underline;
}

.notification a:hover {
  color: white;
}

/* === NOTIFICATION POPUP === */
.notif-popup {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  display: none; /* hidden by default */
  justify-content: center;
  align-items: center;
  z-index: 999;
}

.notif-container {
  background: rgba(40, 40, 40, 0.95);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 15px;
  padding: 25px 35px;
  max-width: 500px;
  width: 90%;
  color: white;
  text-align: left;
  backdrop-filter: blur(6px);
}

.notif-container header h2 {
  font-size: 1.4rem;
  margin-bottom: 20px;
  color: #ffd700;
  text-align: center;
}

.notification {
  display: flex;
  gap: 15px;
  align-items: flex-start;
  background: rgba(255, 255, 255, 0.1);
  padding: 15px;
  border-radius: 10px;
}

.notif-icon {
  width: 28px;
  height: 28px;
  filter: brightness(0) invert(1);
}

.notification a {
  color: #ffd700;
  text-decoration: underline;
}
.notification a:hover {
  color: white;
}

/* === PROFILE POPUP === */
.profile-popup {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: transparent; /* no overlay */
  display: none; /* hidden by default */
  justify-content: flex-end;
  align-items: flex-start;
  padding-top: 80px;
  padding-right: 40px;
  z-index: 999;
}

.profile-container {
  background: rgba(40, 40, 40, 0.95);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 10px;
  padding: 15px 20px;
  width: 200px;
  color: white;
  text-align: left;
  box-shadow: 0 0 15px rgba(0,0,0,0.5);
}

.profile-container ul {
  list-style: none;
}

.profile-container li {
  padding: 10px 0;
}

.profile-container li a {
  color: white;
  text-decoration: none;
  font-weight: 500;
  display: block;
  transition: 0.3s ease;
}

.profile-container li a:hover {
  color: #ffd700;
}

.logout-popup {
  display: none;
  position: fixed;
  top: 0; left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0,0,0,0.5);
  justify-content: center;
  align-items: center;
  z-index: 1500;
}

.logout-container {
  background: #1a1a1a;
  padding: 25px;
  border-radius: 10px;
  text-align: center;
  color: white;
  width: 300px;
}

.logout-buttons {
  display: flex;
  justify-content: space-around;
  margin-top: 20px;
}

.yes-btn, .no-btn {
  padding: 8px 15px;
  border-radius: 5px;
  border: none;
  cursor: pointer;
  font-weight: 600;
  text-decoration: none;
  color: white;
}

.yes-btn {
  background-color: #e74c3c; /* red */
}

.no-btn {
  background-color: #3498db; /* blue */
}
```

<a id="source-file-149"></a>
### 149 public/assets/css/user/login.css

```css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body, html {
  height: 100%;
  width: 100%;
  color: #fff;
}

/* Background setup */
.background {
    background: url("/assets/images/user/images/cimage.png.png") 
                no-repeat center center / cover;
}

/* Dark overlay for readability */
.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.6);
  z-index: 1;
}

/* Header */
header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: flex-end;
  align-items: center;
  padding: 30px 80px;
}

nav ul {
  list-style: none;
  display: flex;
  gap: 30px;
}

nav ul li a {
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  letter-spacing: 1px;
  transition: 0.3s;
}

nav ul li a:hover {
  color: #f1c40f;
}

/* Main content */
main {
  position: relative;
  z-index: 2;
  height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  text-align: center;
  padding: 0 20px;
}

/* Logo on top of tagline */
.logo-login {
  font-size: 32px;
  font-weight: 800;       /* Bold */
  font-style: italic;     /* Italic */
  line-height: 1.2;
  color: #fff;
  margin-bottom: 15px;
  text-shadow: 2px 2px 8px rgba(0,0,0,0.7); /* optional for visibility */
}

.tagline {
  font-weight: 300;
  font-size: 18px;
  margin-bottom: 30px;
}

/* Login box */
.login-box {
  background: rgba(255,255,255,0.1);
  padding: 30px;
  border-radius: 10px;
  backdrop-filter: blur(5px);
  max-width: 400px;
  width: 100%;
  margin: 0 auto;
}

.login-box h3 {
  margin-bottom: 15px;
  font-weight: 600;
}

.login-box input {
  width: 100%;
  padding: 10px;
  margin: 8px 0;
  border: none;
  border-radius: 6px;
  outline: none;
  background-color: rgba(255,255,255,0.3);
  color: #fff;
}

.login-box input::placeholder {
  color: #ddd;
}

.login-box .forgot {
  display: block;
  text-align: right;
  color: #fff;
  font-size: 13px;
  margin-bottom: 10px;
  text-decoration: none;
}

.login-box button {
  width: 100%;
  padding: 10px;
  background-color: rgba(255,255,255,0.7);
  color: #000;
  font-weight: 600;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}

.login-box button:hover {
  background-color: #fff;
}
.btn-link {
  display: inline-block;
  padding: 10px 150px;
  background: #ffd700;
  color: black;
  text-decoration: none;
  border-radius: 5px;
}
.btn-link:hover {
  background: white;
}

.signup-text {
  text-align: center;
  font-size: 13px;
  margin-top: 15px;
}

.signup-text a {
  color: #f1c40f;
  text-decoration: none;
  font-weight: 600;
}

a{
  color: white;
  text-decoration: none;
}

.active{
  color: #ffd700;
}
```

<a id="source-file-150"></a>
### 150 public/assets/css/user/profile.css

```css
/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  overflow: hidden;
  height: 100vh;
  color: white;
  position: relative;
}

/* Background must not block clicks */
.background {
    position: fixed;
    inset: 0;
    pointer-events: none;
    z-index: 0;
}

/* Header & icon must be above everything */
header {
    position: relative;
    z-index: 10;
}

.icons {
    position: relative;
    z-index: 20;
}

#profileIcon {
    cursor: pointer;
    pointer-events: auto;
}


/* === LAYOUT === */
.menu-container {
  display: flex;
  height: 100vh;
  position: relative;
  z-index: 1;
}

/* === SIDEBAR === */
.sidebar {
  width: 270px;
  background: rgba(0, 0, 0, 0.7);
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  gap: 40px;
}

.sidebar .logo {
  width: 150px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
  width: 100%;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 25px;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 25px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
  color: #ffd700;
}


a{
  color: white;
  text-decoration: none;
}

.active{
  color: #ffd700;
}




/* === MAIN CONTENT === */
.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  padding: 40px;
  position: relative;
}

/* === HEADER === */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === PROFILE FORM (TWO COLUMNS) === */
.profile-form {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
}

form {
  background: rgba(77, 77, 77, 0.4);
  border-radius: 20px;
  backdrop-filter: blur(3px);
  padding: 40px 60px;
  width: 850px;
  display: flex;
  flex-direction: column;
  gap: 25px;
}

.form-columns {
  display: flex;
  justify-content: space-between;
  gap: 40px;
}

.column {
  display: flex;
  flex-direction: column;
  gap: 15px;
  width: 48%;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

label {
  font-weight: 600;
  color: #fff;
}

/* === INPUTS === */
input, select {
  padding: 10px 15px;
  border: none;
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.1);
  color: white;
  outline: none;
  font-size: 1rem;
}

input::placeholder {
  color: #ccc;
}

/* === GENDER DROPDOWN BLACK & WHITE === */
select {
  background: rgba(0, 0, 0, 0.8);
  color: white;
  border: 1px solid rgba(255, 255, 255, 0.3);
  border-radius: 8px;
  padding: 10px 15px;
  font-size: 1rem;
  outline: none;
  appearance: none;
  -webkit-appearance: none;
  -moz-appearance: none;
  cursor: pointer;
  background-image: url("data:image/svg+xml;charset=UTF-8,<svg fill='white' height='20' width='20' viewBox='0 0 24 24' xmlns='http://www.w3.org/2000/svg'><path d='M7 10l5 5 5-5z'/></svg>");
  background-repeat: no-repeat;
  background-position: right 15px center;
  background-size: 16px;
  transition: all 0.3s ease;
}

select:hover {
  background: rgba(255, 255, 255, 0.1);
}

select option {
  background-color: #000;
  color: #fff;
}

/* === BUTTON === */
.add-btn {
  background: #ffd700;
  color: #000;
  border: none;
  padding: 12px;
  border-radius: 8px;
  font-weight: 700;
  cursor: pointer;
  align-self: flex-end;
  width: 100px;
  transition: background 0.3s ease, transform 0.3s ease;
}

.add-btn:hover {
  background: #ffdf33;
  transform: scale(1.05);
}



/* === NOTIFICATION POPUP === */
.notif-popup {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  display: none; /* hidden by default */
  justify-content: center;
  align-items: center;
  z-index: 999;
}

.notif-container {
  background: rgba(40, 40, 40, 0.95);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 15px;
  padding: 25px 35px;
  max-width: 500px;
  width: 90%;
  color: white;
  text-align: left;
  backdrop-filter: blur(6px);
}

.notif-container header h2 {
  font-size: 1.4rem;
  margin-bottom: 20px;
  color: #ffd700;
  text-align: center;
}

.notification {
  display: flex;
  gap: 15px;
  align-items: flex-start;
  background: rgba(255, 255, 255, 0.1);
  padding: 15px;
  border-radius: 10px;
}

.notif-icon {
  width: 28px;
  height: 28px;
  filter: brightness(0) invert(1);
}

.notification a {
  color: #ffd700;
  text-decoration: underline;
}
.notification a:hover {
  color: white;
}
 /* POPUP BASE */
        .popup {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.6);
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        .popup-box {
            background: #1a1a1a;
            padding: 25px;
            border-radius: 12px;
            width: 320px;
            color: black;
        }

        .popup-box h3 {
            margin-bottom: 15px;
            color: #ffd700;
        }

        .popup-box input,
        .popup-box select {
            width: 100%;
            margin-bottom: 12px;
        }

        .popup-box button {
            width: 100%;
            margin-top: 10px;
        }

        .close-btn {
            float: right;
            cursor: pointer;
            font-size: 18px;
        }
             /* Vehicle summary styling */
        .vehicle-summary {
            background: black;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 8px;
            text-align: center;
        }
        .vehicle-summary img.vehicle-img {
            width: 150px;
            height: auto;
            margin-bottom: 10px;
            border-radius: 5px;
        }

        /* Popup styling (optional, if not in CSS file) */
        .popup {
            display: none;
            position: fixed;
            top:0; left:0; right:0; bottom:0;
            background: rgba(0,0,0,0.5);
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }
        .popup-box {
            background: black;
            padding: 20px;
            border-radius: 8px;
            width: 300px;
            text-align: center;
        }
        .close-btn {
            float: right;
            cursor: pointer;
        }
        

/* === PROFILE LAYOUT === */
.profile-layout {
  display: flex;
  gap: 40px;                /* space between form & summary */
  align-items: flex-start;
}

/* FORM LEFT */
.profile-layout form {
  flex: 2;                  /* form is wider */
}

/* VEHICLE SUMMARY RIGHT */
.vehicle-summary {
  flex: 1;
  background: rgba(0,0,0,0.75);
  padding: 20px;
  border-radius: 15px;
  text-align: center;
  min-width: 260px;
}

/* VEHICLE IMAGE */
.vehicle-summary img.vehicle-img {
  width: 100%;
  max-width: 220px;
  margin: 15px auto;
  border-radius: 8px;
}

/* TEXT SPACING */
.vehicle-summary p {
  margin-bottom: 8px;
}
header {
    position: relative;
    z-index: 10;
}

.icons {
    position: relative;
    z-index: 20;
}

#profileIcon {
    cursor: pointer;
    z-index: 30;
    position: relative;
}

/* === MODALS === */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.8);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  padding: 30px;
  border-radius: 10px;
  width: 400px;
  color:white;
  box-shadow: 0 0 15px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 350px;
  text-align: center;
}

.modal-content h2, .modal-content h3 {
  margin-bottom: 20px;
  color: #ffd700;
  text-align: center;
}

.modal-content label {
  display: block;
  margin-top: 10px;
  font-size: 0.9rem;
}

.modal-content input, 
.modal-content select {
  width: 100%;
  padding: 8px;
  margin-top: 5px;
  border-radius: 5px;
  border: none;
  background: rgba(255, 255, 255, 0.712);
  color: black;
  outline: none;
}

.modal-buttons {
  display: flex;
  justify-content: space-between;
  margin-top: 25px;
}

.modal-buttons button {
  flex: 1;
  margin: 0 5px;
  background: #ffd700;
  border: none;
  padding: 10px;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 600;
  color: black;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}
/* === SELECTED ROW HIGHLIGHT === */
#vehicleTable tbody tr.selected {
  outline: 1px solid #ffd700;
  background: rgba(255, 215, 0, 0.1);
}
/* === MODAL BASE STYLES === */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 350px;
  text-align: center;
}

.modal-content h2, .modal-content h3 {
  margin-bottom: 20px;
  text-align: center;
}

.modal-content label {
  display: block;
  margin-top: 10px;
  font-weight: 600;
}

.modal-content input, 
.modal-content select {
  width: 100%;
  padding: 8px 10px;
  margin-top: 5px;
  border-radius: 6px;
  border: none;
  background: rgba(255, 255, 255, 0.712);
  color: black;
  outline: none;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}
/* ===== PROFILE LOGOUT MODAL ===== */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  text-align: center;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 320px;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}

.customer-form-grid {
  display: grid;
  grid-template-columns: 150px 1fr;
  gap: 10px 15px;
  align-items: center;
}

/* Input fields */
.customer-form-grid input {
  width: 100%;
  padding: 8px;
  border-radius: 5px;
  border: none;
}

/* Buttons row */
.modal-buttons {
  margin-top: 30px;
  display: flex;
  justify-content: center;
  gap: 20px;
}

.modal-content form {
  background: none !important;
  padding: 0 !important;
  margin: 0 !important;
  border-radius: 0 !important;
}


/* === APPLY SAME DESIGN TO EDIT PROFILE LINK === */
.modal-buttons a.btn {
  background: #ffd700;
  color: #000;
  font-weight: 600;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

/* Hover effect (same as buttons) */
.modal-buttons a.btn:hover {
  background: white;
}
```

<a id="source-file-151"></a>
### 151 public/assets/css/user/receipts.css

```css
/* === BASE STYLE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  color: white;
  overflow: hidden;
  height: 100vh;
  position: relative;
}

/* === BACKGROUND === */
.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 0;
  opacity: 0.3;
  filter: brightness(60%);
}

/* === LAYOUT === */
.menu-container {
  display: flex;
  height: 100vh;
  position: relative;
  z-index: 1;
}

/* === SIDEBAR === */
.sidebar {
  width: 270px;
  background: rgba(0, 0, 0, 0.7);
  padding: 40px 20px;
  display: flex;
  flex-direction: column;
  gap: 40px;
}

.sidebar .logo {
  width: 150px;
  align-self: center;
}

.sidebar ul {
  list-style: none;
}

.sidebar ul li {
  display: flex;
  align-items: center;
  gap: 15px;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 25px;
  cursor: pointer;
  padding: 10px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar ul li img {
  width: 25px;
  filter: brightness(0) invert(1);
}

.sidebar ul li:hover,
.sidebar ul li.active {
  background: rgba(255, 255, 255, 0.1);
  color: #ffd700;
}

a {
  color: white;
  text-decoration: none;
}

.active {
  color: #ffd700;
}

/* === MAIN CONTENT === */
.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  padding: 40px;
  position: relative;
  overflow-y: auto;
}

header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === RECEIPT CARDS === */
.receipts-container {
  margin-top: 30px;
  display: flex;
  flex-direction: column;
  gap: 25px;
}

.receipt-card {
  background: rgba(255, 255, 255, 0.1);
  border: 1px solid rgba(255, 255, 255, 0.2);
  padding: 25px;
  border-radius: 15px;
  backdrop-filter: blur(6px);
  box-shadow: 0 0 12px rgba(0,0,0,0.5);
  transition: 0.3s;
  margin-bottom: 20px; /* spacing between receipts */
}

.receipt-card:hover {
  transform: scale(1.015);
  background: rgba(255, 255, 255, 0.15);
}

.receipt-card h3 {
  margin-bottom: 15px;
  font-size: 1.3rem;
  color: #ffd700;
}

.receipt-details p {
  margin: 6px 0;
  font-size: 0.95rem;
}

/* No Receipts Text */
.no-receipts {
  font-size: 1.1rem;
  text-align: center;
  opacity: 0.7;
}

/* === PROFILE POPUP === */
.profile-info-popup {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0,0,0,0.6);
  justify-content: center;
  align-items: center;
  z-index: 9999;
}

.popup-content {
  background: #fff;
  padding: 20px;
  border-radius: 10px;
  width: 400px;
  color: #000;
  max-height: 80vh;
  overflow-y: auto;
}

.close-btn {
  float: right;
  cursor: pointer;
  font-size: 20px;
}

/* Responsive */
@media (max-width: 768px) {
  .receipt-card { padding: 20px; }
  .receipt-card h3 { font-size: 1.1rem; }
}

/* REMOVE FORM STYLING INSIDE PROFILE MODAL */
.modal-content form {
  background: none !important;
  padding: 0 !important;
  margin: 0 !important;
  border-radius: 0 !important;
}
```

<a id="source-file-152"></a>
### 152 public/assets/css/user/services.css

```css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body, html {
  height: 100%;
  width: 100%;
  color: #fff;
}
.background {
    background: url("/assets/images/user/images/cimage.png.png") 
                no-repeat center center / cover;
}


.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.6);
  z-index: 1;
}

header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: flex-end;
  align-items: center;
  padding: 30px 80px;
}

nav ul {
  list-style: none;
  display: flex;
  gap: 30px;
}

nav ul li a {
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  letter-spacing: 1px;
  transition: 0.3s;
}

nav ul li a:hover {
  color: #f1c40f;
}

main {
  position: relative;
  z-index: 2;
  height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  text-align: center;
  padding: 0 20px;
}

.info-box {
  background: rgba(255, 255, 255, 0.1);
  padding: 30px;
  border-radius: 10px;
  backdrop-filter: blur(5px);
  max-width: 500px;
  width: 100%;
  margin: 0 auto;
  text-align: center;
}

.info-box h1 {
  font-size: 36px;
  font-weight: 700;
  margin-bottom: 20px;
}

.info-box ul {
  list-style: none;
  text-align: left;
  padding-left: 20px;
}

.info-box ul li {
  font-size: 18px;
  margin-bottom: 12px;
}

.info-box a {
  color: #f1c40f;
  text-decoration: none;
}

.info-box a:hover {
  text-decoration: underline;
}

a{
  color: white;
  text-decoration: none;
}

.active{
  color: #ffd700;
}
```

<a id="source-file-153"></a>
### 153 public/assets/css/user/signup.css

```css
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body, html {
  height: 100%;
  width: 100%;
  color: #fff;
}

/* Background setup */
.background {
    background: url("/assets/images/user/images/cimage.png.png") 
                no-repeat center center / cover;
}

/* Dark overlay for readability */
.overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.6);
  z-index: 1;
}

/* Header */
header {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: flex-end;
  align-items: center;
  padding: 30px 80px;
}

nav ul {
  list-style: none;
  display: flex;
  gap: 30px;
}

nav ul li a {
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  letter-spacing: 1px;
  transition: 0.3s;
}

nav ul li a:hover,
nav ul li a.active {
  color: #f1c40f;
}

/* Main content */
main {
  position: relative;
  z-index: 2;
  height: calc(100vh - 100px);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  text-align: center;
  padding: 0 20px;
}

/* Logo and tagline */
.logo-signup {
  font-size: 32px;
  font-weight: 800;
  font-style: italic;
  line-height: 1.2;
  color: #fff;
  margin-bottom: 15px;
  text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
}

.tagline-signup {
  font-weight: 300;
  font-size: 18px;
  margin-bottom: 30px;
}

/* Signup box */
.signup-box {
  background: rgba(255,255,255,0.15);
  padding: 30px;
  border-radius: 15px;
  backdrop-filter: blur(7px);
  max-width: 400px;
  width: 100%;
  margin: 0 auto;

}

.signup-box h3 {
  margin-bottom: 15px;
  font-weight: 600;
  color: #fff;
}

.signup-box input {
  width: 100%;
  padding: 10px;
  margin: 8px 0;
  border: none;
  border-radius: 6px;
  outline: none;
  background-color: rgba(255,255,255,0.25);
  color: #fff;
}

.signup-box input::placeholder {
  color: #eee;
}

.signup-box button {
  width: 100%;
  padding: 10px;
  background-color: #f39c12;
  color: #fff;
  font-weight: 600;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}

.signup-box button {
  width: 100%;
  padding: 10px;
  background-color: rgba(255,255,255,0.7);
  color: #000;
  font-weight: 600;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: 0.3s;
}

.signup-box button:hover {
  background-color: #fff;
}
.modal {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.6);
    display: none;
    justify-content: center;
    align-items: center;
    z-index: 9999;
}

.modal-content {
    background: #fff;
    padding: 25px;
    border-radius: 10px;
    text-align: center;
    width: 300px;
}

.modal-content button {
    margin-top: 15px;
    padding: 8px 20px;
    cursor: pointer;
}
```

<a id="source-file-154"></a>
### 154 public/assets/css/user/vehicles.css

```css
/* === BASE STYLES (same as profile.css) === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  color: white;
  overflow: hidden;
  height: 100vh;
  position: relative;
}

.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 0;
  opacity: 0.3;
  filter: brightness(60%);
}

/* === MAIN CONTENT === */
.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  padding: 40px;
  position: relative; /* CRITICAL: Allows absolute positioning of the notification popup */
  overflow-y: auto;
}

header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

header h1 {
  font-size: 1.8rem;
  font-weight: 700;
}

header .icons img {
  width: 25px;
  margin-left: 20px;
  cursor: pointer;
  transition: transform 0.3s ease, filter 0.3s ease;
  filter: brightness(0) invert(1);
}

header .icons img:hover {
  transform: scale(1.1);
  filter: brightness(1.5) invert(1) drop-shadow(0 0 5px #ffd700);
}

/* === VEHICLE GRID === */
.vehicles-grid {
  margin-top: 40px;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 30px;
  justify-items: center;
}

.vehicle-card {
  background: rgba(77, 77, 77, 0.4);
  border-radius: 20px;
  backdrop-filter: blur(3px);
  text-align: center;
  padding: 20px;
  width: 270px;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  position: relative;
}

.vehicle-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 0 15px rgba(255, 215, 0, 0.3);
}

.vehicle-card img {
  width: 100%;
  border-radius: 12px;
  margin-bottom: 10px;
}

/* === BLURRED FOR UNAVAILABLE === */
.vehicle-card.unavailable img.blurred {
  filter: blur(6px) brightness(0.6);
}

.vehicle-card h2 {
  font-weight: 600;
  font-size: 1.1rem;
  margin: 10px 0 5px;
}

.price {
  color: #a892ff;
  font-weight: 700;
  font-size: 1rem;
}

.price span {
  font-weight: 400;
  font-size: 0.8rem;
  color: #ccc;
}

/* === BUTTONS === */
.view-btn,
.unavailable-btn {
  margin-top: 15px;
  width: 100%;
  padding: 10px 0;
  border: none;
  border-radius: 8px;
  font-weight: 700;
  cursor: pointer;
  transition: 0.3s ease;
}

.view-btn {
  background: #fff;
  color: #000;
}

.view-btn:hover {
  background: #ffd700;
  color: #000;
  transform: scale(1.05);
}

.unavailable-btn {
  background: #fff;
  color: red;
  cursor: not-allowed;
}



/* === CAR DETAILS POPUP === */
.car-details-popup {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0,0,0,0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.car-details-container {
  background: #1a1a1a;
  border-radius: 15px;
  padding: 25px;
  max-width: 500px;
  width: 90%;
  max-height: 90%;
  overflow-y: auto;
  position: relative;
  color: white;
  text-align: center;
}

.car-details-container img {
  width: 100%;
  border-radius: 12px;
  margin-bottom: 10px;
}

.car-details-container h2 {
  font-size: 1.5rem;
  margin-bottom: 5px;
}

.car-details-container .price {
  color: #a892ff;
  font-weight: 700;
  margin-bottom: 15px;
}

.car-details-container ul {
  list-style: disc;
  margin-left: 20px;
  margin-bottom: 20px;
  text-align: left;
}

.car-buttons {
  display: flex;
  justify-content: space-between;
  gap: 10px;
  margin-top: 15px;
}

.car-buttons button {
  flex: 1;
  padding: 10px 0;
  border: none;
  border-radius: 8px;
  font-weight: 700;
  cursor: pointer;
  transition: 0.3s;
}


.car-buttons button:hover {
  transform: scale(1.05);
}

.close-btn {
  position: absolute;
  top: 15px;
  right: 15px;
  cursor: pointer;
  font-size: 1.5rem;
  font-weight: bold;
  color: white;
}
/* ===== PROFILE LOGOUT MODAL ===== */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 15px 10px;
  border-radius: 12px;
  width: 350px;
  text-align: left;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}


.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 550;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}

.customer-form-grid {
  display: grid;
  grid-template-columns: 150px 1fr;
  gap: 10px 15px;
  align-items: center;
}

/* Input fields */
.customer-form-grid input {
  width: 100%;
  padding: 8px;
  border-radius: 5px;
  border: none;
}

/* Buttons row */
.modal-buttons {
  margin-top: 20px;
  display: flex;
  justify-content: center;
  gap: 20px;
}
.modal-content {
  position: relative;
}
.edit-profile-btn {
  position: absolute;
  top: 15px;
  right: 15px;
}
/* === PROFILE MODAL BUTTONS - HORIZONTAL ALIGNMENT === */
.modal-buttons {
    display: flex;
    flex-direction: row;        /* ⬅ makes them horizontal */
    justify-content: space-between;
    align-items: center;
    gap: 12px;
}

.modal-buttons > * {
    flex: 1;                    /* ⬅ equal width buttons */
}

/* Keep gold color */
.modal-buttons .btn {
    background-color: #ffd700;
    color: #000;
}

/* Logout stays red */
.modal-buttons .danger {
    background-color: #e74c3c;
    color: #fff;
}

/* Cancel style */
.modal-buttons .cancelBtn {
    background-color: #ddd;
    color: #333;
}
/* === MAKE LOGOUT BUTTON UNIFORM === */
.modal-buttons {
    display: flex;
    align-items: stretch; /* forces same height */
    gap: 12px;
}

.modal-buttons > * {
    flex: 1; /* equal width for button AND form */
}

/* Force form to behave like a button container */
.modal-buttons form {
    display: flex;
}

/* Force ALL buttons to be identical in size */
.modal-buttons button,
.modal-buttons .btn {
    width: 100%;
    height: 42px;                 /* 🔥 uniform height */
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 8px;
    font-weight: 600;
    border: none;
    cursor: pointer;
}

/* Colors */
.modal-buttons .btn {
    background-color: #ffd700;
    color: #000;
}

.modal-buttons .danger {
    background-color: #e74c3c;
    color: #fff;
}

.modal-buttons .cancelBtn {
    background-color: #ddd;
    color: #333;
}
```

<a id="source-file-155"></a>
### 155 public/assets/css/vehicles.css

```css
/* === RESET & BASE === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

body {
  background-color: #0e0e0e;
  color: white;
  min-height: 100vh;
  overflow-y: auto;
  position: relative;
}

/* === BACKGROUND === */
.background {
  background: url("../images/blackcar.png.png") center/cover no-repeat;
  position: absolute;
  inset: 0;
  opacity: 0.3;
  filter: brightness(50%);
  z-index: 0;
}

/* === MAIN LAYOUT === */
.menu-container {
  display: flex;
  min-height: 100vh;
  position: relative;
  z-index: 1;
}


/* === CONTENT SECTION === */
.content-section {
  margin-top: 40px;
  background: rgba(0, 0, 0, 0.6);
  border-radius: 15px;
  padding: 40px;
  backdrop-filter: blur(3px);
}

/* === SEARCH BAR === */
.search-bar {
  display: 20%;
  align-items: center;
  gap: 10px;
  margin-bottom: 20px;
}

.search-bar input {
  flex: 1;
  padding: 8px 15px;
  border-radius: 6px;
  border: none;
  outline: none;
  font-size: 0.9rem;
  background: rgba(255, 255, 255, 0.1);
  color: white;
}


/* === TABLE === */
table {
  width: 100%;
  border-collapse: collapse;
  background: rgba(255, 255, 255, 0.08);
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 25px;
}

thead {
  background: rgba(255, 255, 255, 0.15);
}

th, td {
  text-align: left;
  padding: 12px 18px;
  font-size: 0.95rem;
}

th {
  font-weight: 600;
  letter-spacing: 0.5px;
}

tbody tr {
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  transition: background 0.3s;
}

tbody tr:hover {
  background: rgba(255, 255, 255, 0.1);
}

/* === ACTION BUTTONS === */
.action-buttons {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
}

.action-buttons button {
  background: #fff;
  color: #000;
  border: none;
  padding: 8px 20px;
  font-weight: 600;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-buttons button:hover {
  background: #ffd700;
  color: #000;
  box-shadow: 0 0 10px #ffd700;
}
a{
  color: white;
  text-decoration: none;
}

.active{
  color:#ffd700;
}
/* === MODALS === */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.8);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  padding: 30px;
  border-radius: 10px;
  width: 400px;
  color:white;
  box-shadow: 0 0 15px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 350px;
  text-align: center;
}

.modal-content h2, .modal-content h3 {
  margin-bottom: 20px;
  color: #ffd700;
  text-align: center;
}

.modal-content label {
  display: block;
  margin-top: 10px;
  font-size: 0.9rem;
}

.modal-content input, 
.modal-content select {
  width: 100%;
  padding: 8px;
  margin-top: 5px;
  border-radius: 5px;
  border: none;
  background: rgba(255, 255, 255, 0.712);
  color: black;
  outline: none;
}

.modal-buttons {
  display: flex;
  justify-content: space-between;
  margin-top: 25px;
}

.modal-buttons button {
  flex: 1;
  margin: 0 5px;
  background: #ffd700;
  border: none;
  padding: 10px;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 600;
  color: black;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}
/* === SELECTED ROW HIGHLIGHT === */
#vehicleTable tbody tr.selected {
  outline: 1px solid #ffd700;
  background: rgba(255, 215, 0, 0.1);
}
/* === MODAL BASE STYLES === */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 350px;
  text-align: center;
}

.modal-content h2, .modal-content h3 {
  margin-bottom: 20px;
  text-align: center;
}

.modal-content label {
  display: block;
  margin-top: 10px;
  font-weight: 600;
}

.modal-content input, 
.modal-content select {
  width: 100%;
  padding: 8px 10px;
  margin-top: 5px;
  border-radius: 6px;
  border: none;
  background: rgba(255, 255, 255, 0.712);
  color: black;
  outline: none;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}
/* ===== PROFILE LOGOUT MODAL ===== */
.modal {
  display: none;
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.7);
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: #111;
  color: white;
  padding: 25px 35px;
  border-radius: 12px;
  width: 400px;
  max-width: 90%;
  text-align: center;
  box-shadow: 0 0 20px rgba(255, 215, 0, 0.3);
}

.modal-content.small {
  width: 320px;
}

.modal-buttons {
  display: flex;
  justify-content: center;
  gap: 15px;
  margin-top: 20px;
}

.modal-buttons button {
  background: #ffd700;
  color: black;
  font-weight: 600;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.modal-buttons button:hover {
  background: white;
}

.customer-form-grid {
  display: grid;
  grid-template-columns: 150px 1fr;
  gap: 10px 15px;
  align-items: center;
}

/* Input fields */
.customer-form-grid input {
  width: 100%;
  padding: 8px;
  border-radius: 5px;
  border: none;
}

/* Buttons row */
.modal-buttons {
  margin-top: 20px;
  display: flex;
  justify-content: center;
  gap: 20px;
}
#logoutModal h3 {
    color: #ffffff;
}
```

<a id="source-file-156"></a>
### 156 public/assets/js/login.js

```javascript

```

<a id="source-file-157"></a>
### 157 public/assets/js/sidebar.js

```javascript
// === PROFILE INFO MODAL LOGIC ===
const profileInfoPopup = document.getElementById('profileInfoPopup');
const closeProfileInfo = document.getElementById('closeProfileInfo');
const logoutBtn = document.getElementById('logoutBtn');

// When clicking the profile icon (top right)
document.querySelector('img[alt="Profile"]').addEventListener('click', (e) => {
  e.stopPropagation();
  loadProfileInfo();
  loadTransactionHistory();
  profileInfoPopup.style.display = 'flex';
});

// Close the popup
closeProfileInfo.addEventListener('click', () => {
  profileInfoPopup.style.display = 'none';
});
window.addEventListener('click', (e) => {
  if (e.target === profileInfoPopup) profileInfoPopup.style.display = 'none';
});
```

<a id="source-file-158"></a>
### 158 public/assets/js/user/dashboard.js

```javascript
// Wait until the document is fully loaded
document.addEventListener("DOMContentLoaded", () => {
  const menuItems = document.querySelectorAll(".sidebar ul li");

  menuItems.forEach(item => {
    item.addEventListener("click", () => {
      const text = item.textContent.trim().toLowerCase();

      // Remove active class from all
      menuItems.forEach(li => li.classList.remove("active"));
      item.classList.add("active");

      // Navigate based on clicked item
      switch (text) {
        case "dashboard":
          window.location.href = "dashboard.html";
          break;
        case "profile":
          window.location.href = "profile.html";
          break;
        case "vehicles":
          window.location.href = "vehicles.html"; // (optional future page)
          break;
        case "receipts":
          window.location.href = "receipts.html"; // (optional future page)
          break;
        default:
          console.log("No linked page for:", text);
      }
    });
  });
});

```

<a id="source-file-159"></a>
### 159 public/assets/js/user/login.js

```javascript
// js/login.js

document.addEventListener("DOMContentLoaded", () => {
  const loginForm = document.querySelector(".login-box form");

  loginForm.addEventListener("submit", (event) => {
    event.preventDefault(); // Stop default form submission

    // Get the form values
    const email = loginForm.querySelector('input[type="email"]').value.trim();
    const password = loginForm.querySelector('input[type="password"]').value;

    // Simple validation check
    if (email === "" || password === "") {
      alert("Please enter both email and password.");
      return;
    }

    // ✅ Check against registered users in localStorage
    const users = JSON.parse(localStorage.getItem("users")) || [];
    const user = users.find(u => u.email === email && u.password === password);

    if (user) {
      alert(`Welcome back, ${user.name}!`);
      window.location.href = "dashboard.html"; // Redirect to your dashboard
    } else {
      alert("Invalid email or password. Please try again.");
    }
  });

  // Optional: handle "Sign up" link if you add one
  const signupLink = document.getElementById("signupLink");
  if (signupLink) {
    signupLink.addEventListener("click", (event) => {
      event.preventDefault();
      window.location.href = "signup.html";
    });
  }
});
```

<a id="source-file-160"></a>
### 160 public/index.php

```php
<?php

use Illuminate\Foundation\Application;
use Illuminate\Http\Request;

define('LARAVEL_START', microtime(true));

// Determine if the application is in maintenance mode...
if (file_exists($maintenance = __DIR__.'/../storage/framework/maintenance.php')) {
    require $maintenance;
}

// Register the Composer autoloader...
require __DIR__.'/../vendor/autoload.php';

// Bootstrap Laravel and handle the request...
/** @var Application $app */
$app = require_once __DIR__.'/../bootstrap/app.php';

$app->handleRequest(Request::capture());
```

## Android customer app

<a id="source-file-161"></a>
### 161 android-user/index.html

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
    <meta name="theme-color" content="#142238" />
    <title>Drivora</title>
  </head>
  <body>
    <div id="app"></div>
    <script type="module" src="../resources/js/user-mobile-main.js"></script>
  </body>
</html>
```

<a id="source-file-162"></a>
### 162 android/app/build.gradle

```groovy
apply plugin: 'com.android.application'

android {
    namespace = "com.carrent.customer"
    compileSdk = rootProject.ext.compileSdkVersion
    defaultConfig {
        applicationId "com.carrent.customer"
        minSdkVersion rootProject.ext.minSdkVersion
        targetSdkVersion rootProject.ext.targetSdkVersion
        versionCode 5
        versionName "1.4"
        testInstrumentationRunner "androidx.test.runner.AndroidJUnitRunner"
        aaptOptions {
             // Files and dirs to omit from the packaged assets dir, modified to accommodate modern web apps.
             // Default: https://android.googlesource.com/platform/frameworks/base/+/282e181b58cf72b6ca770dc7ca5f91f135444502/tools/aapt/AaptAssets.cpp#61
            ignoreAssetsPattern = '!.svn:!.git:!.ds_store:!*.scc:.*:!CVS:!thumbs.db:!picasa.ini:!*~'
        }
    }
    buildTypes {
        release {
            minifyEnabled false
            proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
        }
    }
}

repositories {
    flatDir{
        dirs '../capacitor-cordova-android-plugins/src/main/libs', 'libs'
    }
}

dependencies {
    implementation fileTree(include: ['*.jar'], dir: 'libs')
    implementation "androidx.appcompat:appcompat:$androidxAppCompatVersion"
    implementation "androidx.coordinatorlayout:coordinatorlayout:$androidxCoordinatorLayoutVersion"
    implementation "androidx.core:core-splashscreen:$coreSplashScreenVersion"
    implementation project(':capacitor-android')
    testImplementation "junit:junit:$junitVersion"
    androidTestImplementation "androidx.test.ext:junit:$androidxJunitVersion"
    androidTestImplementation "androidx.test.espresso:espresso-core:$androidxEspressoCoreVersion"
    implementation project(':capacitor-cordova-android-plugins')
}

apply from: 'capacitor.build.gradle'

try {
    def servicesJSON = file('google-services.json')
    if (servicesJSON.text) {
        apply plugin: 'com.google.gms.google-services'
    }
} catch(Exception e) {
    logger.info("google-services.json not found, google-services plugin not applied. Push Notifications won't work")
}
```

<a id="source-file-163"></a>
### 163 android/app/src/androidTest/java/com/getcapacitor/myapp/ExampleInstrumentedTest.java

```java
package com.getcapacitor.myapp;

import static org.junit.Assert.*;

import android.content.Context;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import androidx.test.platform.app.InstrumentationRegistry;
import org.junit.Test;
import org.junit.runner.RunWith;

/**
 * Instrumented test, which will execute on an Android device.
 *
 * @see <a href="http://d.android.com/tools/testing">Testing documentation</a>
 */
@RunWith(AndroidJUnit4.class)
public class ExampleInstrumentedTest {

    @Test
    public void useAppContext() throws Exception {
        // Context of the app under test.
        Context appContext = InstrumentationRegistry.getInstrumentation().getTargetContext();

        assertEquals("com.getcapacitor.app", appContext.getPackageName());
    }
}
```

<a id="source-file-164"></a>
### 164 android/app/src/main/AndroidManifest.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <application
        android:allowBackup="true"
        android:icon="@mipmap/ic_launcher"
        android:label="@string/app_name"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:supportsRtl="true"
        android:theme="@style/AppTheme">

        <activity
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|locale|smallestScreenSize|screenLayout|uiMode|navigation|density"
            android:name=".MainActivity"
            android:label="@string/title_activity_main"
            android:theme="@style/AppTheme.NoActionBarLaunch"
            android:launchMode="singleTask"
            android:exported="true">

            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>

        </activity>

        <provider
            android:name="androidx.core.content.FileProvider"
            android:authorities="${applicationId}.fileprovider"
            android:exported="false"
            android:grantUriPermissions="true">
            <meta-data
                android:name="android.support.FILE_PROVIDER_PATHS"
                android:resource="@xml/file_paths"></meta-data>
        </provider>
    </application>

    <!-- Permissions -->

    <uses-permission android:name="android.permission.INTERNET" />
</manifest>
```

<a id="source-file-165"></a>
### 165 android/app/src/main/java/com/carrent/customer/MainActivity.java

```java
package com.carrent.customer;

import com.getcapacitor.BridgeActivity;

public class MainActivity extends BridgeActivity {}
```

<a id="source-file-166"></a>
### 166 android/app/src/main/res/drawable-v24/ic_launcher_foreground.xml

```xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:aapt="http://schemas.android.com/aapt"
    android:width="108dp"
    android:height="108dp"
    android:viewportHeight="108"
    android:viewportWidth="108">
    <path
        android:fillType="evenOdd"
        android:pathData="M32,64C32,64 38.39,52.99 44.13,50.95C51.37,48.37 70.14,49.57 70.14,49.57L108.26,87.69L108,109.01L75.97,107.97L32,64Z"
        android:strokeColor="#00000000"
        android:strokeWidth="1">
        <aapt:attr name="android:fillColor">
            <gradient
                android:endX="78.5885"
                android:endY="90.9159"
                android:startX="48.7653"
                android:startY="61.0927"
                android:type="linear">
                <item
                    android:color="#44000000"
                    android:offset="0.0" />
                <item
                    android:color="#00000000"
                    android:offset="1.0" />
            </gradient>
        </aapt:attr>
    </path>
    <path
        android:fillColor="#FFFFFF"
        android:fillType="nonZero"
        android:pathData="M66.94,46.02L66.94,46.02C72.44,50.07 76,56.61 76,64L32,64C32,56.61 35.56,50.11 40.98,46.06L36.18,41.19C35.45,40.45 35.45,39.3 36.18,38.56C36.91,37.81 38.05,37.81 38.78,38.56L44.25,44.05C47.18,42.57 50.48,41.71 54,41.71C57.48,41.71 60.78,42.57 63.68,44.05L69.11,38.56C69.84,37.81 70.98,37.81 71.71,38.56C72.44,39.3 72.44,40.45 71.71,41.19L66.94,46.02ZM62.94,56.92C64.08,56.92 65,56.01 65,54.88C65,53.76 64.08,52.85 62.94,52.85C61.8,52.85 60.88,53.76 60.88,54.88C60.88,56.01 61.8,56.92 62.94,56.92ZM45.06,56.92C46.2,56.92 47.13,56.01 47.13,54.88C47.13,53.76 46.2,52.85 45.06,52.85C43.92,52.85 43,53.76 43,54.88C43,56.01 43.92,56.92 45.06,56.92Z"
        android:strokeColor="#00000000"
        android:strokeWidth="1" />
</vector>
```

<a id="source-file-167"></a>
### 167 android/app/src/main/res/drawable/ic_launcher_background.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportHeight="108"
    android:viewportWidth="108">
    <path
        android:fillColor="#26A69A"
        android:pathData="M0,0h108v108h-108z" />
    <path
        android:fillColor="#00000000"
        android:pathData="M9,0L9,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M19,0L19,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M29,0L29,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M39,0L39,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M49,0L49,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M59,0L59,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M69,0L69,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M79,0L79,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M89,0L89,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M99,0L99,108"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,9L108,9"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,19L108,19"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,29L108,29"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,39L108,39"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,49L108,49"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,59L108,59"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,69L108,69"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,79L108,79"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,89L108,89"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M0,99L108,99"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M19,29L89,29"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M19,39L89,39"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M19,49L89,49"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M19,59L89,59"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M19,69L89,69"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M19,79L89,79"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M29,19L29,89"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M39,19L39,89"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M49,19L49,89"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M59,19L59,89"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M69,19L69,89"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
    <path
        android:fillColor="#00000000"
        android:pathData="M79,19L79,89"
        android:strokeColor="#33FFFFFF"
        android:strokeWidth="0.8" />
</vector>
```

<a id="source-file-168"></a>
### 168 android/app/src/main/res/layout/activity_main.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<androidx.coordinatorlayout.widget.CoordinatorLayout xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    xmlns:tools="http://schemas.android.com/tools"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    tools:context=".MainActivity">

    <WebView
        android:layout_width="match_parent"
        android:layout_height="match_parent" />
</androidx.coordinatorlayout.widget.CoordinatorLayout>
```

<a id="source-file-169"></a>
### 169 android/app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>
</adaptive-icon>
```

<a id="source-file-170"></a>
### 170 android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>
</adaptive-icon>
```

<a id="source-file-171"></a>
### 171 android/app/src/main/res/values/ic_launcher_background.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#FFFFFF</color>
</resources>
```

<a id="source-file-172"></a>
### 172 android/app/src/main/res/values/strings.xml

```xml
<?xml version='1.0' encoding='utf-8'?>
<resources>
    <string name="app_name">Drivora</string>
    <string name="title_activity_main">Drivora</string>
    <string name="package_name">com.carrent.customer</string>
    <string name="custom_url_scheme">com.carrent.customer</string>
</resources>
```

<a id="source-file-173"></a>
### 173 android/app/src/main/res/values/styles.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>

    <!-- Base application theme. -->
    <style name="AppTheme" parent="Theme.AppCompat.Light.DarkActionBar">
        <!-- Customize your theme here. -->
        <item name="colorPrimary">@color/colorPrimary</item>
        <item name="colorPrimaryDark">@color/colorPrimaryDark</item>
        <item name="colorAccent">@color/colorAccent</item>
    </style>

    <style name="AppTheme.NoActionBar" parent="Theme.AppCompat.DayNight.NoActionBar">
        <item name="windowActionBar">false</item>
        <item name="windowNoTitle">true</item>
        <item name="android:background">@null</item>
    </style>


    <style name="AppTheme.NoActionBarLaunch" parent="Theme.SplashScreen">
        <item name="android:background">@drawable/splash</item>
    </style>
</resources>
```

<a id="source-file-174"></a>
### 174 android/app/src/main/res/xml/config.xml

```xml
<?xml version='1.0' encoding='utf-8'?>
<widget version="1.0.0" xmlns="http://www.w3.org/ns/widgets" xmlns:cdv="http://cordova.apache.org/ns/1.0">
  <access origin="*" />
  
  
</widget>
```

<a id="source-file-175"></a>
### 175 android/app/src/main/res/xml/file_paths.xml

```xml
<?xml version="1.0" encoding="utf-8"?>
<paths xmlns:android="http://schemas.android.com/apk/res/android">
    <external-path name="my_images" path="." />
    <cache-path name="my_cache_images" path="." />
</paths>
```

<a id="source-file-176"></a>
### 176 android/app/src/test/java/com/getcapacitor/myapp/ExampleUnitTest.java

```java
package com.getcapacitor.myapp;

import static org.junit.Assert.*;

import org.junit.Test;

/**
 * Example local unit test, which will execute on the development machine (host).
 *
 * @see <a href="http://d.android.com/tools/testing">Testing documentation</a>
 */
public class ExampleUnitTest {

    @Test
    public void addition_isCorrect() throws Exception {
        assertEquals(4, 2 + 2);
    }
}
```

<a id="source-file-177"></a>
### 177 android/build.gradle

```groovy
// Top-level build file where you can add configuration options common to all sub-projects/modules.

buildscript {
    
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:8.13.0'
        classpath 'com.google.gms:google-services:4.4.4'

        // NOTE: Do not place your application dependencies here; they belong
        // in the individual module build.gradle files
    }
}

apply from: "variables.gradle"

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

task clean(type: Delete) {
    delete rootProject.buildDir
}
```

<a id="source-file-178"></a>
### 178 android/gradle.properties

```properties
# Project-wide Gradle settings.

# IDE (e.g. Android Studio) users:
# Gradle settings configured through the IDE *will override*
# any settings specified in this file.

# For more details on how to configure your build environment visit
# http://www.gradle.org/docs/current/userguide/build_environment.html

# Specifies the JVM arguments used for the daemon process.
# The setting is particularly useful for tweaking memory settings.
org.gradle.jvmargs=-Xmx1536m

# When configured, Gradle will run in incubating parallel mode.
# This option should only be used with decoupled projects. More details, visit
# http://www.gradle.org/docs/current/userguide/multi_project_builds.html#sec:decoupled_projects
# org.gradle.parallel=true

# AndroidX package structure to make it clearer which packages are bundled with the
# Android operating system, and which are packaged with your app's APK
# https://developer.android.com/topic/libraries/support-library/androidx-rn
android.useAndroidX=true
```

<a id="source-file-179"></a>
### 179 android/gradle/wrapper/gradle-wrapper.properties

```properties
distributionBase=GRADLE_USER_HOME
distributionPath=wrapper/dists
distributionUrl=https\://services.gradle.org/distributions/gradle-8.14.3-all.zip
networkTimeout=10000
validateDistributionUrl=true
zipStoreBase=GRADLE_USER_HOME
zipStorePath=wrapper/dists
```

<a id="source-file-180"></a>
### 180 android/settings.gradle

```groovy
include ':app'
include ':capacitor-cordova-android-plugins'
project(':capacitor-cordova-android-plugins').projectDir = new File('./capacitor-cordova-android-plugins/')

apply from: 'capacitor.settings.gradle'
```

## Tests

<a id="source-file-181"></a>
### 181 tests/Feature/ExampleTest.php

```php
<?php

namespace Tests\Feature;

// use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ExampleTest extends TestCase
{
    /**
     * A basic test example.
     */
    public function test_the_application_returns_a_successful_response(): void
    {
        $response = $this->get('/');

        $response->assertStatus(200);
    }
}
```

<a id="source-file-182"></a>
### 182 tests/TestCase.php

```php
<?php

namespace Tests;

use Illuminate\Foundation\Testing\TestCase as BaseTestCase;

abstract class TestCase extends BaseTestCase
{
    //
}
```

<a id="source-file-183"></a>
### 183 tests/Unit/ExampleTest.php

```php
<?php

namespace Tests\Unit;

use PHPUnit\Framework\TestCase;

class ExampleTest extends TestCase
{
    /**
     * A basic test example.
     */
    public function test_that_true_is_true(): void
    {
        $this->assertTrue(true);
    }
}
```
