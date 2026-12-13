# README.md

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/README.md)

110 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | # JasTipGo
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | Flutter jastip application for NRP 160423172, with a PHP 8.1+ / MySQL 8 or MariaDB backend.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   4 | The interface uses Indonesian. A single account can switch between Penitip and Jastiper from the navigation drawer.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   5 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   6 | The [18 December coding demo guide](DEMO.md) includes a 10-minute walkthrough, a hot-reload example, and notes on what changes to key parameters do.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | ## Project structure
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   9 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  10 | | Path | Contents |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  11 | | --- | --- |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  12 | | `lib/` | Flutter screens, API client, session storage and shared widgets |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  13 | | `backend/` | PHP endpoints, MySQL schema and example server configuration |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  14 | | `assets/fonts/` | Bundled DM Sans font and license |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  15 | | `test/` | Flutter tests and the backend acceptance script |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  16 | | `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` | Platform runners |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  17 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  18 | Server credentials, uploaded images, build caches and local submission artifacts are excluded from Git. Create `backend/config.php` from the example when setting up a backend.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  19 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  20 | ## Features
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 | | Final rubric | Implementation | Points |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  23 | | --- | --- | --- |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  24 | | Authentication and SharedPreferences | Registration, hashed passwords, expiring bearer sessions, auto-login, role switch, logout | 10 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  25 | | Tile catalog and many-to-many categories | Active-trip product grid, combined item/trip/destination/category search | 5 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  26 | | Forms, requests, editing | Trip dates, product inventory, approval/rejection, server-prefilled edits, shopping summary | 20 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  27 | | Images | Camera/gallery bottom sheet, Base64 POST to uploadimage.php, validated PNG storage | 5 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  28 | | Shopping cart | Quantity editing, removal, per-trip order headers and item details, cleared after checkout | 10 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  29 | | Balance | Simple assignment top-up form, payment hold, buyer-confirmed settlement, ledger | 10 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  30 | | GPS tracking | Camera selfie, current GPS, mock-location check where supported, timestamped history, interactive map with 15-second polling | 15 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  31 | | Web service | Authenticated PHP API and relational MySQL schema | 10 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  32 | | Three extra features | Favorites, verified completed-order reviews, activity inbox | 15 |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  33 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  34 | Orders progress through paid, purchased, delivered and completed. The Jastiper marks purchased and delivered. The Penitip confirms receipt to complete an order and release its balance. These transitions are enforced by the backend.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  35 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  36 | ## Run Flutter
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  37 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  38 | Use Flutter 3.47.5 / Dart 3.13.4 or a compatible newer SDK. Clone the repository, enter its directory, and install dependencies:
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  39 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  40 | ```powershell
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  41 | git clone https://github.com/Henry-Hilton/jastipgo.git
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  42 | cd jastipgo
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  43 | flutter pub get
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  44 | flutter run -d chrome --web-port 8088
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  45 | ```
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  46 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  47 | The compiled default API address is `https://ubaya.fun/flutter/160423172`.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  48 | To use the authorized fallback after deploying the same backend and schema there, run
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  49 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  50 | ```powershell
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  51 | flutter run -d chrome --web-port 8088 --dart-define=API_BASE_URL=https://ubaya.fun/flutter/160423155
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  52 | ```
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  53 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  54 | Each server owns its own accounts, balances and orders. Select a server when launching or building the app. Keep requests for a transaction on that selected server.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  55 | For a local backend running on port 8091, run
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  56 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  57 | ```powershell
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  58 | flutter run -d chrome --web-port 8088 --dart-define=API_BASE_URL=http://127.0.0.1:8091
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  59 | ```
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  60 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  61 | For Android, install Android SDK command-line tools, Android platform 36, build tools 36 and JDK 17+ compatible with Gradle 9.3.1. Run `flutter doctor` to verify the local toolchain. Android manifest and iOS camera, gallery and foreground-location descriptions are included. Use an Android/iOS device to exercise the native camera and GPS flow. With the generated iOS Swift Package Manager setup, build with `BYPASS_PERMISSION_LOCATION_ALWAYS=1 flutter build ios` to keep location access limited to the foreground. Browser check-in uses the camera support offered by the browser and image_picker. Desktop camera check-in asks the user to use a phone or browser.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  62 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  63 | ## Deploy the backend
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  64 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  65 | The backend is deployed in `/var/www/html/flutter/160423172` on `103.16.116.155`, served at `https://ubaya.fun/flutter/160423172`. Live API acceptance checks passed on November 17, 2026 through an explicit origin-IP connection with TLS certificate verification enabled. Test accounts, transactions and uploaded fixtures were removed afterward. The upload directory grants the PHP service access through a filesystem ACL.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  66 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  67 | Normal DNS and HTTPS access to `ubaya.fun` were verified on November 29, 2026. The steps below describe setup for a fresh deployment.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  68 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  69 | 1. Import `backend/schema.sql` into the existing student MySQL database. It uses InnoDB and creates its tables without dropping existing data.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  70 | 2. The observed course nginx configuration maps `/var/www/html/flutter/160423172` to `/flutter/160423172/`. Upload `api.php`, `core.php`, `uploadimage.php`, `image.php` and the `images/` directory from `backend/` into the web directory served at `https://ubaya.fun/flutter/160423172`. Keep the SQL script, configuration example and local router on your development machine. The supplied `.htaccess` files add download restrictions on Apache hosting.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  71 | 3. Copy `config.example.php` to `config.php` on the server. Fill in the actual database name, username and password. Choose the course timezone if it differs from Asia/Jakarta.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  72 | 4. Enable PHP PDO MySQL and GD. Allow at least 12 MB POST bodies and a writable `images/` directory owned by the PHP user. GD normalizes accepted JPG/PNG uploads to actual PNG files. Uploaded files use `images/[user_id]/[timestamp]_[random].png`.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  73 | 5. Serve PHP over HTTPS. Product and check-in images use `image.php`, which supplies CORS headers on nginx and Apache. `config.php` returns its configuration to PHP without printing it.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  74 | 6. Register two accounts, switch one to Jastiper, create a current trip and a product, then purchase it from the Penitip account. Check each order status and verify that the seller receives funds only after buyer confirmation.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  75 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  76 | `api.php` accepts POST JSON containing `action` and its arguments. Authenticated calls use `Authorization: Bearer <token>` and `X-Role: penitip` or `jastiper`. `uploadimage.php` accepts the same JSON contract with `action` set to `upload` and an `image` Base64 string. Database credentials may also be supplied with `JASTIPGO_DSN`, `JASTIPGO_DB_USER` and `JASTIPGO_DB_PASSWORD` environment variables.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  77 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  78 | For a local PHP server, configure `backend/config.php` for a disposable local database and start it with
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  79 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  80 | ```powershell
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  81 | php -S 127.0.0.1:8091 -t backend backend/router.php
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  82 | ```
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  83 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  84 | The local router blocks configuration/SQL access and serves the PHP endpoints. The image endpoint supplies CORS headers independently of web-server configuration.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  85 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  86 | ## Verification
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  87 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  88 | ```powershell
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  89 | flutter analyze
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  90 | flutter test
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  91 | flutter build web --release
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  92 | flutter build apk --release
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  93 | ```
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  94 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  95 | The existing Flutter tests cover form validation, persistent login/role restoration, expired-session cleanup and narrow-screen catalog layout.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  96 | The backend test creates unique fixtures and must target a disposable test database. Start two PHP servers sharing that database on ports 8091 and 8092, then run
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  97 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  98 | ```powershell
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  99 | python test/backend_smoke.py --url http://127.0.0.1:8091 --second-url http://127.0.0.1:8092
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
 100 | ```
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
 101 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 102 | It checks the purchase lifecycle, ownership, invalid inputs, categories, requests, favorites, image upload, GPS records, inbox, reviews, repeat top-up/checkout/completion calls, concurrent purchases of the final unit, and balance conservation. Checkout locks the buyer, trips and products inside a database transaction. Order details preserve the purchased names, prices and quantities. Settlement records a unique ledger entry for each completed order.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
 103 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 104 | ## Submission and credits
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
 105 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 106 | The submission ZIP uses `JasTipGo_160423172.zip`. Add other group members' NRPs to its filename when applicable. It includes `lib/`, `assets/`, `pubspec.yaml`, the SQL script, backend and platform setup. Confirm the actual ULS deadline with the course.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
 107 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 108 | DM Sans is by Colophon Foundry and contributors, under the SIL Open Font License included in `assets/fonts/OFL.txt`. Map tiles and data are from OpenStreetMap contributors, credited in the tracking view. Flutter Material icons use the Flutter SDK license. Dependencies and their versions are listed in pubspec.yaml and pubspec.lock. Product photos come from user uploads.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
 109 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 110 | The Android scaffold uses the Flutter-generated debug signing configuration for class/demo APKs. Configure a private release signing key before distributing through an app store.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
````
