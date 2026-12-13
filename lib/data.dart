import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Names the decoded object type used by Flutter and PHP. Renaming JSON keys requires updating both sides.
typedef Json = Map<String, dynamic>;

// Converts API values into the Dart types expected by widgets.
extension RecordValues on Json {
  int number(String key) => int.tryParse('${this[key]}') ?? 0;
  double decimal(String key) => double.tryParse('${this[key]}') ?? 0;
  String string(String key) => this[key]?.toString() ?? '';
  List<Json> rows(String key) => records(this[key]);
}

// Copies JSON list items into typed maps. Passing a non-list indicates a broken API contract.
List<Json> records(dynamic value) => (value as List? ?? [])
    .map((e) => Map<String, dynamic>.from(e as Map))
    .toList();
// Formats integer rupiah for display. Locale changes formatting only.
String money(num value) => NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp',
  decimalDigits: 0,
).format(value);
// Creates a random identifier for one operation. Reuse it when retrying that same operation.
String operationKey() {
  // Uses cryptographic randomness to avoid predictable keys.
  final random = Random.secure();
  return List.generate(
    24,
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
}

// Maps server status codes to Indonesian labels. Change label values freely; changing keys requires matching PHP and SQL changes.
const statusNames = {
  'open': 'Open trip',
  'live': 'Live trip',
  'finished': 'Trip selesai',
  'paid': 'Dibayar',
  'purchased': 'Sudah dibeli',
  'delivered': 'Dikirim / diserahkan',
  'completed': 'Selesai',
  'pending': 'Menunggu',
  'approved': 'Disetujui',
  'rejected': 'Ditolak',
};

// Carries the message the UI can display when a request fails.
class ApiException implements Exception {
  const ApiException(this.message);
  final String message;
  @override
  String toString() => message;
}

// Owns credentials, active role, HTTP transport and notification of UI listeners.
class Session extends ChangeNotifier {
  Session({String? baseUrl, http.Client? client})
    : baseUrl =
          baseUrl ??
          const String.fromEnvironment(
            'API_BASE_URL',
            // Chooses the backend at build time unless API_BASE_URL is provided. Another host can have different accounts and orders.
            defaultValue: 'https://ubaya.fun/flutter/160423172',
          ),
      _client = client ?? http.Client();
  final String baseUrl;
  String token = '';
  String role = 'penitip';
  Json? user;
  bool get isSeller => role == 'jastiper';
  int get userId => user?.number('id') ?? 0;
  final http.Client _client;
  // Reads saved credentials and role before app startup.
  Future<void> restore() async {
    final prefs = await SharedPreferences.getInstance();
    // Restore the saved bearer token. Changing this key requires a storage migration or users must sign in again.
    token = prefs.getString('session_token') ?? '';
    // Restore Jastiper if explicitly saved and otherwise default to the buyer role.
    role = prefs.getString('active_role') == 'jastiper'
        ? 'jastiper'
        : 'penitip';
    // Read the profile that was JSON-encoded after sign-in.
    final saved = prefs.getString('session_user');
    if (saved != null && token.isNotEmpty) {
      try {
        user = Map<String, dynamic>.from(jsonDecode(saved) as Map);
      } catch (_) {
        await clear();
      }
    }
  }

  // Sends the action and parameters as JSON. The backend owns validation and authorization.
  Future<dynamic> request(String action, [Json values = const {}]) async {
    try {
      final response = await _client
          .post(
            // Append the route to the configured server URL. The upload action uses its dedicated PHP entry point.
            Uri.parse(
              '$baseUrl/${action == 'upload' ? 'uploadimage.php' : 'api.php'}',
            ),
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
      dynamic decoded;
      try {
        decoded = jsonDecode(response.body);
      } catch (_) {
        throw const ApiException(
          'Respons server tidak valid. Periksa alamat API dan konfigurasi PHP.',
        );
      }
      if (response.statusCode != 200 || decoded['result'] != 'success') {
        throw ApiException(
          decoded['message']?.toString() ?? 'Permintaan gagal. Coba lagi.',
        );
      }
      // Return the handler payload without the response envelope.
      return decoded['data'];
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException(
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
    user = Map<String, dynamic>.from(result['user'] as Map);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('session_token', token);
    await prefs.setString('session_user', jsonEncode(user));
    // Persist the numeric ID as an integer alongside the profile.
    await prefs.setInt('user_id', userId);
    await prefs.setString('active_role', role);
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Reloads the account profile from the authenticated server.
  Future<void> refreshUser() async {
    user = Map<String, dynamic>.from(await request('me') as Map);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('session_user', jsonEncode(user));
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Switches the interface role and persists it. Server resource ownership still applies.
  Future<void> switchRole() async {
    role = isSeller ? 'penitip' : 'jastiper';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('active_role', role);
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Asks the server to revoke the session and clears the local sign-in.
  Future<void> logout() async {
    await request('logout');
    await clear();
  }

  // Deletes local credentials and tells the root widget to show auth again.
  Future<void> clear() async {
    token = '';
    user = null;
    final prefs = await SharedPreferences.getInstance();
    for (final key in [
      'session_token',
      'session_user',
      'user_id',
      'active_role',
    ]) {
      await prefs.remove(key);
    }
    // Tell widgets that depend on the session to rebuild with the updated state.
    notifyListeners();
  }

  // Convert a stored relative image path to an encoded HTTPS URL. Empty paths display a placeholder.
  String photo(String path) => path.isEmpty
      ? ''
      : '$baseUrl/image.php?path=${Uri.encodeQueryComponent(path)}';
  @override
  // Closes the HTTP client when the session owner is disposed.
  void dispose() {
    _client.close();
    super.dispose();
  }
}
