# JasTipGo coding demo · 18 December 2026

Open the [line-by-line reference](LINE_GUIDE/README.md) to look up any individual project file, including platform configuration and test fixtures.

Start signed in as a demo buyer. Have a second account ready as a seller, with an active trip and a product. The live backend is `https://ubaya.fun/flutter/160423172`. Top-up in this assignment is simulated.

| Time | Show | Explain |
| --- | --- | --- |
| 0:00–1:00 | `lib/main.dart`, then sign in | Flutter initializes plugins, restores the session, and mounts the root widget. |
| 1:00–2:30 | `Session.authenticate` and PHP `dispatch` | Flutter sends email and password over HTTPS. PHP checks the password hash and returns a bearer token. Flutter saves the token and role. |
| 2:30–4:00 | Filter the catalog, then show `ProductGrid` | The backend applies search filters. Flutter renders returned products and uses the available width to choose the column count. |
| 4:00–6:30 | Add an item, top up and check out | Follow the checkout action in `backend/api.php`. One transaction checks stock and balance, creates orders, updates inventory and clears the cart. Retrying with the same operation key returns the original checkout. |
| 6:30–8:00 | Switch to the seller account and open the trip | The seller advances the order to purchased and delivered. Buyer confirmation completes it and releases the balance to the seller. |
| 8:00–9:00 | Open the check-in screen and map | The seller selects a selfie and shares location. PHP validates the photo and GPS values, and the map refreshes trip history every 15 seconds. |
| 9:00–10:00 | Make one local code change | In `lib/catalog.dart`, change the `crossAxisCount` threshold from `600` to `900`. Hot reload at a browser width between those numbers to show three columns become two. Revert the line after the demo. |

For hot reload, run `flutter run -d chrome` and press `r` in the Flutter terminal after saving. If device permissions are unavailable during the demo, use an existing saved check-in to show the map and walk through `CheckinEditor._submit` in the editor.

## If asked what happens when a parameter changes

| Parameter or rule | Effect |
| --- | --- |
| `API_BASE_URL` in `lib/data.dart` | Chooses the backend at build time. The target must provide the same routes and JSON contract. Accounts, balances and orders belong to its database. |
| Request timeout in `Session.request` | A smaller number makes slow requests fail sooner on the client. A checkout already committed on the server can still succeed, so retain its retry key. |
| `operation_key` in checkout and top-up | Reuse it for the same operation. A new key tells the server it is a new operation. |
| `quantity` in `cart_set` | Zero removes the cart line. Positive values still have to pass stock checks at checkout. |
| `FOR UPDATE` in checkout | Locks rows until the transaction completes. Removing locks can allow concurrent purchases to see the same stock. |
| Password length in PHP | Affects new registrations. Update the Flutter validator if you change the rule so users see consistent feedback. |
| Image quality and server upload caps | Higher quality usually increases file size. PHP limits the encoded request, decoded bytes and pixel count independently. |
| GPS accuracy, timeout and polling interval | Lower accuracy may produce a less precise location, a shorter timeout can reject slow fixes, and faster polling increases server requests. |
| Database status values, foreign keys and unique keys | Status changes need matching Flutter and PHP logic. Removing constraints can introduce duplicate or orphaned data. Editing `CREATE TABLE IF NOT EXISTS` alone does not migrate an existing database. |

## File map

| Files | What they own and what changes affect |
| --- | --- |
| `lib/main.dart`, `lib/app.dart`, `lib/data.dart` | App startup, screen routing, authentication, HTTP transport and persisted session. |
| `lib/catalog.dart`, `lib/commerce.dart`, `lib/trips.dart`, `lib/widgets.dart` | Catalog, checkout and wallet, trip management and GPS, and reusable widgets. |
| `backend/api.php`, `backend/core.php` | Action handlers, authorization, validation and SQL helpers. Align request keys across Dart and PHP. |
| `backend/schema.sql`, `backend/config.example.php` | Database structure and configuration template. Use a migration for live schema changes and keep real credentials outside Git. |
| `backend/uploadimage.php`, `backend/image.php`, `backend/router.php`, `backend/.htaccess`, `backend/images/.htaccess` | Upload and image serving, local PHP routing and Apache access rules. Keep path validation aligned across the image routes. |
| `test/widget_test.dart`, `test/backend_smoke.py` | Offline widget/session checks and API workflow checks against a disposable database. Changing an assertion changes what the test protects. |
| `pubspec.yaml`, `pubspec.lock`, `analysis_options.yaml`, `.metadata` | Dependencies, exact resolved versions, lints and Flutter scaffold metadata. Use Pub to update the lockfile. |
| `android/`, `ios/` | Mobile runners and permissions. Package identifiers affect installation identity. Missing permission declarations can prevent location, camera or API access. |
| `web/` | Browser entry HTML, installation manifest and icons. Serving from a subdirectory requires the corresponding Flutter base href. |
| `windows/`, `macos/`, `linux/` | Native runners, build files and Flutter plugin registration. Flutter regenerates the plugin registration files when dependency configuration changes. |
| `assets/fonts/` and platform icon assets | Bundled font, license and launcher artwork. Replacing a binary can change appearance. Update references when moving an asset. |

The in-source notes explain executable sections and parameter effects. Use this map for generated files and binary assets. Do the live edit in Flutter so the demo does not change the deployed server.
