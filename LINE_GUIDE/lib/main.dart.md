# lib/main.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/lib/main.dart)

19 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | // Imports Flutter widgets and the app launcher.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | import 'package:flutter/material.dart';
     | // Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires updating this reference.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | // Imports the root widget; swapping it changes the first UI presented.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   5 | import 'app.dart';
     | // Loads or exposes app.dart for this file. Moving the dependency requires updating this reference.
   6 | // Imports session persistence and the API client.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 | import 'data.dart';
     | // Loads or exposes data.dart for this file. Moving the dependency requires updating this reference.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | // Starts the app asynchronously so saved login can be read before drawing.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | Future<void> main() async {
     | // Continues the surrounding declaration or expression near // Starts the app asynchronously so saved login can be read before drawing.. This value or token is interpreted with the adjacent lines.
  11 |   // Initializes plugin bindings before SharedPreferences. Removing it can break startup.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 |   WidgetsFlutterBinding.ensureInitialized();
     | // Calls or declares WidgetsFlutterBinding.ensureInitialized with the shown arguments. Different inputs can change its result, selection or side effects.
  13 |   // Creates the one session shared by the app. A different baseUrl targets a separate backend.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 |   final session = Session();
     | // Initializes session from Session(). Changing that initial value changes what later reads and calculations receive.
  15 |   // Waits for the saved token and role. Skipping this leaves users signed out on restart.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  16 |   await session.restore();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  17 |   // Mounts the root widget with the restored session.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  18 |   runApp(JasTipGo(session: session));
     | // Calls or declares runApp with the shown arguments. Different inputs can change its result, selection or side effects.
  19 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
