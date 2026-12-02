param([switch]$UseWord)

$ErrorActionPreference = 'Stop'
$source = 'C:\Users\Admin\Downloads\MobilityHub SaaS_ A Smart Cloud Platform for Car Rental and Transport Operations  (2).docx'
$output = 'C:\Users\Admin\CarRent\MobilityHub SaaS - Updated System Documentation.docx'

$updates = @(
    [pscustomobject]@{Index=16; Expected='In summary, the Car Rental Management System'; Text="The implemented system provides customers with account registration that requires acceptance of the Terms and Conditions, vehicle browsing, a calendar showing booked and maintenance dates, booking requests with payment-proof uploads, current booking status, optional senior or PWD discount requests, and QR verification at pickup and return. The admin side supports vehicle and customer records, maintenance schedules, booking review and conflict resolution, discount checks, QR scans, and a dashboard with fleet and booking-status charts. These functions organize the rental workflow and records for customers and staff."}
    [pscustomobject]@{Index=40; Expected='This study focuses on the development of a Vehicle Rental Management System'; Text="The implemented Vehicle Rental Management System provides separate customer and administrator interfaces. Customers can register after accepting the Terms and Conditions, browse vehicles and daily rates, check booked and scheduled-maintenance dates, submit a booking request with pickup date and time and payment proof, request an optional senior or PWD discount, review booking status, and present a booking QR code for pickup and return. Administrators can manage vehicle and customer records, set vehicle status and maintenance dates, review and decide booking requests, resolve maintenance conflicts by rescheduling, assigning another available car, or cancelling after contacting the customer, verify discounts and QR handovers, and monitor dashboard summaries. A customer-only Android application is also available. The system does not process payments or send automatic customer notifications."}
    [pscustomobject]@{Index=42; Expected='The system can manage admin account.'; Text="The system supports customer registration with required Terms and Conditions acceptance, plus administrator login and logout."}
    [pscustomobject]@{Index=43; Expected='The system can show Analytic reports.'; Text="The customer landing page presents an overview of the system, About Us, Services, and Contact sections."}
    [pscustomobject]@{Index=44; Expected="The system identifies the vehicle's availability."; Text="Customers can browse vehicle details and daily rates and check availability in a calendar."}
    [pscustomobject]@{Index=45; Expected='The system can manage rental rates.'; Text="The calendar marks booked and maintenance dates as unavailable for new bookings."}
    [pscustomobject]@{Index=46; Expected='The system can manage customer information.'; Text="Customers can submit pickup date and time, payment proof, and optional senior or PWD discount requests."}
    [pscustomobject]@{Index=47; Expected='The system can monitor vehicle inventory.'; Text="Administrators can manage vehicle records, daily rates, and Available, Rented, or Under Maintenance status."}
    [pscustomobject]@{Index=48; Expected='The system can manage vehicles, owner, and brand'; Text="Administrators can schedule maintenance and review, approve, deny, reschedule, reassign, or cancel affected booking requests."}
    [pscustomobject]@{Index=49; Expected='The system can trace the location of rented vehicles'; Text="The admin side includes customer records, dashboard status charts, discount checks, and QR pickup and return verification."}
    [pscustomobject]@{Index=51; Expected='The system can'; Text="The system does not process payments online; customers upload proof of payment for administrator review."}
    [pscustomobject]@{Index=52; Expected='The system can'; Text="The system does not provide live GPS tracking or automatic SMS, email, or push notifications. Staff contact customers directly about maintenance changes, and conflict resolution is limited to bookings awaiting pickup."}
    [pscustomobject]@{Index=53; Expected='The system cannot automatically send SMS or email notifications'; Text="A booking request records pickup date and time but not a return date. Dashboard charts summarize activity rather than exporting detailed reports, and the Android application is for customers only."}
    [pscustomobject]@{Index=73; Expected='This chapter discusses the technical background of the proposed'; Text="This chapter describes the implemented 4K’s Car Rental Management System. It supports account access, vehicle and customer records, date-based availability, booking review, and pickup and return tracking through a shared application database. The User Side provides customer-facing booking functions, while the Admin Side provides tools for vehicle schedules and rental operations."}
    [pscustomobject]@{Index=74; Expected='The proposed system will be divided into two main sides'; Text="The system has two role-specific interfaces: a customer User Side and an Admin Side for authorized staff. A customer-only Android application provides access to the User Side; administrators use the web-based Admin Side."}
    [pscustomobject]@{Index=75; Expected='The system may use common web development technologies'; Text="The system uses Laravel and PHP for server-side processing and authenticated API routes, Vue.js and JavaScript for interactive interfaces, and HTML and CSS for page structure and styling. Vite builds the web assets, and Capacitor packages the customer interface for Android. Application records are stored in a relational database."}
    [pscustomobject]@{Index=76; Expected='The Admin Side will allow authorized personnel'; Text="The Admin Side allows authorized staff to review dashboard summaries, manage vehicles and customer records, update vehicle rates and status, schedule maintenance, review proof of payment, approve or deny requests, resolve eligible maintenance conflicts, verify discount claims, and scan booking QR codes at pickup and return. An admin logout control is available in the navigation bar."}
    [pscustomobject]@{Index=77; Expected='The User Side will allow customers'; Text="The User Side lets customers register and sign in, read and accept the Terms and Conditions, browse vehicle details and rates, check booked and maintenance dates, submit booking requests with pickup time and payment proof, request an optional discount, and view booking status and QR details. The login landing page also includes system overview, About Us, Services, and Contact sections."}
    [pscustomobject]@{Index=78; Expected='The system will also include a database'; Text="The database stores customer account and profile details, acceptance of the Terms and Conditions, vehicle information and rates, maintenance dates, booking requests, payment-proof file references, discount status, and pickup or return verification timestamps. These records support the functions shared by the User Side and Admin Side."}
    [pscustomobject]@{Index=79; Expected='Although the proposed system will improve the rental process'; Text="The system does not include live vehicle location tracking, an online payment gateway, automatic SMS or email notifications, or detailed report exports. It records a pickup date and time but not a return date. The Android application serves customers only; administrators use the web interface. Staff must contact customers directly when a maintenance conflict requires an agreed booking change."}
    [pscustomobject]@{Index=83; Expected='The Input section consists of the information provided'; Text="The Input section includes customer account details and Terms and Conditions acceptance, vehicle availability requests, pickup date and time, optional discount requests, and uploaded payment proof. Administrator inputs include vehicle records and rates, vehicle status, maintenance dates, booking decisions, discount verification, and QR scans for pickup and return."}
    [pscustomobject]@{Index=84; Expected='The Process section represents the core functions'; Text="The Process section represents account validation, vehicle and customer record management, calendar-based availability checks, booking submission, and administrator review. The system prevents new requests for booked or maintenance dates. Administrators can approve or deny requests, resolve eligible maintenance conflicts by rescheduling or assigning another available car, verify discount claims, and record pickup or return after scanning the booking QR code."}
    [pscustomobject]@{Index=85; Expected='The Database acts as the storage component'; Text="The Database stores customer and vehicle records, daily rates and status, maintenance schedules, booking dates and decisions, payment-proof references, discount review results, and QR pickup or return timestamps. It supports the User Side and Admin Side functions described in this framework."}
    [pscustomobject]@{Index=86; Expected='The Output section presents the results'; Text="The Output section includes vehicle and rate information, calendar availability, booking records and status, payment-proof records, discount decisions, pickup and return verification, customer records, and dashboard summaries with fleet and booking-status charts. It does not include vehicle location data or detailed report exports."}
    [pscustomobject]@{Index=87; Expected='Lastly, the Evaluation section measures'; Text="The Evaluation section measures functionality, usability, reliability, security, performance, record accuracy, availability checks, and user satisfaction. Evaluation does not include live location tracking, because that feature is not part of the implemented system."}
    [pscustomobject]@{Index=103; Expected='Admin login and account management'; Text="Customer registration and login with Terms and Conditions acceptance"}
    [pscustomobject]@{Index=104; Expected='Customer information management'; Text="Administrator authentication and logout"}
    [pscustomobject]@{Index=105; Expected='Vehicle information management'; Text="Vehicle and customer record management"}
    [pscustomobject]@{Index=106; Expected='Rental transaction processing'; Text="Vehicle daily-rate and status management, including Under Maintenance"}
    [pscustomobject]@{Index=107; Expected='Vehicle availability monitoring'; Text="Availability calendars that mark booked and maintenance dates"}
    [pscustomobject]@{Index=108; Expected='Rental rate management'; Text="Booking requests with pickup date and time and payment-proof upload"}
    [pscustomobject]@{Index=109; Expected='Report generation and analytics'; Text="Booking approval or denial and maintenance-conflict resolution"}
    [pscustomobject]@{Index=110; Expected='Inventory monitoring'; Text="Optional discount review, pickup and return QR verification, and dashboard summaries"}
    [pscustomobject]@{Index=112; Expected='User-friendly interface'; Text="Consistent white-and-blue interface with light and dark themes"}
    [pscustomobject]@{Index=113; Expected='Fast transaction processing'; Text="Responsive customer web and Android interfaces, with admin access on the web"}
    [pscustomobject]@{Index=114; Expected='Accurate record keeping'; Text="Protected customer and administrator access to role-specific functions"}
    [pscustomobject]@{Index=115; Expected='Secure storage of information'; Text="Clear availability states and server-side validation of booking dates"}
    [pscustomobject]@{Index=116; Expected='Reliable system performance'; Text="Understandable navigation, forms, and booking-status feedback"}
    [pscustomobject]@{Index=121; Expected='Figure 2 shows the login page'; Text="Figure 2 shows the customer login page and landing experience. Alongside account sign-in, the page presents a system overview, About Us, Services, and Contact sections, with a light and dark theme toggle."}
    [pscustomobject]@{Index=123; Expected='Figure 3 presents the user signup page'; Text="Figure 3 presents the customer signup page. In addition to personal and account details, the form requires users to check their agreement to the clickable Terms and Conditions before the server accepts account creation."}
    [pscustomobject]@{Index=125; Expected='Figure 4 shows the vehicles page'; Text="Figure 4 shows the customer vehicle page, where users can review vehicle details and daily rates. The booking form includes an availability calendar that marks booked and maintenance dates, pickup time, payment-proof upload, and an optional senior or PWD discount request."}
    [pscustomobject]@{Index=127; Expected='Figure 5 presents the receipts page'; Text="Figure 5 presents the customer bookings and receipts page. It displays booking details and current approval status, payment-proof information, optional discount status, and the booking QR code used for pickup and return verification."}
    [pscustomobject]@{Index=132; Expected='Figure 7 presents the admin dashboard page'; Text="Figure 7 presents the admin dashboard with total, available, and rented vehicle counts, total customers, and pending, approved, and denied booking counts. Circular ring charts visualize fleet availability and booking status."}
    [pscustomobject]@{Index=134; Expected='Figure 8 shows the admin vehicles page'; Text="Figure 8 shows the admin vehicles page, which supports adding, updating, and deleting vehicle records and changing each vehicle’s daily rate and status. The update form includes an availability calendar for scheduling or removing maintenance dates."}
    [pscustomobject]@{Index=136; Expected='Figure 9 presents the admin rent page'; Text="Figure 9 presents the admin rental requests page. Staff can review booking details and payment proof, approve or deny requests, review discount claims, scan pickup and return QR codes, and resolve maintenance conflicts by rescheduling, assigning another available vehicle, or cancelling after notifying the customer."}
    [pscustomobject]@{Index=137; Expected='Figure 10. Admin Ownerslist Page'; Text="Figure 10. Admin Customer Records Page"}
    [pscustomobject]@{Index=138; Expected='Figure 10 shows the admin ownerslist page'; Text="Figure 10 shows the admin customer records page, which lists registered customer names, contact details, addresses, and license information and provides search and delete actions."}
    [pscustomobject]@{Index=140; Expected='The proponents developed a low-fidelity prototype'; Text="The current interfaces use a consistent white-and-blue visual theme with a light and dark mode control on both customer and admin pages. Navigation and forms are organized around each role’s tasks, including vehicle browsing and booking for customers and fleet and request management for staff."}
    [pscustomobject]@{Index=141; Expected='For the User Side, the prototype included'; Text="For the User Side, the implemented pages include a login landing page with system overview and contact information, signup with required Terms and Conditions acceptance, a vehicle list with date-based availability, a booking request form, and a bookings page showing status, discount review, payment-proof details, and QR verification."}
    [pscustomobject]@{Index=142; Expected='For the Admin Side, the prototype included'; Text="For the Admin Side, the implemented pages include admin login, a dashboard with ring charts, vehicle and customer record management, maintenance scheduling, and rental request review. Staff can approve or deny requests, resolve maintenance conflicts, verify discounts, scan pickup and return QR codes, and log out from the admin navigation."}
    [pscustomobject]@{Index=156; Expected='The proponents used the following tools'; Text="The implemented system uses the following technologies:"}
    [pscustomobject]@{Index=157; Expected='HTML for creating the structure'; Text="HTML for page structure"}
    [pscustomobject]@{Index=158; Expected='CSS for designing the interface'; Text="CSS for interface styling and light or dark themes"}
    [pscustomobject]@{Index=159; Expected='JavaScript for interactive functions'; Text="JavaScript and Vue.js for interactive customer and admin interfaces"}
    [pscustomobject]@{Index=160; Expected='PHP or Laravel for backend development'; Text="PHP with Laravel for backend processing and API routes"}
    [pscustomobject]@{Index=161; Expected='MySQL for database management'; Text="A relational database for customer, vehicle, maintenance, and booking records"}
    [pscustomobject]@{Index=162; Expected='The finalized system included the following modules'; Text="The implemented system includes the following modules:"}
    [pscustomobject]@{Index=163; Expected='Admin Account Management'; Text="Customer account registration, login, and Terms and Conditions acceptance"}
    [pscustomobject]@{Index=164; Expected='Customer Information Management'; Text="Administrator login and logout"}
    [pscustomobject]@{Index=165; Expected='Vehicle Information Management'; Text="Vehicle inventory, customer records, and daily-rate management"}
    [pscustomobject]@{Index=166; Expected='Rental Processing Module'; Text="Vehicle status and maintenance scheduling with availability calendars"}
    [pscustomobject]@{Index=167; Expected='Vehicle Availability Monitoring'; Text="Booking requests with pickup date and time, payment proof, and optional discounts"}
    [pscustomobject]@{Index=168; Expected='Rental Rate Management'; Text="Booking approval or denial and maintenance-conflict resolution"}
    [pscustomobject]@{Index=169; Expected='Inventory Monitoring'; Text="Discount verification and QR pickup or return records"}
    [pscustomobject]@{Index=170; Expected='Reports and Analytics'; Text="Fleet and booking-status dashboard charts, shared light and dark themes, and a customer-only Android application"}
    [pscustomobject]@{Index=198; Expected='This chapter presents the results'; Text="This chapter presents the implemented 4K’s Car Rental Management System and its current User Side and Admin Side functions. It describes how account access, vehicle availability, booking requests, maintenance schedules, payment-proof review, and pickup or return verification are handled in the system."}
    [pscustomobject]@{Index=199; Expected='The developed system provides a computerized solution'; Text="The implemented system manages customer records, vehicle information, daily rates and status, maintenance dates, booking requests, payment-proof references, optional discount claims, booking decisions, and QR pickup or return verification. The admin dashboard summarizes vehicle availability and booking statuses, while the customer side provides browsing, booking, and status review."}
    [pscustomobject]@{Index=200; Expected='The results show that the proposed system'; Text="The system has two main interfaces. The Admin Side manages vehicle and customer records, maintenance schedules, booking decisions, discount verification, QR handovers, and dashboard summaries. The User Side lets customers create an account under the Terms and Conditions, browse vehicles, check date availability, submit a booking request with payment proof, and review its status."}
    [pscustomobject]@{Index=217; Expected='The Use-Case Diagram illustrates'; Text="The Use-Case Diagram illustrates the current interactions between customers and administrators and the functions available to each role."}
    [pscustomobject]@{Index=218; Expected='The Admin is responsible for managing customer records'; Text="Administrators authenticate to manage vehicles and customer records, rates and status, maintenance schedules, booking requests, discount claims, QR handovers, and dashboard summaries. Customers register and accept the Terms and Conditions, browse vehicles, check booked and maintenance dates, submit requests, and review booking status."}
    [pscustomobject]@{Index=219; Expected='The Use-Case Diagram includes the following functions'; Text="The Use-Case Diagram includes these current functions:"}
    [pscustomobject]@{Index=220; Expected='Login to the system'; Text="Register, accept the Terms and Conditions, and log in"}
    [pscustomobject]@{Index=221; Expected='Manage customer information'; Text="View vehicle details and daily rates"}
    [pscustomobject]@{Index=222; Expected='Manage vehicle information'; Text="Check booked and maintenance dates"}
    [pscustomobject]@{Index=223; Expected='Process rental transactions (receipts)'; Text="Submit a booking request and payment proof"}
    [pscustomobject]@{Index=224; Expected='Monitor vehicle availability'; Text="Review booking status and present a pickup or return QR code"}
    [pscustomobject]@{Index=225; Expected='Generate reports'; Text="Manage vehicle and customer records"}
    [pscustomobject]@{Index=226; Expected='Manage rental rates'; Text="Review, approve, or deny booking requests and resolve maintenance conflicts"}
    [pscustomobject]@{Index=227; Expected='View available vehicles'; Text="Verify discounts, scan pickup and return QR codes, and review dashboard summaries"}
    [pscustomobject]@{Index=235; Expected='The Sequence Diagram shows the actual flow'; Text="The Sequence Diagram shows the implemented rental flow from customer registration and availability checking through administrator review, booking decisions, and pickup or return verification. It also shows how the administrator handles a maintenance conflict affecting a booking that has not reached pickup."}
    [pscustomobject]@{Index=236; Expected='During the rental transaction, the process starts'; Text="A customer registers and accepts the Terms and Conditions or signs in, then browses vehicle details and daily rates. The customer checks the vehicle’s calendar, selects an available pickup date and time, optionally requests a senior or PWD discount, and submits a booking request with payment proof."}
    [pscustomobject]@{Index=237; Expected='After the rental request is submitted'; Text="The system records the request as pending. An administrator reviews the vehicle, requested pickup time, and payment proof and then approves or denies the request. The customer can view the booking status and details from the customer side."}
    [pscustomobject]@{Index=238; Expected='The sequence of the system flow is as follows'; Text="The current sequence of the system flow is as follows:"}
    [pscustomobject]@{Index=239; Expected='The user registers or logs in to the system.'; Text="The customer registers and accepts the Terms and Conditions or logs in to an existing account."}
    [pscustomobject]@{Index=240; Expected='The system validates the user account.'; Text="The system validates the account details and authorizes the customer."}
    [pscustomobject]@{Index=241; Expected='The user views the available vehicles.'; Text="The customer browses vehicle details and daily rates."}
    [pscustomobject]@{Index=242; Expected='The system retrieves vehicle records'; Text="The system displays vehicle availability, booked dates, and maintenance dates in the calendar."}
    [pscustomobject]@{Index=243; Expected='The user selects a vehicle and checks its details.'; Text="The customer selects an available pickup date and time and may request a senior or PWD discount."}
    [pscustomobject]@{Index=244; Expected='The user submits rental information.'; Text="The customer uploads payment proof and submits the booking request."}
    [pscustomobject]@{Index=245; Expected='The user uploads proof of payment.'; Text="The system validates the selected date against bookings and maintenance schedules."}
    [pscustomobject]@{Index=246; Expected='The system saves the rental request'; Text="The system stores the request as pending with its pickup time, payment-proof reference, and discount status."}
    [pscustomobject]@{Index=247; Expected='The admin logs in to the admin side.'; Text="The administrator signs in and reviews the request and uploaded proof."}
    [pscustomobject]@{Index=248; Expected='The admin views pending rental requests.'; Text="The administrator approves or denies a request when the vehicle and date are available."}
    [pscustomobject]@{Index=249; Expected='The admin reviews the rental information'; Text="If maintenance conflicts with an uncollected booking, the administrator contacts the customer to discuss a new date, an available replacement car, or cancellation."}
    [pscustomobject]@{Index=250; Expected='The admin approves or denies the rental request.'; Text="After the customer agrees to a change, the administrator reschedules or reassigns the booking and the system checks the new date and vehicle."}
    [pscustomobject]@{Index=251; Expected='The system updates the rental status'; Text="If the customer does not accept a change, the administrator confirms notification and cancels the affected booking."}
    [pscustomobject]@{Index=252; Expected='The user views the receipt or booking status.'; Text="For an approved booking, the customer presents the QR code at pickup and return; the administrator scans it, records each handover, and reviews any discount ID at pickup."}
    [pscustomobject]@{Index=253; Expected='The Sequence Diagram helped the proponents'; Text="The sequence reflects the current workflow: date and maintenance checks precede booking decisions, customer agreement is required for a maintenance-related change, and QR scans record vehicle pickup and return."}
    [pscustomobject]@{Index=255; Expected='The implementation phase involved the actual development'; Text="The implementation phase integrated the customer and administrator interfaces with the backend and database. The completed system includes date-based availability, booking review, maintenance scheduling, payment-proof records, discount checks, and QR handover verification."}
    [pscustomobject]@{Index=256; Expected='The following technologies were used'; Text="The system uses the following technologies:"}
    [pscustomobject]@{Index=257; Expected='HTML for webpage structure'; Text="HTML for page structure"}
    [pscustomobject]@{Index=258; Expected='CSS for interface design and layout'; Text="CSS for interface design, responsive layouts, and light or dark themes"}
    [pscustomobject]@{Index=259; Expected='JavaScript for interactive functions'; Text="JavaScript and Vue.js for interactive customer and administrator pages"}
    [pscustomobject]@{Index=260; Expected='PHP or Laravel for backend development'; Text="PHP with Laravel for backend processing and API routes"}
    [pscustomobject]@{Index=261; Expected='MySQL for database management'; Text="A relational database for customer, vehicle, maintenance, and booking records"}
    [pscustomobject]@{Index=262; Expected='The system was implemented with two main interfaces'; Text="The implemented system has two main interfaces:"}
    [pscustomobject]@{Index=265; Expected='The Admin Side allows authorized personnel to'; Text="The Admin Side allows authorized staff to:"}
    [pscustomobject]@{Index=266; Expected='Manage customer records'; Text="Review fleet, customer, and booking summaries in the dashboard"}
    [pscustomobject]@{Index=267; Expected='Manage vehicle information'; Text="Manage vehicle records, daily rates, vehicle status, and maintenance dates"}
    [pscustomobject]@{Index=268; Expected='Process rental transactions'; Text="Review booking requests and payment proof, then approve or deny requests"}
    [pscustomobject]@{Index=269; Expected='Monitor vehicle availability'; Text="Resolve eligible maintenance conflicts and review discount claims"}
    [pscustomobject]@{Index=270; Expected='Generate reports and analytics'; Text="Scan booking QR codes to record pickup and return"}
    [pscustomobject]@{Index=271; Expected='The User Side allows customers to'; Text="The User Side allows customers to:"}
    [pscustomobject]@{Index=272; Expected='View available vehicles'; Text="Register or sign in after accepting the Terms and Conditions"}
    [pscustomobject]@{Index=273; Expected='Check rental information'; Text="Browse vehicles and check booked and maintenance dates"}
    [pscustomobject]@{Index=274; Expected='Submit rental details'; Text="Submit booking details and payment proof, request an optional discount, and review booking status and QR information"}
    [pscustomobject]@{Index=276; Expected='Screenshots of the system interfaces'; Text="The interface figures in this chapter illustrate the principal customer and administrator pages, including login, dashboard, vehicle management, booking review, maintenance scheduling, and customer records."}
    [pscustomobject]@{Index=296; Expected='The proposed 4K'; Text="The customer User Side is available through a dedicated Android application. The application provides customer functions only; administrators use the separate web-based Admin Side."}
    [pscustomobject]@{Index=297; Expected='The Android mobile application was designed to help users'; Text="Through the Android application, customers can:"}
    [pscustomobject]@{Index=298; Expected='View available vehicles'; Text="Create an account, accept the Terms and Conditions, and sign in"}
    [pscustomobject]@{Index=299; Expected='Check vehicle details'; Text="Browse vehicle details, daily rates, and availability dates"}
    [pscustomobject]@{Index=300; Expected='Submit rental information'; Text="Submit a booking request with pickup time, payment proof, and an optional discount request"}
    [pscustomobject]@{Index=301; Expected='Access rental status'; Text="Review booking status, payment-proof details, and pickup or return QR information"}
    [pscustomobject]@{Index=302; Expected='The admin can also use the mobile application to'; Text="The Android application does not include administrator tools such as vehicle updates, maintenance scheduling, request decisions, customer records, or QR scanning; these remain in the web-based Admin Side."}
    [pscustomobject]@{Index=303; Expected='The mobile application was designed with a simple'; Text="The customer application uses the same account, vehicle, calendar, and booking functions as the customer web interface and includes the shared light and dark theme control."}
    [pscustomobject]@{Index=304; Expected='The system flow of the Android application begins'; Text="The Android flow begins when a customer opens the application and registers or signs in. The customer browses vehicles, checks the availability calendar, submits a booking request, and later reviews its status."}
    [pscustomobject]@{Index=305; Expected='The mobile-friendly design of the system improves'; Text="Customers need an internet connection to reach the system and submit or review booking information from the Android application."}
    [pscustomobject]@{Index=306; Expected='Overall, the Android mobile application enhanced'; Text="The Android application extends customer access to the User Side on a phone while keeping administrator operations in the web interface."}
)

if ($UseWord) {
    $qa = 'C:\Users\Admin\CarRent\.docx-review-20261022-v5'
    $wordOutput = Join-Path $qa 'updated-by-word.docx'
    $pdf = Join-Path $qa 'review.pdf'
    if (Test-Path -LiteralPath $qa) {
        throw "Review folder already exists: $qa"
    }
    New-Item -ItemType Directory -Path $qa | Out-Null
    $log = Join-Path $qa 'progress.log'
    [System.IO.File]::WriteAllText($log, 'Started Word update.')
    Copy-Item -LiteralPath $source -Destination $wordOutput
    $word = $null
    $document = $null
    try {
        $word = New-Object -ComObject Word.Application
        $word.Visible = $false
        $word.DisplayAlerts = 0
        $document = $word.Documents.Open($wordOutput, $false, $false, $false)
        [System.IO.File]::AppendAllText($log, "`r`nOpened copied document for editing.")
        $wordParagraphs = [System.Collections.Generic.List[object]]::new()
        foreach ($paragraph in $document.Paragraphs) {
            $range = $paragraph.Range
            $text = $range.Text.Trim([char[]]@(7, 11, 12, 13))
            if (-not [string]::IsNullOrWhiteSpace($text)) {
                $wordParagraphs.Add([pscustomobject]@{Text=$text;Range=$range})
            }
        }
        [System.IO.File]::AppendAllText($log, "`r`nRead $($wordParagraphs.Count) nonempty Word paragraphs.")

        $matches = [System.Collections.Generic.List[object]]::new()
        $lastWordIndex = 0
        foreach ($edit in $updates) {
            $found = -1
            for ($i = $lastWordIndex; $i -lt $wordParagraphs.Count; $i++) {
                if ($wordParagraphs[$i].Text.TrimStart().StartsWith($edit.Expected, [System.StringComparison]::Ordinal)) {
                    $found = $i
                    break
                }
            }
            if ($found -lt 0) {
                throw "Could not locate the original paragraph starting with: $($edit.Expected)"
            }
            $matches.Add([pscustomobject]@{WordIndex=$found;Range=$wordParagraphs[$found].Range;Edit=$edit})
            $lastWordIndex = $found + 1
        }
        [System.IO.File]::AppendAllText($log, "`r`nMatched all $($matches.Count) paragraph anchors.")

        foreach ($match in ($matches | Sort-Object WordIndex -Descending)) {
            [System.IO.File]::AppendAllText($log, "`r`nReplacing Word paragraph $($match.WordIndex).")
            $range = $match.Range
            $rangeText = [string]$range.Text
            $tailLength = if ($rangeText.EndsWith([string][char]13 + [string][char]7)) { 2 } else { 1 }
            $contentRange = $document.Range($range.Start, $range.End - $tailLength)
            $contentRange.Text = $match.Edit.Text
        }
        [System.IO.File]::AppendAllText($log, "`r`nReplaced all target paragraphs.")

        $document.Save()
        [System.IO.File]::AppendAllText($log, "`r`nSaved edited copy.")
        $pageCount = $document.ComputeStatistics(2)
        $document.ExportAsFixedFormat($pdf, 17)
        [System.IO.File]::AppendAllText($log, "`r`nExported PDF.")
        $document.Close($false)
        $document = $null
        $word.Quit()
        $word = $null
    } finally {
        if ($document) { $document.Close($false) }
        if ($word) { $word.Quit() }
    }

    Copy-Item -LiteralPath $wordOutput -Destination $output -Force
    Remove-Item -LiteralPath $wordOutput
    "Updated $($updates.Count) targeted paragraphs using Word text ranges."
    "Matched original paragraphs in sequence: $($matches.Count)"
    "Rendered pages: $pageCount"
    "Review PDF: $pdf"
    "Output: $output"
    "Size: $((Get-Item -LiteralPath $output).Length) bytes"
    return
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
$readZip = [System.IO.Compression.ZipFile]::OpenRead($source)
$documentEntry = $readZip.GetEntry('word/document.xml')
if (-not $documentEntry) {
    $readZip.Dispose()
    throw 'The source DOCX has no main document part.'
}
$reader = [System.IO.StreamReader]::new($documentEntry.Open())
$documentXml = $reader.ReadToEnd()
$reader.Dispose()
$readZip.Dispose()

$xml = New-Object System.Xml.XmlDocument
$xml.PreserveWhitespace = $true
$xml.LoadXml($documentXml)
$ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace('w', 'http://schemas.openxmlformats.org/wordprocessingml/2006/main')
$paragraphNodes = $xml.SelectNodes('//w:body//w:p', $ns)
$rawParagraphs = [regex]::Matches($documentXml, '(?s)<w:p\b[^>]*>.*?</w:p>')
if ($rawParagraphs.Count -ne $paragraphNodes.Count) {
    throw "Raw XML paragraph count $($rawParagraphs.Count) does not match parsed paragraph count $($paragraphNodes.Count)."
}
$visibleParagraphs = [System.Collections.Generic.List[object]]::new()
$rawOrdinal = 0
foreach ($paragraph in $paragraphNodes) {
    $textNodes = $paragraph.SelectNodes('.//w:t', $ns)
    $visibleText = ($textNodes | ForEach-Object { $_.InnerText }) -join ''
    if (-not [string]::IsNullOrWhiteSpace($visibleText)) {
        $visibleParagraphs.Add([pscustomobject]@{Element=$paragraph;Text=$visibleText;RawIndex=$rawOrdinal})
    }
    $rawOrdinal++
}

$runCounts = @()
$rawReplacements = [System.Collections.Generic.List[object]]::new()
foreach ($edit in $updates) {
    if ($edit.Index -lt 1 -or $edit.Index -gt $visibleParagraphs.Count) {
        throw "Paragraph index out of range: $($edit.Index)"
    }
    $target = $visibleParagraphs[$edit.Index - 1]
    if (-not $target.Text.TrimStart().StartsWith($edit.Expected, [System.StringComparison]::Ordinal)) {
        throw "Source text mismatch at paragraph $($edit.Index): $($target.Text.Substring(0, [Math]::Min(100, $target.Text.Length)))"
    }
    $textNodes = $target.Element.SelectNodes('.//w:t', $ns)
    if ($textNodes.Count -eq 0) {
        throw "No text run at paragraph $($edit.Index)"
    }
    $runCounts += $textNodes.Count
    $rawParagraph = $rawParagraphs[$target.RawIndex]
    $rawTextNodes = [regex]::Matches($rawParagraph.Value, '(?s)<w:t\b[^>]*>.*?</w:t>')
    if ($rawTextNodes.Count -ne $textNodes.Count) {
        throw "Text-run count mismatch at paragraph $($edit.Index)."
    }
    $rawBlock = $rawParagraph.Value
    for ($i = $rawTextNodes.Count - 1; $i -ge 0; $i--) {
        $node = $rawTextNodes[$i]
        $replacementText = if ($i -eq 0) { [System.Security.SecurityElement]::Escape($edit.Text) } else { '' }
        $innerStart = $node.Index + $node.Value.IndexOf('>') + 1
        $innerLength = $node.Value.LastIndexOf('</w:t>') - ($node.Value.IndexOf('>') + 1)
        $rawBlock = $rawBlock.Remove($innerStart, $innerLength).Insert($innerStart, $replacementText)
    }
    $rawReplacements.Add([pscustomobject]@{Index=$rawParagraph.Index;Length=$rawParagraph.Length;Text=$rawBlock})
}

$patchedDocumentXml = $documentXml
foreach ($replacement in ($rawReplacements | Sort-Object Index -Descending)) {
    $patchedDocumentXml = $patchedDocumentXml.Remove($replacement.Index, $replacement.Length).Insert($replacement.Index, $replacement.Text)
}
$encoding = [System.Text.UTF8Encoding]::new($false)
$documentBytes = $encoding.GetBytes($patchedDocumentXml)

Copy-Item -LiteralPath $source -Destination $output -Force
$writeZip = [System.IO.Compression.ZipFile]::Open($output, [System.IO.Compression.ZipArchiveMode]::Update)
$writeZip.GetEntry('word/document.xml').Delete()
$newEntry = $writeZip.CreateEntry('word/document.xml', [System.IO.Compression.CompressionLevel]::Optimal)
$entryStream = $newEntry.Open()
$entryStream.Write($documentBytes, 0, $documentBytes.Length)
$entryStream.Dispose()
$writeZip.Dispose()

"Updated $($updates.Count) targeted paragraphs."
"Paragraphs with multiple text runs: $(($runCounts | Where-Object { $_ -gt 1 }).Count)"
"Output: $output"
"Size: $((Get-Item -LiteralPath $output).Length) bytes"
