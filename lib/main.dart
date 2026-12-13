// Imports Flutter widgets and the app launcher.
import 'package:flutter/material.dart';

// Imports the root widget; swapping it changes the first UI presented.
import 'app.dart';
// Imports session persistence and the API client.
import 'data.dart';

// Starts the app asynchronously so saved login can be read before drawing.
Future<void> main() async {
  // Initializes plugin bindings before SharedPreferences. Removing it can break startup.
  WidgetsFlutterBinding.ensureInitialized();
  // Creates the one session shared by the app. A different baseUrl targets a separate backend.
  final session = Session();
  // Waits for the saved token and role. Skipping this leaves users signed out on restart.
  await session.restore();
  // Mounts the root widget with the restored session.
  runApp(JasTipGo(session: session));
}
