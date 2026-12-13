# lib/data.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/lib/data.dart)

216 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import 'dart:convert';
     | // Loads or exposes dart:convert for this file. Moving the dependency requires updating this reference.
   2 | import 'dart:math';
     | // Loads or exposes dart:math for this file. Moving the dependency requires updating this reference.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | import 'package:flutter/foundation.dart';
     | // Loads or exposes package:flutter/foundation.dart for this file. Moving the dependency requires updating this reference.
   5 | import 'package:http/http.dart' as http;
     | // Loads or exposes package:http/http.dart for this file. Moving the dependency requires updating this reference.
   6 | import 'package:intl/intl.dart';
     | // Loads or exposes package:intl/intl.dart for this file. Moving the dependency requires updating this reference.
   7 | import 'package:shared_preferences/shared_preferences.dart';
     | // Loads or exposes package:shared_preferences/shared_preferences.dart for this file. Moving the dependency requires updating this reference.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | // Names the decoded object type used by Flutter and PHP. Renaming JSON keys requires updating both sides.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | typedef Json = Map<String, dynamic>;
     | // Continues the surrounding declaration or expression near // Names the decoded object type used by Flutter and PHP. Renaming JSON keys requires. This value or token is interpreted with the adjacent lines.
  11 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  12 | // Converts API values into the Dart types expected by widgets.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | extension RecordValues on Json {
     | // Declares RecordValues and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  14 |   int number(String key) => int.tryParse('${this[key]}') ?? 0;
     | // Initializes number(String key) from > int.tryParse('${this[key]}') ?? 0. Changing that initial value changes what later reads and calculations receive.
  15 |   double decimal(String key) => double.tryParse('${this[key]}') ?? 0;
     | // Continues the surrounding declaration or expression near int number(String key) => int.tryParse('${this[key]}') ?? 0;. This value or token is interpreted with the adjacent lines.
  16 |   String string(String key) => this[key]?.toString() ?? '';
     | // Initializes string(String key) from > this[key]?.toString() ?? ''. Changing that initial value changes what later reads and calculations receive.
  17 |   List<Json> rows(String key) => records(this[key]);
     | // Continues the surrounding declaration or expression near String string(String key) => this[key]?.toString() ?? '';. This value or token is interpreted with the adjacent lines.
  18 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  19 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  20 | // Copies JSON list items into typed maps. Passing a non-list indicates a broken API contract.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 | List<Json> records(dynamic value) => (value as List? ?? [])
     | // Continues the surrounding declaration or expression near // Copies JSON list items into typed maps. Passing a non-list indicates a broken API . This value or token is interpreted with the adjacent lines.
  22 |     .map((e) => Map<String, dynamic>.from(e as Map))
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
  23 |     .toList();
     | // Calls or declares .toList with the shown arguments. Different inputs can change its result, selection or side effects.
  24 | // Formats integer rupiah for display. Locale changes formatting only.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  25 | String money(num value) => NumberFormat.currency(
     | // Initializes money(num value) from > NumberFormat.currency(. Changing that initial value changes what later reads and calculations receive.
  26 |   locale: 'id_ID',
     | // Passes or defines locale with 'id_ID'. The receiving widget, build tool or configuration reader uses that setting.
  27 |   symbol: 'Rp',
     | // Passes or defines symbol with 'Rp'. The receiving widget, build tool or configuration reader uses that setting.
  28 |   decimalDigits: 0,
     | // Passes or defines decimalDigits with 0. The receiving widget, build tool or configuration reader uses that setting.
  29 | ).format(value);
     | // Continues the surrounding declaration or expression near decimalDigits: 0,. This value or token is interpreted with the adjacent lines.
  30 | // Creates a random identifier for one operation. Reuse it when retrying that same operation.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  31 | String operationKey() {
     | // Continues the surrounding declaration or expression near // Creates a random identifier for one operation. Reuse it when retrying that same op. This value or token is interpreted with the adjacent lines.
  32 |   // Uses cryptographic randomness to avoid predictable keys.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  33 |   final random = Random.secure();
     | // Initializes random from Random.secure(). Changing that initial value changes what later reads and calculations receive.
  34 |   return List.generate(
     | // Exits this function or callback with List.generate(. Its caller uses this return value or depends on the early exit.
  35 |     24,
     | // Continues the surrounding declaration or expression near return List.generate(. This value or token is interpreted with the adjacent lines.
  36 |     (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
     | // Continues the surrounding declaration or expression near 24,. This value or token is interpreted with the adjacent lines.
  37 |   ).join();
     | // Continues the surrounding declaration or expression near (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),. This value or token is interpreted with the adjacent lines.
  38 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  39 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  40 | // Maps server status codes to Indonesian labels. Change label values freely; changing keys requires matching PHP and SQL changes.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  41 | const statusNames = {
     | // Initializes statusNames from {. Changing that initial value changes what later reads and calculations receive.
  42 |   'open': 'Open trip',
     | // Sets the open object or request field to 'Open trip'. A renamed wire key must match the code that reads it.
  43 |   'live': 'Live trip',
     | // Sets the live object or request field to 'Live trip'. A renamed wire key must match the code that reads it.
  44 |   'finished': 'Trip selesai',
     | // Sets the finished object or request field to 'Trip selesai'. A renamed wire key must match the code that reads it.
  45 |   'paid': 'Dibayar',
     | // Sets the paid object or request field to 'Dibayar'. A renamed wire key must match the code that reads it.
  46 |   'purchased': 'Sudah dibeli',
     | // Sets the purchased object or request field to 'Sudah dibeli'. A renamed wire key must match the code that reads it.
  47 |   'delivered': 'Dikirim / diserahkan',
     | // Sets the delivered object or request field to 'Dikirim / diserahkan'. A renamed wire key must match the code that reads it.
  48 |   'completed': 'Selesai',
     | // Sets the completed object or request field to 'Selesai'. A renamed wire key must match the code that reads it.
  49 |   'pending': 'Menunggu',
     | // Sets the pending object or request field to 'Menunggu'. A renamed wire key must match the code that reads it.
  50 |   'approved': 'Disetujui',
     | // Sets the approved object or request field to 'Disetujui'. A renamed wire key must match the code that reads it.
  51 |   'rejected': 'Ditolak',
     | // Sets the rejected object or request field to 'Ditolak'. A renamed wire key must match the code that reads it.
  52 | };
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  53 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  54 | // Carries the message the UI can display when a request fails.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  55 | class ApiException implements Exception {
     | // Declares ApiException and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  56 |   const ApiException(this.message);
     | // Continues the surrounding declaration or expression near class ApiException implements Exception {. This value or token is interpreted with the adjacent lines.
  57 |   final String message;
     | // Continues the surrounding declaration or expression near const ApiException(this.message);. This value or token is interpreted with the adjacent lines.
  58 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  59 |   String toString() => message;
     | // Initializes toString() from > message. Changing that initial value changes what later reads and calculations receive.
  60 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  61 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  62 | // Owns credentials, active role, HTTP transport and notification of UI listeners.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  63 | class Session extends ChangeNotifier {
     | // Declares Session and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  64 |   Session({String? baseUrl, http.Client? client})
     | // Calls or declares Session with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |     : baseUrl =
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  66 |           baseUrl ??
     | // Continues the surrounding declaration or expression near : baseUrl =. This value or token is interpreted with the adjacent lines.
  67 |           const String.fromEnvironment(
     | // Continues the surrounding declaration or expression near baseUrl ??. This value or token is interpreted with the adjacent lines.
  68 |             'API_BASE_URL',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  69 |             // Chooses the backend at build time unless API_BASE_URL is provided. Another host can have different accounts and orders.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  70 |             defaultValue: 'https://ubaya.fun/flutter/160423172',
     | // Passes or defines defaultValue with 'https://ubaya.fun/flutter/160423172'. The receiving widget, build tool or configuration reader uses that setting.
  71 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  72 |       _client = client ?? http.Client();
     | // Updates _client using client ?? http.Client(). Later reads see this changed value.
  73 |   final String baseUrl;
     | // Continues the surrounding declaration or expression near _client = client ?? http.Client();. This value or token is interpreted with the adjacent lines.
  74 |   String token = '';
     | // Initializes token from ''. Changing that initial value changes what later reads and calculations receive.
  75 |   String role = 'penitip';
     | // Initializes role from 'penitip'. Changing that initial value changes what later reads and calculations receive.
  76 |   Json? user;
     | // Continues the surrounding declaration or expression near String role = 'penitip';. This value or token is interpreted with the adjacent lines.
  77 |   bool get isSeller => role == 'jastiper';
     | // Initializes get isSeller from > role == 'jastiper'. Changing that initial value changes what later reads and calculations receive.
  78 |   int get userId => user?.number('id') ?? 0;
     | // Initializes get userId from > user?.number('id') ?? 0. Changing that initial value changes what later reads and calculations receive.
  79 |   final http.Client _client;
     | // Continues the surrounding declaration or expression near int get userId => user?.number('id') ?? 0;. This value or token is interpreted with the adjacent lines.
  80 |   // Reads saved credentials and role before app startup.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  81 |   Future<void> restore() async {
     | // Continues the surrounding declaration or expression near // Reads saved credentials and role before app startup.. This value or token is interpreted with the adjacent lines.
  82 |     final prefs = await SharedPreferences.getInstance();
     | // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value changes what later reads and calculations receive.
  83 |     // Restore the saved bearer token. Changing this key requires a storage migration or users must sign in again.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  84 |     token = prefs.getString('session_token') ?? '';
     | // Updates token using prefs.getString('session_token') ?? ''. Later reads see this changed value.
  85 |     // Restore Jastiper if explicitly saved and otherwise default to the buyer role.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  86 |     role = prefs.getString('active_role') == 'jastiper'
     | // Updates role using prefs.getString('active_role') == 'jastiper'. Later reads see this changed value.
  87 |         ? 'jastiper'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  88 |         : 'penitip';
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  89 |     // Read the profile that was JSON-encoded after sign-in.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  90 |     final saved = prefs.getString('session_user');
     | // Initializes saved from prefs.getString('session_user'). Changing that initial value changes what later reads and calculations receive.
  91 |     if (saved != null && token.isNotEmpty) {
     | // Runs the following branch when saved != null && token.isNotEmpty is satisfied. Changing the test changes when this path runs.
  92 |       try {
     | // Continues the surrounding declaration or expression near if (saved != null && token.isNotEmpty) {. This value or token is interpreted with the adjacent lines.
  93 |         user = Map<String, dynamic>.from(jsonDecode(saved) as Map);
     | // Updates user using Map<String, dynamic>.from(jsonDecode(saved) as Map). Later reads see this changed value.
  94 |       } catch (_) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  95 |         await clear();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  96 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  97 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  98 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  99 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 100 |   // Sends the action and parameters as JSON. The backend owns validation and authorization.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 101 |   Future<dynamic> request(String action, [Json values = const {}]) async {
     | // Continues the surrounding declaration or expression near // Sends the action and parameters as JSON. The backend owns validation and authoriza. This value or token is interpreted with the adjacent lines.
 102 |     try {
     | // Continues the surrounding declaration or expression near Future<dynamic> request(String action, [Json values = const {}]) async {. This value or token is interpreted with the adjacent lines.
 103 |       final response = await _client
     | // Initializes response from await _client. Changing that initial value changes what later reads and calculations receive.
 104 |           .post(
     | // Calls or declares .post with the shown arguments. Different inputs can change its result, selection or side effects.
 105 |             // Append the route to the configured server URL. The upload action uses its dedicated PHP entry point.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 106 |             Uri.parse(
     | // Calls or declares Uri.parse with the shown arguments. Different inputs can change its result, selection or side effects.
 107 |               '$baseUrl/${action == 'upload' ? 'uploadimage.php' : 'api.php'}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 108 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 109 |             headers: {
     | // Passes or defines headers with {. The receiving widget, build tool or configuration reader uses that setting.
 110 |               // Tells PHP the request body is JSON.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 111 |               'Content-Type': 'application/json',
     | // Sets the Content-Type object or request field to 'application/json'. A renamed wire key must match the code that reads it.
 112 |               // Send the current bearer token only when present. Protected actions reject requests without it.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 113 |               if (token.isNotEmpty) 'Authorization': 'Bearer $token',
     | // Runs the following branch when token.isNotEmpty is satisfied. Changing the test changes when this path runs.
 114 |               // Send the selected role for this action. The API still checks the token and ownership.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 115 |               'X-Role': role,
     | // X-Role selects the requested buyer or seller role; the PHP ownership checks still apply.
 116 |             },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 117 |             // Combine the server action name and its form parameters into JSON.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 118 |             body: jsonEncode({'action': action, ...values}),
     | // Passes or defines body with jsonEncode({'action': action, ...values}). The receiving widget, build tool or configuration reader uses that setting.
 119 |           )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 120 |           // Caps the wait at 35 seconds. Shorter times fail sooner on slow networks; a timeout does not undo a committed server action.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 121 |           .timeout(const Duration(seconds: 35));
     | // Calls or declares .timeout with the shown arguments. Different inputs can change its result, selection or side effects.
 122 |       // Clears an expired or rejected saved token; ordinary login failures have no saved token to clear.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 123 |       if (response.statusCode == 401 && token.isNotEmpty) await clear();
     | // Runs the following branch when response.statusCode == 401 && token.isNotEmpty) await clear( is satisfied. Changing the test changes when this path runs.
 124 |       dynamic decoded;
     | // Continues the surrounding declaration or expression near if (response.statusCode == 401 && token.isNotEmpty) await clear();. This value or token is interpreted with the adjacent lines.
 125 |       try {
     | // Continues the surrounding declaration or expression near dynamic decoded;. This value or token is interpreted with the adjacent lines.
 126 |         decoded = jsonDecode(response.body);
     | // Updates decoded using jsonDecode(response.body). Later reads see this changed value.
 127 |       } catch (_) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 128 |         throw const ApiException(
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 129 |           'Respons server tidak valid. Periksa alamat API dan konfigurasi PHP.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 130 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 131 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 132 |       if (response.statusCode != 200 || decoded['result'] != 'success') {
     | // Runs the following branch when response.statusCode != 200 || decoded['result'] != 'success' is satisfied. Changing the test changes when this path runs.
 133 |         throw ApiException(
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 134 |           decoded['message']?.toString() ?? 'Permintaan gagal. Coba lagi.',
     | // Continues the surrounding declaration or expression near throw ApiException(. This value or token is interpreted with the adjacent lines.
 135 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 136 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 137 |       // Return the handler payload without the response envelope.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 138 |       return decoded['data'];
     | // Exits this function or callback with decoded['data']. Its caller uses this return value or depends on the early exit.
 139 |     } on ApiException {
     | // Continues the surrounding declaration or expression near return decoded['data'];. This value or token is interpreted with the adjacent lines.
 140 |       rethrow;
     | // Continues the surrounding declaration or expression near } on ApiException {. This value or token is interpreted with the adjacent lines.
 141 |     } catch (_) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 142 |       throw const ApiException(
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 143 |         'Tidak dapat terhubung. Periksa internet dan server, lalu coba lagi.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 144 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 145 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 146 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 147 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 148 |   // Stores the returned token and user profile and notifies screens when sign-in succeeds.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 149 |   Future<void> authenticate(String action, Json data) async {
     | // Continues the surrounding declaration or expression near // Stores the returned token and user profile and notifies screens when sign-in succe. This value or token is interpreted with the adjacent lines.
 150 |     // Wait for authentication before touching persisted state. A failed response exits here.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 151 |     final result = await request(action, data) as Map;
     | // Initializes result from await request(action, data) as Map. Changing that initial value changes what later reads and calculations receive.
 152 |     // Keep the returned token for subsequent requests. Field names must match the PHP response.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 153 |     token = result['token'] as String;
     | // Updates token using result['token'] as String. Later reads see this changed value.
 154 |     user = Map<String, dynamic>.from(result['user'] as Map);
     | // Updates user using Map<String, dynamic>.from(result['user'] as Map). Later reads see this changed value.
 155 |     final prefs = await SharedPreferences.getInstance();
     | // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value changes what later reads and calculations receive.
 156 |     await prefs.setString('session_token', token);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 157 |     await prefs.setString('session_user', jsonEncode(user));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 158 |     // Persist the numeric ID as an integer alongside the profile.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 159 |     await prefs.setInt('user_id', userId);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 160 |     await prefs.setString('active_role', role);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 161 |     // Tell widgets that depend on the session to rebuild with the updated state.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 162 |     notifyListeners();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 163 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 164 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 165 |   // Reloads the account profile from the authenticated server.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 166 |   Future<void> refreshUser() async {
     | // Continues the surrounding declaration or expression near // Reloads the account profile from the authenticated server.. This value or token is interpreted with the adjacent lines.
 167 |     user = Map<String, dynamic>.from(await request('me') as Map);
     | // Updates user using Map<String, dynamic>.from(await request('me') as Map). Later reads see this changed value.
 168 |     final prefs = await SharedPreferences.getInstance();
     | // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value changes what later reads and calculations receive.
 169 |     await prefs.setString('session_user', jsonEncode(user));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 170 |     // Tell widgets that depend on the session to rebuild with the updated state.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 171 |     notifyListeners();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 172 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 173 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 174 |   // Switches the interface role and persists it. Server resource ownership still applies.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 175 |   Future<void> switchRole() async {
     | // Continues the surrounding declaration or expression near // Switches the interface role and persists it. Server resource ownership still appli. This value or token is interpreted with the adjacent lines.
 176 |     role = isSeller ? 'penitip' : 'jastiper';
     | // Passes or defines role with isSeller ? 'penitip' : 'jastiper';. The receiving widget, build tool or configuration reader uses that setting.
 177 |     final prefs = await SharedPreferences.getInstance();
     | // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value changes what later reads and calculations receive.
 178 |     await prefs.setString('active_role', role);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 179 |     // Tell widgets that depend on the session to rebuild with the updated state.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 180 |     notifyListeners();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 181 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 182 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 183 |   // Asks the server to revoke the session and clears the local sign-in.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 184 |   Future<void> logout() async {
     | // Continues the surrounding declaration or expression near // Asks the server to revoke the session and clears the local sign-in.. This value or token is interpreted with the adjacent lines.
 185 |     await request('logout');
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 186 |     await clear();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 187 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 188 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 189 |   // Deletes local credentials and tells the root widget to show auth again.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 190 |   Future<void> clear() async {
     | // Continues the surrounding declaration or expression near // Deletes local credentials and tells the root widget to show auth again.. This value or token is interpreted with the adjacent lines.
 191 |     token = '';
     | // Updates token using ''. Later reads see this changed value.
 192 |     user = null;
     | // Updates user using null. Later reads see this changed value.
 193 |     final prefs = await SharedPreferences.getInstance();
     | // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value changes what later reads and calculations receive.
 194 |     for (final key in [
     | // Iterates according to final key in [. Changing bounds or the source changes which entries are visited.
 195 |       'session_token',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 196 |       'session_user',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 197 |       'user_id',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 198 |       'active_role',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 199 |     ]) {
     | // Continues the surrounding declaration or expression near 'active_role',. This value or token is interpreted with the adjacent lines.
 200 |       await prefs.remove(key);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 201 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 202 |     // Tell widgets that depend on the session to rebuild with the updated state.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 203 |     notifyListeners();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 204 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 205 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 206 |   // Convert a stored relative image path to an encoded HTTPS URL. Empty paths display a placeholder.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 207 |   String photo(String path) => path.isEmpty
     | // Initializes photo(String path) from > path.isEmpty. Changing that initial value changes what later reads and calculations receive.
 208 |       ? ''
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 209 |       : '$baseUrl/image.php?path=${Uri.encodeQueryComponent(path)}';
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 210 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 211 |   // Closes the HTTP client when the session owner is disposed.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 212 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 213 |     _client.close();
     | // Calls or declares _client.close with the shown arguments. Different inputs can change its result, selection or side effects.
 214 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 215 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 216 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
