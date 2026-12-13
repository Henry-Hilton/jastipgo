// Loads or exposes dart:convert for this file. Moving the dependency requires updating this
// reference.
import 'dart:convert';
// Loads or exposes dart:math for this file. Moving the dependency requires updating this
// reference.
import 'dart:math';

// Loads or exposes package:flutter/foundation.dart for this file. Moving the dependency requires
// updating this reference.
import 'package:flutter/foundation.dart';
// Loads or exposes package:http/http.dart for this file. Moving the dependency requires updating
// this reference.
import 'package:http/http.dart' as http;
// Loads or exposes package:intl/intl.dart for this file. Moving the dependency requires updating
// this reference.
import 'package:intl/intl.dart';
// Loads or exposes package:shared_preferences/shared_preferences.dart for this file. Moving the
// dependency requires updating this reference.
import 'package:shared_preferences/shared_preferences.dart';

// Names the decoded object type used by Flutter and PHP. Renaming JSON keys requires updating both sides.
typedef Json = Map<String, dynamic>;

// Converts API values into the Dart types expected by widgets.
extension RecordValues on Json {
  // Initializes number(String key) from > int.tryParse('${this[key]}') ?? 0. Changing that
  // initial value changes what later reads and calculations receive.
  int number(String key) => int.tryParse('${this[key]}') ?? 0;
  // Continues the surrounding declaration or expression near int number(String key) =>
  // int.tryParse('${this[key]}') ?? 0;. This value or token is interpreted with the adjacent
  // lines.
  double decimal(String key) => double.tryParse('${this[key]}') ?? 0;
  // Initializes string(String key) from > this[key]?.toString() ?? ''. Changing that initial
  // value changes what later reads and calculations receive.
  String string(String key) => this[key]?.toString() ?? '';
  // Continues the surrounding declaration or expression near String string(String key) =>
  // this[key]?.toString() ?? '';. This value or token is interpreted with the adjacent lines.
  List<Json> rows(String key) => records(this[key]);
}

// Copies JSON list items into typed maps. Passing a non-list indicates a broken API contract.
List<Json> records(dynamic value) => (value as List? ?? [])
    // Calls or declares .map with the shown arguments. Different inputs can change its result,
    // selection or side effects.
    .map((e) => Map<String, dynamic>.from(e as Map))
    // Calls or declares .toList with the shown arguments. Different inputs can change its result,
    // selection or side effects.
    .toList();
// Formats integer rupiah for display. Locale changes formatting only.
String money(num value) => NumberFormat.currency(
  // Passes or defines locale with 'id_ID'. The receiving widget, build tool or configuration
  // reader uses that setting.
  locale: 'id_ID',
  // Passes or defines symbol with 'Rp'. The receiving widget, build tool or configuration reader
  // uses that setting.
  symbol: 'Rp',
  // Passes or defines decimalDigits with 0. The receiving widget, build tool or configuration
  // reader uses that setting.
  decimalDigits: 0,
// Continues the surrounding declaration or expression near decimalDigits: 0,. This value or token
// is interpreted with the adjacent lines.
).format(value);
// Creates a random identifier for one operation. Reuse it when retrying that same operation.
String operationKey() {
  // Uses cryptographic randomness to avoid predictable keys.
  final random = Random.secure();
  // Exits this function or callback with List.generate(. Its caller uses this return value or
  // depends on the early exit.
  return List.generate(
    // Continues the surrounding declaration or expression near return List.generate(. This value
    // or token is interpreted with the adjacent lines.
    24,
    // Continues the surrounding declaration or expression near 24,. This value or token is
    // interpreted with the adjacent lines.
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  // Continues the surrounding declaration or expression near (_) =>
  // random.nextInt(256).toRadixString(16).padLeft(2, '0'),. This value or token is interpreted
  // with the adjacent lines.
  ).join();
}

// Maps server status codes to Indonesian labels. Change label values freely; changing keys requires matching PHP and SQL changes.
const statusNames = {
  // Sets the open object or request field to 'Open trip'. A renamed wire key must match the code
  // that reads it.
  'open': 'Open trip',
  // Sets the live object or request field to 'Live trip'. A renamed wire key must match the code
  // that reads it.
  'live': 'Live trip',
  // Sets the finished object or request field to 'Trip selesai'. A renamed wire key must match
  // the code that reads it.
  'finished': 'Trip selesai',
  // Sets the paid object or request field to 'Dibayar'. A renamed wire key must match the code
  // that reads it.
  'paid': 'Dibayar',
  // Sets the purchased object or request field to 'Sudah dibeli'. A renamed wire key must match
  // the code that reads it.
  'purchased': 'Sudah dibeli',
  // Sets the delivered object or request field to 'Dikirim / diserahkan'. A renamed wire key must
  // match the code that reads it.
  'delivered': 'Dikirim / diserahkan',
  // Sets the completed object or request field to 'Selesai'. A renamed wire key must match the
  // code that reads it.
  'completed': 'Selesai',
  // Sets the pending object or request field to 'Menunggu'. A renamed wire key must match the
  // code that reads it.
  'pending': 'Menunggu',
  // Sets the approved object or request field to 'Disetujui'. A renamed wire key must match the
  // code that reads it.
  'approved': 'Disetujui',
  // Sets the rejected object or request field to 'Ditolak'. A renamed wire key must match the
  // code that reads it.
  'rejected': 'Ditolak',
};

// Carries the message the UI can display when a request fails.
class ApiException implements Exception {
  // Continues the surrounding declaration or expression near class ApiException implements
  // Exception {. This value or token is interpreted with the adjacent lines.
  const ApiException(this.message);
  // Continues the surrounding declaration or expression near const ApiException(this.message);.
  // This value or token is interpreted with the adjacent lines.
  final String message;
  @override
  // Initializes toString() from > message. Changing that initial value changes what later reads
  // and calculations receive.
  String toString() => message;
}

// Owns credentials, active role, HTTP transport and notification of UI listeners.
class Session extends ChangeNotifier {
  // Calls or declares Session with the shown arguments. Different inputs can change its result,
  // selection or side effects.
  Session({String? baseUrl, http.Client? client})
    // Continues the surrounding expression with this member, branch, condition or spread. Read
    // the line with the preceding expression before changing it.
    : baseUrl =
          // Continues the surrounding declaration or expression near : baseUrl =. This value or
          // token is interpreted with the adjacent lines.
          baseUrl ??
          // Continues the surrounding declaration or expression near baseUrl ??. This value or
          // token is interpreted with the adjacent lines.
          const String.fromEnvironment(
            // Supplies this literal string to the surrounding expression. Changing it can alter
            // displayed text, a URL, or a key read by another component.
            'API_BASE_URL',
            // Chooses the backend at build time unless API_BASE_URL is provided. Another host can have different accounts and orders.
            defaultValue: 'https://ubaya.fun/flutter/160423172',
          ),
      // Updates _client using client ?? http.Client(). Later reads see this changed value.
      _client = client ?? http.Client();
  // Continues the surrounding declaration or expression near _client = client ?? http.Client();.
  // This value or token is interpreted with the adjacent lines.
  final String baseUrl;
  // Initializes token from ''. Changing that initial value changes what later reads and
  // calculations receive.
  String token = '';
  // Initializes role from 'penitip'. Changing that initial value changes what later reads and
  // calculations receive.
  String role = 'penitip';
  // Continues the surrounding declaration or expression near String role = 'penitip';. This value
  // or token is interpreted with the adjacent lines.
  Json? user;
  // Initializes get isSeller from > role == 'jastiper'. Changing that initial value changes what
  // later reads and calculations receive.
  bool get isSeller => role == 'jastiper';
  // Initializes get userId from > user?.number('id') ?? 0. Changing that initial value changes
  // what later reads and calculations receive.
  int get userId => user?.number('id') ?? 0;
  // Continues the surrounding declaration or expression near int get userId => user?.number('id')
  // ?? 0;. This value or token is interpreted with the adjacent lines.
  final http.Client _client;
  // Reads saved credentials and role before app startup.
  Future<void> restore() async {
    // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value
    // changes what later reads and calculations receive.
    final prefs = await SharedPreferences.getInstance();
    // Restore the saved bearer token. Changing this key requires a storage migration or users must sign in again.
    token = prefs.getString('session_token') ?? '';
    // Restore Jastiper if explicitly saved and otherwise default to the buyer role.
    role = prefs.getString('active_role') == 'jastiper'
        // Continues the surrounding expression with this member, branch, condition or spread.
        // Read the line with the preceding expression before changing it.
        ? 'jastiper'
        // Continues the surrounding expression with this member, branch, condition or spread.
        // Read the line with the preceding expression before changing it.
        : 'penitip';
    // Read the profile that was JSON-encoded after sign-in.
    final saved = prefs.getString('session_user');
    // Runs the following branch when saved != null && token.isNotEmpty is satisfied. Changing the
    // test changes when this path runs.
    if (saved != null && token.isNotEmpty) {
      // Continues the surrounding declaration or expression near if (saved != null &&
      // token.isNotEmpty) {. This value or token is interpreted with the adjacent lines.
      try {
        // Updates user using Map<String, dynamic>.from(jsonDecode(saved) as Map). Later reads see
        // this changed value.
        user = Map<String, dynamic>.from(jsonDecode(saved) as Map);
      // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
      // what happens after a failed or skipped operation.
      } catch (_) {
        // Runs the named operation before proceeding or schedules a widget update. Removing the
        // await or notification can leave the UI out of sync.
        await clear();
      }
    }
  }

  // Sends the action and parameters as JSON. The backend owns validation and authorization.
  Future<dynamic> request(String action, [Json values = const {}]) async {
    // Continues the surrounding declaration or expression near Future<dynamic> request(String
    // action, [Json values = const {}]) async {. This value or token is interpreted with the
    // adjacent lines.
    try {
      // Initializes response from await _client. Changing that initial value changes what later
      // reads and calculations receive.
      final response = await _client
          // Calls or declares .post with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          .post(
            // Append the route to the configured server URL. The upload action uses its dedicated PHP entry point.
            Uri.parse(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              '$baseUrl/${action == 'upload' ? 'uploadimage.php' : 'api.php'}',
            ),
            // Passes or defines headers with {. The receiving widget, build tool or configuration
            // reader uses that setting.
            headers: {
              // Tells PHP the request body is JSON.
              'Content-Type': 'application/json',
              // Send the current bearer token only when present. Protected actions reject requests without it.
              if (token.isNotEmpty) 'Authorization': 'Bearer $token',
              // Send the selected role for this action. The API still checks the token and ownership.
              'X-Role': role,
            },
            // Combine the server action name and its form parameters into JSON.
            body: jsonEncode({'action': action, ...values}),
          )
          // Caps the wait at 35 seconds. Shorter times fail sooner on slow networks; a timeout does not undo a committed server action.
          .timeout(const Duration(seconds: 35));
      // Clears an expired or rejected saved token; ordinary login failures have no saved token to clear.
      if (response.statusCode == 401 && token.isNotEmpty) await clear();
      // Continues the surrounding declaration or expression near if (response.statusCode == 401
      // && token.isNotEmpty) await clear();. This value or token is interpreted with the adjacent
      // lines.
      dynamic decoded;
      // Continues the surrounding declaration or expression near dynamic decoded;. This value or
      // token is interpreted with the adjacent lines.
      try {
        // Updates decoded using jsonDecode(response.body). Later reads see this changed value.
        decoded = jsonDecode(response.body);
      // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
      // what happens after a failed or skipped operation.
      } catch (_) {
        // Stops the current operation and reports this error to the caller. Changing the
        // condition or status changes which failures the UI sees.
        throw const ApiException(
          // Supplies this literal string to the surrounding expression. Changing it can alter
          // displayed text, a URL, or a key read by another component.
          'Respons server tidak valid. Periksa alamat API dan konfigurasi PHP.',
        );
      }
      // Runs the following branch when response.statusCode != 200 || decoded['result'] !=
      // 'success' is satisfied. Changing the test changes when this path runs.
      if (response.statusCode != 200 || decoded['result'] != 'success') {
        // Stops the current operation and reports this error to the caller. Changing the
        // condition or status changes which failures the UI sees.
        throw ApiException(
          // Continues the surrounding declaration or expression near throw ApiException(. This
          // value or token is interpreted with the adjacent lines.
          decoded['message']?.toString() ?? 'Permintaan gagal. Coba lagi.',
        );
      }
      // Return the handler payload without the response envelope.
      return decoded['data'];
    // Continues the surrounding declaration or expression near return decoded['data'];. This
    // value or token is interpreted with the adjacent lines.
    } on ApiException {
      // Continues the surrounding declaration or expression near } on ApiException {. This value
      // or token is interpreted with the adjacent lines.
      rethrow;
    // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
    // what happens after a failed or skipped operation.
    } catch (_) {
      // Stops the current operation and reports this error to the caller. Changing the condition
      // or status changes which failures the UI sees.
      throw const ApiException(
        // Supplies this literal string to the surrounding expression. Changing it can alter
        // displayed text, a URL, or a key read by another component.
        'Tidak dapat terhubung. Periksa internet dan server, lalu coba lagi.',
      );
    }
  }

  // Stores the returned token and user profile and notifies screens when sign-in succeeds.
  Future<void> authenticate(String action, Json data) async {
    // Wait for authentication before touching persisted state. A failed response exits here.
    final result = await request(action, data) as Map;
    // Keep the returned token for subsequent requests. Field names must match the PHP response.
    token = result['token'] as String;
    // Updates user using Map<String, dynamic>.from(result['user'] as Map). Later reads see this
    // changed value.
    user = Map<String, dynamic>.from(result['user'] as Map);
    // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value
    // changes what later reads and calculations receive.
    final prefs = await SharedPreferences.getInstance();
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await prefs.setString('session_token', token);
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await prefs.setString('session_user', jsonEncode(user));
    // Persist the numeric ID as an integer alongside the profile.
    await prefs.setInt('user_id', userId);
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await prefs.setString('active_role', role);
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Reloads the account profile from the authenticated server.
  Future<void> refreshUser() async {
    // Updates user using Map<String, dynamic>.from(await request('me') as Map). Later reads see
    // this changed value.
    user = Map<String, dynamic>.from(await request('me') as Map);
    // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value
    // changes what later reads and calculations receive.
    final prefs = await SharedPreferences.getInstance();
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await prefs.setString('session_user', jsonEncode(user));
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Switches the interface role and persists it. Server resource ownership still applies.
  Future<void> switchRole() async {
    // Passes or defines role with isSeller ? 'penitip' : 'jastiper';. The receiving widget, build
    // tool or configuration reader uses that setting.
    role = isSeller ? 'penitip' : 'jastiper';
    // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value
    // changes what later reads and calculations receive.
    final prefs = await SharedPreferences.getInstance();
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await prefs.setString('active_role', role);
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Asks the server to revoke the session and clears the local sign-in.
  Future<void> logout() async {
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await request('logout');
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await clear();
  }

  // Deletes local credentials and tells the root widget to show auth again.
  Future<void> clear() async {
    // Updates token using ''. Later reads see this changed value.
    token = '';
    // Updates user using null. Later reads see this changed value.
    user = null;
    // Initializes prefs from await SharedPreferences.getInstance(). Changing that initial value
    // changes what later reads and calculations receive.
    final prefs = await SharedPreferences.getInstance();
    // Iterates according to final key in [. Changing bounds or the source changes which entries
    // are visited.
    for (final key in [
      // Supplies this literal string to the surrounding expression. Changing it can alter
      // displayed text, a URL, or a key read by another component.
      'session_token',
      // Supplies this literal string to the surrounding expression. Changing it can alter
      // displayed text, a URL, or a key read by another component.
      'session_user',
      // Supplies this literal string to the surrounding expression. Changing it can alter
      // displayed text, a URL, or a key read by another component.
      'user_id',
      // Supplies this literal string to the surrounding expression. Changing it can alter
      // displayed text, a URL, or a key read by another component.
      'active_role',
    // Continues the surrounding declaration or expression near 'active_role',. This value or
    // token is interpreted with the adjacent lines.
    ]) {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      await prefs.remove(key);
    }
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Convert a stored relative image path to an encoded HTTPS URL. Empty paths display a placeholder.
  String photo(String path) => path.isEmpty
      // Continues the surrounding expression with this member, branch, condition or spread. Read
      // the line with the preceding expression before changing it.
      ? ''
      // Continues the surrounding expression with this member, branch, condition or spread. Read
      // the line with the preceding expression before changing it.
      : '$baseUrl/image.php?path=${Uri.encodeQueryComponent(path)}';
  @override
  // Closes the HTTP client when the session owner is disposed.
  void dispose() {
    // Calls or declares _client.close with the shown arguments. Different inputs can change its
    // result, selection or side effects.
    _client.close();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }
}
