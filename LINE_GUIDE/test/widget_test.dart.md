# test/widget_test.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/test/widget_test.dart)

126 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import 'dart:convert';
     | // Loads or exposes dart:convert for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | import 'package:flutter/material.dart';
     | // Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires updating this reference.
   4 | import 'package:flutter_test/flutter_test.dart';
     | // Loads or exposes package:flutter_test/flutter_test.dart for this file. Moving the dependency requires updating this reference.
   5 | import 'package:http/http.dart' as http;
     | // Loads or exposes package:http/http.dart for this file. Moving the dependency requires updating this reference.
   6 | import 'package:http/testing.dart';
     | // Loads or exposes package:http/testing.dart for this file. Moving the dependency requires updating this reference.
   7 | import 'package:shared_preferences/shared_preferences.dart';
     | // Loads or exposes package:shared_preferences/shared_preferences.dart for this file. Moving the dependency requires updating this reference.
   8 | import 'package:jastipgo/app.dart';
     | // Loads or exposes package:jastipgo/app.dart for this file. Moving the dependency requires updating this reference.
   9 | import 'package:jastipgo/data.dart';
     | // Loads or exposes package:jastipgo/data.dart for this file. Moving the dependency requires updating this reference.
  10 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  11 | void main() {
     | // Provides void main() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  12 |   setUp(() => SharedPreferences.setMockInitialValues({}));
     | // Calls or declares setUp with the shown arguments. Different inputs can change its result, selection or side effects.
  13 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  14 |   // Verifies invalid auth fields are rejected before network requests.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 |   testWidgets('Login and registration validate before contacting server', (
     | // Calls or declares testWidgets with the shown arguments. Different inputs can change its result, selection or side effects.
  16 |     tester,
     | // Continues the surrounding declaration or expression near testWidgets('Login and registration validate before contacting server', (. This value or token is interpreted with the adjacent lines.
  17 |   ) async {
     | // Continues the surrounding declaration or expression near tester,. This value or token is interpreted with the adjacent lines.
  18 |     var calls = 0;
     | // Initializes calls from 0. Changing that initial value changes what later reads and calculations receive.
  19 |     final session = Session(
     | // Initializes session from Session(. Changing that initial value changes what later reads and calculations receive.
  20 |       // Stubs the API here so the widget test can run offline and inspect requests.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 |       client: MockClient((request) async {
     | // Passes or defines client with MockClient((request) async {. The receiving widget, build tool or configuration reader uses that setting.
  22 |         calls++;
     | // Updates calls using the operation shown. Later reads see this changed value.
  23 |         return http.Response('{}', 500);
     | // Exits this function or callback with http.Response('{}', 500). Its caller uses this return value or depends on the early exit.
  24 |       }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  25 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  26 |     await tester.pumpWidget(JasTipGo(session: session));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  27 |     expect(find.text('JasTipGo'), findsOneWidget);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  28 |     await tester.tap(find.text('Masuk'));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  29 |     await tester.pumpAndSettle();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  30 |     expect(find.text('Masukkan email yang valid'), findsOneWidget);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  31 |     expect(calls, 0);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  32 |     await tester.ensureVisible(find.text('Belum punya akun? Daftar'));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  33 |     await tester.tap(find.text('Belum punya akun? Daftar'));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  34 |     await tester.pumpAndSettle();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  35 |     expect(find.text('Nama lengkap'), findsOneWidget);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  36 |     expect(find.text('Buat akun'), findsOneWidget);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  37 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  38 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  39 |   test(
     | // Calls or declares test with the shown arguments. Different inputs can change its result, selection or side effects.
  40 |     'Session persists identity and role, restores auto-login, clears on 401',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  41 |     () async {
     | // Continues the surrounding declaration or expression near 'Session persists identity and role, restores auto-login, clears on 401',. This value or token is interpreted with the adjacent lines.
  42 |       final session = Session(
     | // Initializes session from Session(. Changing that initial value changes what later reads and calculations receive.
  43 |         // Stubs the API here so the widget test can run offline and inspect requests.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  44 |         client: MockClient((request) async {
     | // Passes or defines client with MockClient((request) async {. The receiving widget, build tool or configuration reader uses that setting.
  45 |           final data = jsonDecode(request.body);
     | // Initializes data from jsonDecode(request.body). Changing that initial value changes what later reads and calculations receive.
  46 |           if (data['action'] == 'login') {
     | // Runs the following branch when data['action'] == 'login' is satisfied. Changing the test changes when this path runs.
  47 |             return http.Response(
     | // Exits this function or callback with http.Response(. Its caller uses this return value or depends on the early exit.
  48 |               jsonEncode({
     | // Calls or declares jsonEncode with the shown arguments. Different inputs can change its result, selection or side effects.
  49 |                 'result': 'success',
     | // Sets the result object or request field to 'success'. A renamed wire key must match the code that reads it.
  50 |                 'data': {
     | // Sets the data object or request field to {. A renamed wire key must match the code that reads it.
  51 |                   'token': 'abc',
     | // Sets the token object or request field to 'abc'. A renamed wire key must match the code that reads it.
  52 |                   'user': {
     | // Sets the user object or request field to {. A renamed wire key must match the code that reads it.
  53 |                     'id': 9,
     | // Sets the id object or request field to 9. A renamed wire key must match the code that reads it.
  54 |                     'name': 'Test',
     | // Sets the name object or request field to 'Test'. A renamed wire key must match the code that reads it.
  55 |                     'email': 'test@example.com',
     | // Sets the email object or request field to 'test@example.com'. A renamed wire key must match the code that reads it.
  56 |                     'balance': 0,
     | // Sets the balance object or request field to 0. A renamed wire key must match the code that reads it.
  57 |                   },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  58 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  59 |               }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  60 |               200,
     | // Continues the surrounding declaration or expression near }),. This value or token is interpreted with the adjacent lines.
  61 |             );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  62 |           }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  63 |           return http.Response(
     | // Exits this function or callback with http.Response(. Its caller uses this return value or depends on the early exit.
  64 |             jsonEncode({'result': 'error', 'message': 'expired'}),
     | // Calls or declares jsonEncode with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |             401,
     | // Continues the surrounding declaration or expression near jsonEncode({'result': 'error', 'message': 'expired'}),. This value or token is interpreted with the adjacent lines.
  66 |           );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  67 |         }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  68 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  69 |       await session.authenticate('login', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  70 |         'email': 'test@example.com',
     | // Sets the email object or request field to 'test@example.com'. A renamed wire key must match the code that reads it.
  71 |         'password': 'password',
     | // Sets the password object or request field to 'password'. A renamed wire key must match the code that reads it.
  72 |       });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  73 |       await session.switchRole();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  74 |       final restored = Session();
     | // Initializes restored from Session(). Changing that initial value changes what later reads and calculations receive.
  75 |       await restored.restore();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  76 |       expect(restored.userId, 9);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  77 |       expect(restored.isSeller, isTrue);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  78 |       expect(restored.token, 'abc');
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  79 |       await expectLater(session.request('me'), throwsA(isA<ApiException>()));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  80 |       expect(session.user, isNull);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  81 |       expect((await SharedPreferences.getInstance()).getInt('user_id'), isNull);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
  82 |       restored.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
  83 |       session.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
  84 |     },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  85 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  86 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  87 |   // Verifies the product grid can render backend-shaped data on a narrow screen.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  88 |   testWidgets('Catalog displays data and survives narrow screens', (
     | // Calls or declares testWidgets with the shown arguments. Different inputs can change its result, selection or side effects.
  89 |     tester,
     | // Continues the surrounding declaration or expression near testWidgets('Catalog displays data and survives narrow screens', (. This value or token is interpreted with the adjacent lines.
  90 |   ) async {
     | // Continues the surrounding declaration or expression near tester,. This value or token is interpreted with the adjacent lines.
  91 |     tester.view.physicalSize = const Size(390, 844);
     | // Updates tester.view.physicalSize using const Size(390, 844). Later reads see this changed value.
  92 |     tester.view.devicePixelRatio = 1;
     | // Updates tester.view.devicePixelRatio using 1. Later reads see this changed value.
  93 |     addTearDown(tester.view.resetPhysicalSize);
     | // Calls or declares addTearDown with the shown arguments. Different inputs can change its result, selection or side effects.
  94 |     addTearDown(tester.view.resetDevicePixelRatio);
     | // Calls or declares addTearDown with the shown arguments. Different inputs can change its result, selection or side effects.
  95 |     final session = Session(
     | // Initializes session from Session(. Changing that initial value changes what later reads and calculations receive.
  96 |       // Stubs the API here so the widget test can run offline and inspect requests.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  97 |       client: MockClient((request) async {
     | // Passes or defines client with MockClient((request) async {. The receiving widget, build tool or configuration reader uses that setting.
  98 |         final action = jsonDecode(request.body)['action'];
     | // Initializes action from jsonDecode(request.body)['action']. Changing that initial value changes what later reads and calculations receive.
  99 |         final data = action == 'categories'
     | // Initializes data from action == 'categories'. Changing that initial value changes what later reads and calculations receive.
 100 |             ? [
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 101 |                 {'id': 1, 'name': 'Kuliner'},
     | // Continues the surrounding declaration or expression near ? [. This value or token is interpreted with the adjacent lines.
 102 |               ]
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 103 |             : [
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 104 |                 {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 105 |                   'id': 1,
     | // Sets the id object or request field to 1. A renamed wire key must match the code that reads it.
 106 |                   'name': 'Tokyo Banana',
     | // Sets the name object or request field to 'Tokyo Banana'. A renamed wire key must match the code that reads it.
 107 |                   'price': 150000,
     | // price represents the price in whole rupiah; checkout uses current server prices and saves an order snapshot.
 108 |                   'stock': 8,
     | // stock sets the available unit count; checkout holds row locks before decreasing it.
 109 |                   'trip_name': 'Tokyo November',
     | // Sets the trip_name object or request field to 'Tokyo November'. A renamed wire key must match the code that reads it.
 110 |                   'photo': '',
     | // Sets the photo object or request field to ''. A renamed wire key must match the code that reads it.
 111 |                   'categories': [],
     | // Sets the categories object or request field to []. A renamed wire key must match the code that reads it.
 112 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 113 |               ];
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 114 |         return http.Response(
     | // Exits this function or callback with http.Response(. Its caller uses this return value or depends on the early exit.
 115 |           jsonEncode({'result': 'success', 'data': data}),
     | // Calls or declares jsonEncode with the shown arguments. Different inputs can change its result, selection or side effects.
 116 |           200,
     | // Continues the surrounding declaration or expression near jsonEncode({'result': 'success', 'data': data}),. This value or token is interpreted with the adjacent lines.
 117 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 118 |       }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 119 |     )..user = {'id': 1, 'name': 'Henry', 'email': 'henry@example.com'};
     | // Continues the surrounding declaration or expression near }),. This value or token is interpreted with the adjacent lines.
 120 |     await tester.pumpWidget(JasTipGo(session: session));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 121 |     await tester.pumpAndSettle();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 122 |     expect(find.text('Tokyo Banana'), findsOneWidget);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
 123 |     expect(find.text('Stok 8'), findsOneWidget);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
 124 |     expect(tester.takeException(), isNull);
     | // Calls or declares expect with the shown arguments. Different inputs can change its result, selection or side effects.
 125 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 126 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
