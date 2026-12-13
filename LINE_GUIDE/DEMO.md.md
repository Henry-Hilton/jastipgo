# DEMO.md

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/DEMO.md)

47 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | # JasTipGo coding demo · 18 December 2026
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | Start signed in as a demo buyer. Have a second account ready as a seller, with an active trip and a product. The live backend is `https://ubaya.fun/flutter/160423172`. Top-up in this assignment is simulated.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | | Time | Show | Explain |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   6 | | --- | --- | --- |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   7 | | 0:00–1:00 | `lib/main.dart`, then sign in | Flutter initializes plugins, restores the session, and mounts the root widget. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   8 | | 1:00–2:30 | `Session.authenticate` and PHP `dispatch` | Flutter sends email and password over HTTPS. PHP checks the password hash and returns a bearer token. Flutter saves the token and role. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
   9 | | 2:30–4:00 | Filter the catalog, then show `ProductGrid` | The backend applies search filters. Flutter renders returned products and uses the available width to choose the column count. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  10 | | 4:00–6:30 | Add an item, top up and check out | Follow the checkout action in `backend/api.php`. One transaction checks stock and balance, creates orders, updates inventory and clears the cart. Retrying with the same operation key returns the original checkout. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  11 | | 6:30–8:00 | Switch to the seller account and open the trip | The seller advances the order to purchased and delivered. Buyer confirmation completes it and releases the balance to the seller. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  12 | | 8:00–9:00 | Open the check-in screen and map | The seller selects a selfie and shares location. PHP validates the photo and GPS values, and the map refreshes trip history every 15 seconds. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  13 | | 9:00–10:00 | Make one local code change | In `lib/catalog.dart`, change the `crossAxisCount` threshold from `600` to `900`. Hot reload at a browser width between those numbers to show three columns become two. Revert the line after the demo. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | For hot reload, run `flutter run -d chrome` and press `r` in the Flutter terminal after saving. If device permissions are unavailable during the demo, use an existing saved check-in to show the map and walk through `CheckinEditor._submit` in the editor.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  16 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  17 | ## If asked what happens when a parameter changes
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 | | Parameter or rule | Effect |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  20 | | --- | --- |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  21 | | `API_BASE_URL` in `lib/data.dart` | Chooses the backend at build time. The target must provide the same routes and JSON contract. Accounts, balances and orders belong to its database. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  22 | | Request timeout in `Session.request` | A smaller number makes slow requests fail sooner on the client. A checkout already committed on the server can still succeed, so retain its retry key. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  23 | | `operation_key` in checkout and top-up | Reuse it for the same operation. A new key tells the server it is a new operation. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  24 | | `quantity` in `cart_set` | Zero removes the cart line. Positive values still have to pass stock checks at checkout. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  25 | | `FOR UPDATE` in checkout | Locks rows until the transaction completes. Removing locks can allow concurrent purchases to see the same stock. |
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
  26 | | Password length in PHP | Affects new registrations. Update the Flutter validator if you change the rule so users see consistent feedback. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  27 | | Image quality and server upload caps | Higher quality usually increases file size. PHP limits the encoded request, decoded bytes and pixel count independently. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  28 | | GPS accuracy, timeout and polling interval | Lower accuracy may produce a less precise location, a shorter timeout can reject slow fixes, and faster polling increases server requests. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  29 | | Database status values, foreign keys and unique keys | Status changes need matching Flutter and PHP logic. Removing constraints can introduce duplicate or orphaned data. Editing `CREATE TABLE IF NOT EXISTS` alone does not migrate an existing database. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  30 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  31 | ## File map
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  32 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  33 | | Files | What they own and what changes affect |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  34 | | --- | --- |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  35 | | `lib/main.dart`, `lib/app.dart`, `lib/data.dart` | App startup, screen routing, authentication, HTTP transport and persisted session. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  36 | | `lib/catalog.dart`, `lib/commerce.dart`, `lib/trips.dart`, `lib/widgets.dart` | Catalog, checkout and wallet, trip management and GPS, and reusable widgets. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  37 | | `backend/api.php`, `backend/core.php` | Action handlers, authorization, validation and SQL helpers. Align request keys across Dart and PHP. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  38 | | `backend/schema.sql`, `backend/config.example.php` | Database structure and configuration template. Use a migration for live schema changes and keep real credentials outside Git. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  39 | | `backend/uploadimage.php`, `backend/image.php`, `backend/router.php`, `backend/.htaccess`, `backend/images/.htaccess` | Upload and image serving, local PHP routing and Apache access rules. Keep path validation aligned across the image routes. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  40 | | `test/widget_test.dart`, `test/backend_smoke.py` | Offline widget/session checks and API workflow checks against a disposable database. Changing an assertion changes what the test protects. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  41 | | `pubspec.yaml`, `pubspec.lock`, `analysis_options.yaml`, `.metadata` | Dependencies, exact resolved versions, lints and Flutter scaffold metadata. Use Pub to update the lockfile. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  42 | | `android/`, `ios/` | Mobile runners and permissions. Package identifiers affect installation identity. Missing permission declarations can prevent location, camera or API access. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  43 | | `web/` | Browser entry HTML, installation manifest and icons. Serving from a subdirectory requires the corresponding Flutter base href. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  44 | | `windows/`, `macos/`, `linux/` | Native runners, build files and Flutter plugin registration. Flutter regenerates the plugin registration files when dependency configuration changes. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  45 | | `assets/fonts/` and platform icon assets | Bundled font, license and launcher artwork. Replacing a binary can change appearance. Update references when moving an asset. |
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
  46 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  47 | The in-source notes explain executable sections and parameter effects. Use this map for generated files and binary assets. Do the live edit in Flutter so the demo does not change the deployed server.
     | // Documentation or license content shown to readers. Editing it changes the published instructions or notices.
````
