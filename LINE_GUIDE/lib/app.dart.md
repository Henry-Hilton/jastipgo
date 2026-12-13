# lib/app.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/lib/app.dart)

370 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import 'package:flutter/material.dart';
     | // Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | import 'data.dart';
     | // Loads or exposes data.dart for this file. Moving the dependency requires updating this reference.
   4 | import 'widgets.dart';
     | // Loads or exposes widgets.dart for this file. Moving the dependency requires updating this reference.
   5 | import 'catalog.dart';
     | // Loads or exposes catalog.dart for this file. Moving the dependency requires updating this reference.
   6 | import 'trips.dart';
     | // Loads or exposes trips.dart for this file. Moving the dependency requires updating this reference.
   7 | import 'commerce.dart';
     | // Loads or exposes commerce.dart for this file. Moving the dependency requires updating this reference.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | // Owns the theme and switches between sign-in and authenticated screens.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | class JasTipGo extends StatelessWidget {
     | // Declares JasTipGo and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  11 |   const JasTipGo({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class JasTipGo extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
  12 |   final Session session;
     | // Continues the surrounding declaration or expression near const JasTipGo({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
  13 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  14 |   // Rebuilds when session state changes. Without this listener, login and logout may not update the screen.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 |   Widget build(BuildContext context) => ListenableBuilder(
     | // Continues the surrounding declaration or expression near // Rebuilds when session state changes. Without this listener, login and logout may n. This value or token is interpreted with the adjacent lines.
  16 |     listenable: session,
     | // Passes or defines listenable with session. The receiving widget, build tool or configuration reader uses that setting.
  17 |     builder: (context, _) => MaterialApp(
     | // Passes or defines builder with (context, _) => MaterialApp(. The receiving widget, build tool or configuration reader uses that setting.
  18 |       title: 'JasTipGo',
     | // Passes or defines title with 'JasTipGo'. The receiving widget, build tool or configuration reader uses that setting.
  19 |       debugShowCheckedModeBanner: false,
     | // Passes or defines debugShowCheckedModeBanner with false. The receiving widget, build tool or configuration reader uses that setting.
  20 |       theme: ThemeData(
     | // theme selects the visual theme or platform launch appearance.
  21 |         fontFamily: 'DM Sans',
     | // Passes or defines fontFamily with 'DM Sans'. The receiving widget, build tool or configuration reader uses that setting.
  22 |         useMaterial3: true,
     | // Passes or defines useMaterial3 with true. The receiving widget, build tool or configuration reader uses that setting.
  23 |         scaffoldBackgroundColor: paper,
     | // Passes or defines scaffoldBackgroundColor with paper. The receiving widget, build tool or configuration reader uses that setting.
  24 |         colorScheme: ColorScheme.fromSeed(seedColor: teal, surface: paper),
     | // Passes or defines colorScheme with ColorScheme.fromSeed(seedColor: teal, surface: paper). The receiving widget, build tool or configuration reader uses that setting.
  25 |         appBarTheme: const AppBarTheme(
     | // Passes or defines appBarTheme with const AppBarTheme(. The receiving widget, build tool or configuration reader uses that setting.
  26 |           backgroundColor: paper,
     | // Passes or defines backgroundColor with paper. The receiving widget, build tool or configuration reader uses that setting.
  27 |           foregroundColor: ink,
     | // Passes or defines foregroundColor with ink. The receiving widget, build tool or configuration reader uses that setting.
  28 |           centerTitle: false,
     | // Passes or defines centerTitle with false. The receiving widget, build tool or configuration reader uses that setting.
  29 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  30 |         textTheme: const TextTheme(
     | // Passes or defines textTheme with const TextTheme(. The receiving widget, build tool or configuration reader uses that setting.
  31 |           headlineLarge: TextStyle(
     | // Passes or defines headlineLarge with TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
  32 |             fontSize: 36,
     | // fontSize sets text size in logical pixels; larger type needs more space.
  33 |             fontWeight: FontWeight.w800,
     | // Passes or defines fontWeight with FontWeight.w800. The receiving widget, build tool or configuration reader uses that setting.
  34 |             color: ink,
     | // color sets the foreground or fill color for this element; choose enough contrast.
  35 |             letterSpacing: -1.3,
     | // Passes or defines letterSpacing with -1.3. The receiving widget, build tool or configuration reader uses that setting.
  36 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  37 |           headlineSmall: TextStyle(
     | // Passes or defines headlineSmall with TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
  38 |             fontSize: 24,
     | // fontSize sets text size in logical pixels; larger type needs more space.
  39 |             fontWeight: FontWeight.w700,
     | // Passes or defines fontWeight with FontWeight.w700. The receiving widget, build tool or configuration reader uses that setting.
  40 |             color: ink,
     | // color sets the foreground or fill color for this element; choose enough contrast.
  41 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  42 |           titleLarge: TextStyle(
     | // Passes or defines titleLarge with TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
  43 |             fontSize: 20,
     | // fontSize sets text size in logical pixels; larger type needs more space.
  44 |             fontWeight: FontWeight.w700,
     | // Passes or defines fontWeight with FontWeight.w700. The receiving widget, build tool or configuration reader uses that setting.
  45 |             color: ink,
     | // color sets the foreground or fill color for this element; choose enough contrast.
  46 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  47 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  48 |         inputDecorationTheme: InputDecorationTheme(
     | // Passes or defines inputDecorationTheme with InputDecorationTheme(. The receiving widget, build tool or configuration reader uses that setting.
  49 |           filled: true,
     | // Passes or defines filled with true. The receiving widget, build tool or configuration reader uses that setting.
  50 |           fillColor: Colors.white,
     | // Passes or defines fillColor with Colors.white. The receiving widget, build tool or configuration reader uses that setting.
  51 |           border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
     | // Passes or defines border with OutlineInputBorder(borderRadius: BorderRadius.circular(14)). The receiving widget, build tool or configuration reader uses that setting.
  52 |           enabledBorder: OutlineInputBorder(
     | // Passes or defines enabledBorder with OutlineInputBorder(. The receiving widget, build tool or configuration reader uses that setting.
  53 |             borderRadius: BorderRadius.circular(14),
     | // Passes or defines borderRadius with BorderRadius.circular(14). The receiving widget, build tool or configuration reader uses that setting.
  54 |             borderSide: const BorderSide(color: Color(0xFFD5DDD5)),
     | // Passes or defines borderSide with const BorderSide(color: Color(0xFFD5DDD5)). The receiving widget, build tool or configuration reader uses that setting.
  55 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  56 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  57 |         filledButtonTheme: FilledButtonThemeData(
     | // Passes or defines filledButtonTheme with FilledButtonThemeData(. The receiving widget, build tool or configuration reader uses that setting.
  58 |           style: FilledButton.styleFrom(
     | // Passes or defines style with FilledButton.styleFrom(. The receiving widget, build tool or configuration reader uses that setting.
  59 |             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
  60 |             backgroundColor: teal,
     | // Passes or defines backgroundColor with teal. The receiving widget, build tool or configuration reader uses that setting.
  61 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  62 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  63 |         cardTheme: CardThemeData(
     | // Passes or defines cardTheme with CardThemeData(. The receiving widget, build tool or configuration reader uses that setting.
  64 |           color: Colors.white,
     | // color sets the foreground or fill color for this element; choose enough contrast.
  65 |           elevation: 0,
     | // Passes or defines elevation with 0. The receiving widget, build tool or configuration reader uses that setting.
  66 |           shape: RoundedRectangleBorder(
     | // Passes or defines shape with RoundedRectangleBorder(. The receiving widget, build tool or configuration reader uses that setting.
  67 |             borderRadius: BorderRadius.circular(20),
     | // Passes or defines borderRadius with BorderRadius.circular(20). The receiving widget, build tool or configuration reader uses that setting.
  68 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  69 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  70 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  71 |       // Recreate the navigator when identity or role changes, clearing protected pages.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  72 |       key: ValueKey('${session.userId}:${session.role}'),
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
  73 |       home: session.user == null
     | // Passes or defines home with session.user == null. The receiving widget, build tool or configuration reader uses that setting.
  74 |           ? AuthScreen(session: session)
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  75 |           : HomeScreen(session: session),
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  76 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  77 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  78 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  79 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  80 | // Shows the sign-in or registration form. StatefulWidget preserves inputs while the form rebuilds.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  81 | class AuthScreen extends StatefulWidget {
     | // Declares AuthScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  82 |   const AuthScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class AuthScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
  83 |   final Session session;
     | // Continues the surrounding declaration or expression near const AuthScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
  84 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  85 |   State<AuthScreen> createState() => _AuthScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  86 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  87 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  88 | class _AuthScreenState extends State<AuthScreen> {
     | // Declares _AuthScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  89 |   final _form = GlobalKey<FormState>();
     | // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later reads and calculations receive.
  90 |   final _name = TextEditingController();
     | // Initializes _name from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
  91 |   final _email = TextEditingController();
     | // Initializes _email from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
  92 |   final _password = TextEditingController();
     | // Initializes _password from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
  93 |   bool _register = false;
     | // Initializes _register from false. Changing that initial value changes what later reads and calculations receive.
  94 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
  95 |   String? _error;
     | // Continues the surrounding declaration or expression near bool _busy = false;. This value or token is interpreted with the adjacent lines.
  96 |   // Validates inputs and calls the chosen auth action. UI validation cannot replace server checks.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  97 |   Future<void> _submit() async {
     | // Continues the surrounding declaration or expression near // Validates inputs and calls the chosen auth action. UI validation cannot replace se. This value or token is interpreted with the adjacent lines.
  98 |     if (!_form.currentState!.validate()) return;
     | // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the test changes when this path runs.
  99 |     setState(() {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 100 |       _busy = true;
     | // Updates _busy using true. Later reads see this changed value.
 101 |       _error = null;
     | // Updates _error using null. Later reads see this changed value.
 102 |     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 103 |     try {
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 104 |       await widget.session.authenticate(_register ? 'register' : 'login', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 105 |         'name': _name.text.trim(),
     | // Sets the name object or request field to _name.text.trim(). A renamed wire key must match the code that reads it.
 106 |         'email': _email.text.trim(),
     | // Sets the email object or request field to _email.text.trim(). A renamed wire key must match the code that reads it.
 107 |         'password': _password.text,
     | // Sets the password object or request field to _password.text. A renamed wire key must match the code that reads it.
 108 |       });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 109 |     } catch (error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 110 |       if (mounted) setState(() => _error = '$error');
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 111 |     } finally {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 112 |       if (mounted) setState(() => _busy = false);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 113 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 114 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 115 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 116 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 117 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 118 |     _name.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 119 |     _email.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 120 |     _password.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 121 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 122 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 123 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 124 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 125 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 126 |     body: Center(
     | // Passes or defines body with Center(. The receiving widget, build tool or configuration reader uses that setting.
 127 |       child: SingleChildScrollView(
     | // Passes or defines child with SingleChildScrollView(. The receiving widget, build tool or configuration reader uses that setting.
 128 |         padding: const EdgeInsets.all(24),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 129 |         child: ConstrainedBox(
     | // Passes or defines child with ConstrainedBox(. The receiving widget, build tool or configuration reader uses that setting.
 130 |           constraints: const BoxConstraints(maxWidth: 440),
     | // Passes or defines constraints with const BoxConstraints(maxWidth: 440). The receiving widget, build tool or configuration reader uses that setting.
 131 |           child: Form(
     | // Passes or defines child with Form(. The receiving widget, build tool or configuration reader uses that setting.
 132 |             key: _form,
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
 133 |             child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 134 |               crossAxisAlignment: CrossAxisAlignment.stretch,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.stretch. The receiving widget, build tool or configuration reader uses that setting.
 135 |               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 136 |                 const Icon(Icons.shopping_bag_outlined, color: teal, size: 64),
     | // Continues the surrounding declaration or expression near children: [. This value or token is interpreted with the adjacent lines.
 137 |                 const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near const Icon(Icons.shopping_bag_outlined, color: teal, size: 64),. This value or token is interpreted with the adjacent lines.
 138 |                 Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 139 |                   'JasTipGo',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 140 |                   textAlign: TextAlign.center,
     | // Passes or defines textAlign with TextAlign.center. The receiving widget, build tool or configuration reader uses that setting.
 141 |                   style: Theme.of(context).textTheme.headlineLarge,
     | // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The receiving widget, build tool or configuration reader uses that setting.
 142 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 143 |                 const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 144 |                 const Text(
     | // Continues the surrounding declaration or expression near const SizedBox(height: 8),. This value or token is interpreted with the adjacent lines.
 145 |                   'Titip dari mana saja.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 146 |                   textAlign: TextAlign.center,
     | // Passes or defines textAlign with TextAlign.center. The receiving widget, build tool or configuration reader uses that setting.
 147 |                   style: TextStyle(fontSize: 18, color: teal),
     | // Passes or defines style with TextStyle(fontSize: 18, color: teal). The receiving widget, build tool or configuration reader uses that setting.
 148 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 149 |                 const SizedBox(height: 40),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 150 |                 Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 151 |                   _register ? 'Buat akun' : 'Selamat datang kembali',
     | // Continues the surrounding declaration or expression near Text(. This value or token is interpreted with the adjacent lines.
 152 |                   style: Theme.of(context).textTheme.headlineSmall,
     | // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The receiving widget, build tool or configuration reader uses that setting.
 153 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 154 |                 const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 155 |                 if (_register) Input(_name, 'Nama lengkap'),
     | // Runs the following branch when _register) Input(_name, 'Nama lengkap' is satisfied. Changing the test changes when this path runs.
 156 |                 Input(
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 157 |                   _email,
     | // Continues the surrounding declaration or expression near Input(. This value or token is interpreted with the adjacent lines.
 158 |                   'Email',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 159 |                   validator: (value) =>
     | // validator decides which input is rejected in the form; PHP still validates the submitted value.
 160 |                       RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
     | // Calls or declares RegExp with the shown arguments. Different inputs can change its result, selection or side effects.
 161 |                           .hasMatch(value?.trim() ?? '')
     | // Calls or declares .hasMatch with the shown arguments. Different inputs can change its result, selection or side effects.
 162 |                       ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 163 |                       : 'Masukkan email yang valid',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 164 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 165 |                 Input(
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 166 |                   _password,
     | // Continues the surrounding declaration or expression near Input(. This value or token is interpreted with the adjacent lines.
 167 |                   'Password',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 168 |                   secret: true,
     | // Passes or defines secret with true. The receiving widget, build tool or configuration reader uses that setting.
 169 |                   validator: (value) =>
     | // validator decides which input is rejected in the form; PHP still validates the submitted value.
 170 |                       (value?.length ?? 0) < (_register ? 8 : 1)
     | // Continues the surrounding declaration or expression near validator: (value) =>. This value or token is interpreted with the adjacent lines.
 171 |                       ? 'Password minimal ${_register ? 8 : 1} karakter'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 172 |                       : null,
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 173 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 174 |                 if (_error != null)
     | // Runs the following branch when _error != null is satisfied. Changing the test changes when this path runs.
 175 |                   Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 176 |                     _error!,
     | // Continues the surrounding declaration or expression near Text(. This value or token is interpreted with the adjacent lines.
 177 |                     style: TextStyle(
     | // Passes or defines style with TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
 178 |                       color: Theme.of(context).colorScheme.error,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 179 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 180 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 181 |                 SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 182 |                   busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 183 |                   onPressed: _submit,
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 184 |                   label: _register ? 'Daftar' : 'Masuk',
     | // Passes or defines label with _register ? 'Daftar' : 'Masuk'. The receiving widget, build tool or configuration reader uses that setting.
 185 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 186 |                 TextButton(
     | // Calls or declares TextButton with the shown arguments. Different inputs can change its result, selection or side effects.
 187 |                   onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 188 |                       ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 189 |                       : () => setState(() {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 190 |                           _register = !_register;
     | // Updates _register using !_register. Later reads see this changed value.
 191 |                           _error = null;
     | // Updates _error using null. Later reads see this changed value.
 192 |                         }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 193 |                   child: Text(
     | // Passes or defines child with Text(. The receiving widget, build tool or configuration reader uses that setting.
 194 |                     _register
     | // Continues the surrounding declaration or expression near child: Text(. This value or token is interpreted with the adjacent lines.
 195 |                         ? 'Sudah punya akun? Masuk'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 196 |                         : 'Belum punya akun? Daftar',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 197 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 198 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 199 |               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 200 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 201 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 202 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 203 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 204 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 205 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 206 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 207 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 208 | // Shows role-specific navigation within the same account.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 209 | class HomeScreen extends StatefulWidget {
     | // Declares HomeScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 210 |   const HomeScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class HomeScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 211 |   final Session session;
     | // Continues the surrounding declaration or expression near const HomeScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
 212 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 213 |   State<HomeScreen> createState() => _HomeScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 214 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 215 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 216 | class _HomeScreenState extends State<HomeScreen> {
     | // Declares _HomeScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 217 |   int _index = 0;
     | // Initializes _index from 0. Changing that initial value changes what later reads and calculations receive.
 218 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 219 |   Widget build(BuildContext context) {
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 220 |     final session = widget.session;
     | // Initializes session from widget.session. Changing that initial value changes what later reads and calculations receive.
 221 |     final pages = [
     | // Initializes pages from [. Changing that initial value changes what later reads and calculations receive.
 222 |       CatalogScreen(session: session),
     | // Calls or declares CatalogScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 223 |       TripsScreen(session: session),
     | // Calls or declares TripsScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 224 |       OrdersScreen(session: session),
     | // Calls or declares OrdersScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 225 |       WalletScreen(session: session),
     | // Calls or declares WalletScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 226 |     ];
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 227 |     return Scaffold(
     | // Exits this function or callback with Scaffold(. Its caller uses this return value or depends on the early exit.
 228 |       appBar: AppBar(
     | // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration reader uses that setting.
 229 |         title: const Text(
     | // Passes or defines title with const Text(. The receiving widget, build tool or configuration reader uses that setting.
 230 |           'JasTipGo',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 231 |           style: TextStyle(fontWeight: FontWeight.w800),
     | // Passes or defines style with TextStyle(fontWeight: FontWeight.w800). The receiving widget, build tool or configuration reader uses that setting.
 232 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 233 |         actions: [
     | // Passes or defines actions with [. The receiving widget, build tool or configuration reader uses that setting.
 234 |           IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
 235 |             tooltip: 'Aktivitas',
     | // Passes or defines tooltip with 'Aktivitas'. The receiving widget, build tool or configuration reader uses that setting.
 236 |             onPressed: () => openPage(context, InboxScreen(session: session)),
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 237 |             icon: const Icon(Icons.notifications_none),
     | // Passes or defines icon with const Icon(Icons.notifications_none). The receiving widget, build tool or configuration reader uses that setting.
 238 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 239 |           if (!session.isSeller)
     | // Runs the following branch when !session.isSeller is satisfied. Changing the test changes when this path runs.
 240 |             IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
 241 |               tooltip: 'Keranjang',
     | // Passes or defines tooltip with 'Keranjang'. The receiving widget, build tool or configuration reader uses that setting.
 242 |               onPressed: () => openPage(context, CartScreen(session: session)),
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 243 |               icon: const Icon(Icons.shopping_bag_outlined),
     | // Passes or defines icon with const Icon(Icons.shopping_bag_outlined). The receiving widget, build tool or configuration reader uses that setting.
 244 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 245 |           const SizedBox(width: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 246 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 247 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 248 |       drawer: Drawer(
     | // Passes or defines drawer with Drawer(. The receiving widget, build tool or configuration reader uses that setting.
 249 |         child: SafeArea(
     | // Passes or defines child with SafeArea(. The receiving widget, build tool or configuration reader uses that setting.
 250 |           child: ListView(
     | // Passes or defines child with ListView(. The receiving widget, build tool or configuration reader uses that setting.
 251 |             padding: const EdgeInsets.all(20),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 252 |             children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 253 |               const SizedBox(height: 20),
     | // Continues the surrounding declaration or expression near children: [. This value or token is interpreted with the adjacent lines.
 254 |               const Icon(Icons.account_circle_outlined, size: 56, color: teal),
     | // Continues the surrounding declaration or expression near const SizedBox(height: 20),. This value or token is interpreted with the adjacent lines.
 255 |               const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near const Icon(Icons.account_circle_outlined, size: 56, color: teal),. This value or token is interpreted with the adjacent lines.
 256 |               Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 257 |                 session.user!.string('name'),
     | // Continues the surrounding declaration or expression near Text(. This value or token is interpreted with the adjacent lines.
 258 |                 style: Theme.of(context).textTheme.titleLarge,
     | // Passes or defines style with Theme.of(context).textTheme.titleLarge. The receiving widget, build tool or configuration reader uses that setting.
 259 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 260 |               Text(session.user!.string('email')),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 261 |               const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near Text(session.user!.string('email')),. This value or token is interpreted with the adjacent lines.
 262 |               Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 263 |                 'Peran aktif · ${session.isSeller ? 'Jastiper' : 'Penitip'}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 264 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 265 |               const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 266 |               FilledButton.tonalIcon(
     | // Calls or declares FilledButton.tonalIcon with the shown arguments. Different inputs can change its result, selection or side effects.
 267 |                 onPressed: () async => session.switchRole(),
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 268 |                 icon: const Icon(Icons.swap_horiz),
     | // Passes or defines icon with const Icon(Icons.swap_horiz). The receiving widget, build tool or configuration reader uses that setting.
 269 |                 label: Text(
     | // Passes or defines label with Text(. The receiving widget, build tool or configuration reader uses that setting.
 270 |                   'Jadi ${session.isSeller ? 'Penitip' : 'Jastiper'}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 271 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 272 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 273 |               const Divider(height: 40),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 274 |               ListTile(
     | // Calls or declares ListTile with the shown arguments. Different inputs can change its result, selection or side effects.
 275 |                 leading: const Icon(Icons.logout),
     | // Passes or defines leading with const Icon(Icons.logout). The receiving widget, build tool or configuration reader uses that setting.
 276 |                 title: const Text('Keluar'),
     | // Passes or defines title with const Text('Keluar'). The receiving widget, build tool or configuration reader uses that setting.
 277 |                 onTap: () async {
     | // Passes or defines onTap with () async {. The receiving widget, build tool or configuration reader uses that setting.
 278 |                   await perform(context, session.logout);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 279 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 280 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 281 |               const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 282 |               SelectableText(
     | // Calls or declares SelectableText with the shown arguments. Different inputs can change its result, selection or side effects.
 283 |                 session.baseUrl,
     | // Continues the surrounding declaration or expression near SelectableText(. This value or token is interpreted with the adjacent lines.
 284 |                 style: const TextStyle(fontSize: 12),
     | // Passes or defines style with const TextStyle(fontSize: 12). The receiving widget, build tool or configuration reader uses that setting.
 285 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 286 |               const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 287 |               const Text(
     | // Continues the surrounding declaration or expression near const SizedBox(height: 16),. This value or token is interpreted with the adjacent lines.
 288 |                 'Peta © OpenStreetMap contributors',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 289 |                 style: TextStyle(fontSize: 12),
     | // Passes or defines style with TextStyle(fontSize: 12). The receiving widget, build tool or configuration reader uses that setting.
 290 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 291 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 292 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 293 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 294 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 295 |       body: pages[_index],
     | // Passes or defines body with pages[_index]. The receiving widget, build tool or configuration reader uses that setting.
 296 |       bottomNavigationBar: NavigationBar(
     | // Passes or defines bottomNavigationBar with NavigationBar(. The receiving widget, build tool or configuration reader uses that setting.
 297 |         selectedIndex: _index,
     | // Passes or defines selectedIndex with _index. The receiving widget, build tool or configuration reader uses that setting.
 298 |         onDestinationSelected: (value) => setState(() => _index = value),
     | // Passes or defines onDestinationSelected with (value) => setState(() => _index = value). The receiving widget, build tool or configuration reader uses that setting.
 299 |         destinations: const [
     | // Passes or defines destinations with const [. The receiving widget, build tool or configuration reader uses that setting.
 300 |           NavigationDestination(
     | // Calls or declares NavigationDestination with the shown arguments. Different inputs can change its result, selection or side effects.
 301 |             icon: Icon(Icons.explore_outlined),
     | // Passes or defines icon with Icon(Icons.explore_outlined). The receiving widget, build tool or configuration reader uses that setting.
 302 |             selectedIcon: Icon(Icons.explore),
     | // Passes or defines selectedIcon with Icon(Icons.explore). The receiving widget, build tool or configuration reader uses that setting.
 303 |             label: 'Katalog',
     | // Passes or defines label with 'Katalog'. The receiving widget, build tool or configuration reader uses that setting.
 304 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 305 |           NavigationDestination(
     | // Calls or declares NavigationDestination with the shown arguments. Different inputs can change its result, selection or side effects.
 306 |             icon: Icon(Icons.flight_takeoff),
     | // Passes or defines icon with Icon(Icons.flight_takeoff). The receiving widget, build tool or configuration reader uses that setting.
 307 |             label: 'Trip',
     | // Passes or defines label with 'Trip'. The receiving widget, build tool or configuration reader uses that setting.
 308 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 309 |           NavigationDestination(
     | // Calls or declares NavigationDestination with the shown arguments. Different inputs can change its result, selection or side effects.
 310 |             icon: Icon(Icons.receipt_long_outlined),
     | // Passes or defines icon with Icon(Icons.receipt_long_outlined). The receiving widget, build tool or configuration reader uses that setting.
 311 |             label: 'Pesanan',
     | // Passes or defines label with 'Pesanan'. The receiving widget, build tool or configuration reader uses that setting.
 312 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 313 |           NavigationDestination(
     | // Calls or declares NavigationDestination with the shown arguments. Different inputs can change its result, selection or side effects.
 314 |             icon: Icon(Icons.account_balance_wallet_outlined),
     | // Passes or defines icon with Icon(Icons.account_balance_wallet_outlined). The receiving widget, build tool or configuration reader uses that setting.
 315 |             label: 'Saldo',
     | // Passes or defines label with 'Saldo'. The receiving widget, build tool or configuration reader uses that setting.
 316 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 317 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 318 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 319 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 320 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 321 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 322 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 323 | // Loads notifications and lets the current user mark them as read.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 324 | class InboxScreen extends StatelessWidget {
     | // Declares InboxScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 325 |   const InboxScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class InboxScreen extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
 326 |   final Session session;
     | // Continues the surrounding declaration or expression near const InboxScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
 327 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 328 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 329 |     appBar: AppBar(title: const Text('Aktivitas')),
     | // Passes or defines appBar with AppBar(title: const Text('Aktivitas')). The receiving widget, build tool or configuration reader uses that setting.
 330 |     body: DataView(
     | // Passes or defines body with DataView(. The receiving widget, build tool or configuration reader uses that setting.
 331 |       load: () => session.request('inbox'),
     | // Passes or defines load with () => session.request('inbox'). The receiving widget, build tool or configuration reader uses that setting.
 332 |       builder: (data, reload) {
     | // Passes or defines builder with (data, reload) {. The receiving widget, build tool or configuration reader uses that setting.
 333 |         final rows = records(data);
     | // Initializes rows from records(data). Changing that initial value changes what later reads and calculations receive.
 334 |         return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
 335 |           children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 336 |             if (rows.isNotEmpty)
     | // Runs the following branch when rows.isNotEmpty is satisfied. Changing the test changes when this path runs.
 337 |               Align(
     | // Calls or declares Align with the shown arguments. Different inputs can change its result, selection or side effects.
 338 |                 alignment: Alignment.centerRight,
     | // Passes or defines alignment with Alignment.centerRight. The receiving widget, build tool or configuration reader uses that setting.
 339 |                 child: TextButton(
     | // Passes or defines child with TextButton(. The receiving widget, build tool or configuration reader uses that setting.
 340 |                   onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 341 |                     if (await perform(context, () async {
     | // Runs the following branch when await perform(context, ( is satisfied. Changing the test changes when this path runs.
 342 |                       await session.request('read_inbox');
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 343 |                     })) {
     | // Continues the surrounding declaration or expression near await session.request('read_inbox');. This value or token is interpreted with the adjacent lines.
 344 |                       reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 345 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 346 |                   },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 347 |                   child: const Text('Tandai semua dibaca'),
     | // Passes or defines child with const Text('Tandai semua dibaca'). The receiving widget, build tool or configuration reader uses that setting.
 348 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 349 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 350 |             if (rows.isEmpty) const EmptyState('Belum ada aktivitas.'),
     | // Runs the following branch when rows.isEmpty) const EmptyState('Belum ada aktivitas.' is satisfied. Changing the test changes when this path runs.
 351 |             ...rows.map(
     | // Calls or declares ...rows.map with the shown arguments. Different inputs can change its result, selection or side effects.
 352 |               (row) => Card(
     | // Continues the surrounding declaration or expression near ...rows.map(. This value or token is interpreted with the adjacent lines.
 353 |                 child: ListTile(
     | // Passes or defines child with ListTile(. The receiving widget, build tool or configuration reader uses that setting.
 354 |                   leading: Icon(
     | // Passes or defines leading with Icon(. The receiving widget, build tool or configuration reader uses that setting.
 355 |                     row.number('is_read') == 0
     | // Calls or declares row.number with the shown arguments. Different inputs can change its result, selection or side effects.
 356 |                         ? Icons.notifications_active_outlined
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 357 |                         : Icons.notifications_none,
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 358 |                     color: teal,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 359 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 360 |                   title: Text(row.string('message')),
     | // Passes or defines title with Text(row.string('message')). The receiving widget, build tool or configuration reader uses that setting.
 361 |                   subtitle: Text(row.string('created_at')),
     | // Passes or defines subtitle with Text(row.string('created_at')). The receiving widget, build tool or configuration reader uses that setting.
 362 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 363 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 364 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 365 |           ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 366 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 367 |       },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 368 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 369 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 370 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
