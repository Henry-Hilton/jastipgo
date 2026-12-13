// Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires
// updating this reference.
import 'package:flutter/material.dart';

// Loads or exposes data.dart for this file. Moving the dependency requires updating this
// reference.
import 'data.dart';
// Loads or exposes widgets.dart for this file. Moving the dependency requires updating this
// reference.
import 'widgets.dart';
// Loads or exposes catalog.dart for this file. Moving the dependency requires updating this
// reference.
import 'catalog.dart';
// Loads or exposes trips.dart for this file. Moving the dependency requires updating this
// reference.
import 'trips.dart';
// Loads or exposes commerce.dart for this file. Moving the dependency requires updating this
// reference.
import 'commerce.dart';

// Owns the theme and switches between sign-in and authenticated screens.
class JasTipGo extends StatelessWidget {
  // Continues the surrounding declaration or expression near class JasTipGo extends
  // StatelessWidget {. This value or token is interpreted with the adjacent lines.
  const JasTipGo({super.key, required this.session});
  // Continues the surrounding declaration or expression near const JasTipGo({super.key, required
  // this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Rebuilds when session state changes. Without this listener, login and logout may not update the screen.
  Widget build(BuildContext context) => ListenableBuilder(
    // Passes or defines listenable with session. The receiving widget, build tool or
    // configuration reader uses that setting.
    listenable: session,
    // Passes or defines builder with (context, _) => MaterialApp(. The receiving widget, build
    // tool or configuration reader uses that setting.
    builder: (context, _) => MaterialApp(
      // Passes or defines title with 'JasTipGo'. The receiving widget, build tool or
      // configuration reader uses that setting.
      title: 'JasTipGo',
      // Passes or defines debugShowCheckedModeBanner with false. The receiving widget, build tool
      // or configuration reader uses that setting.
      debugShowCheckedModeBanner: false,
      // theme selects the visual theme or platform launch appearance.
      theme: ThemeData(
        // Passes or defines fontFamily with 'DM Sans'. The receiving widget, build tool or
        // configuration reader uses that setting.
        fontFamily: 'DM Sans',
        // Passes or defines useMaterial3 with true. The receiving widget, build tool or
        // configuration reader uses that setting.
        useMaterial3: true,
        // Passes or defines scaffoldBackgroundColor with paper. The receiving widget, build tool
        // or configuration reader uses that setting.
        scaffoldBackgroundColor: paper,
        // Passes or defines colorScheme with ColorScheme.fromSeed(seedColor: teal, surface:
        // paper). The receiving widget, build tool or configuration reader uses that setting.
        colorScheme: ColorScheme.fromSeed(seedColor: teal, surface: paper),
        // Passes or defines appBarTheme with const AppBarTheme(. The receiving widget, build tool
        // or configuration reader uses that setting.
        appBarTheme: const AppBarTheme(
          // Passes or defines backgroundColor with paper. The receiving widget, build tool or
          // configuration reader uses that setting.
          backgroundColor: paper,
          // Passes or defines foregroundColor with ink. The receiving widget, build tool or
          // configuration reader uses that setting.
          foregroundColor: ink,
          // Passes or defines centerTitle with false. The receiving widget, build tool or
          // configuration reader uses that setting.
          centerTitle: false,
        ),
        // Passes or defines textTheme with const TextTheme(. The receiving widget, build tool or
        // configuration reader uses that setting.
        textTheme: const TextTheme(
          // Passes or defines headlineLarge with TextStyle(. The receiving widget, build tool or
          // configuration reader uses that setting.
          headlineLarge: TextStyle(
            // fontSize sets text size in logical pixels; larger type needs more space.
            fontSize: 36,
            // Passes or defines fontWeight with FontWeight.w800. The receiving widget, build tool
            // or configuration reader uses that setting.
            fontWeight: FontWeight.w800,
            // color sets the foreground or fill color for this element; choose enough contrast.
            color: ink,
            // Passes or defines letterSpacing with -1.3. The receiving widget, build tool or
            // configuration reader uses that setting.
            letterSpacing: -1.3,
          ),
          // Passes or defines headlineSmall with TextStyle(. The receiving widget, build tool or
          // configuration reader uses that setting.
          headlineSmall: TextStyle(
            // fontSize sets text size in logical pixels; larger type needs more space.
            fontSize: 24,
            // Passes or defines fontWeight with FontWeight.w700. The receiving widget, build tool
            // or configuration reader uses that setting.
            fontWeight: FontWeight.w700,
            // color sets the foreground or fill color for this element; choose enough contrast.
            color: ink,
          ),
          // Passes or defines titleLarge with TextStyle(. The receiving widget, build tool or
          // configuration reader uses that setting.
          titleLarge: TextStyle(
            // fontSize sets text size in logical pixels; larger type needs more space.
            fontSize: 20,
            // Passes or defines fontWeight with FontWeight.w700. The receiving widget, build tool
            // or configuration reader uses that setting.
            fontWeight: FontWeight.w700,
            // color sets the foreground or fill color for this element; choose enough contrast.
            color: ink,
          ),
        ),
        // Passes or defines inputDecorationTheme with InputDecorationTheme(. The receiving
        // widget, build tool or configuration reader uses that setting.
        inputDecorationTheme: InputDecorationTheme(
          // Passes or defines filled with true. The receiving widget, build tool or configuration
          // reader uses that setting.
          filled: true,
          // Passes or defines fillColor with Colors.white. The receiving widget, build tool or
          // configuration reader uses that setting.
          fillColor: Colors.white,
          // Passes or defines border with OutlineInputBorder(borderRadius:
          // BorderRadius.circular(14)). The receiving widget, build tool or configuration reader
          // uses that setting.
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          // Passes or defines enabledBorder with OutlineInputBorder(. The receiving widget, build
          // tool or configuration reader uses that setting.
          enabledBorder: OutlineInputBorder(
            // Passes or defines borderRadius with BorderRadius.circular(14). The receiving
            // widget, build tool or configuration reader uses that setting.
            borderRadius: BorderRadius.circular(14),
            // Passes or defines borderSide with const BorderSide(color: Color(0xFFD5DDD5)). The
            // receiving widget, build tool or configuration reader uses that setting.
            borderSide: const BorderSide(color: Color(0xFFD5DDD5)),
          ),
        ),
        // Passes or defines filledButtonTheme with FilledButtonThemeData(. The receiving widget,
        // build tool or configuration reader uses that setting.
        filledButtonTheme: FilledButtonThemeData(
          // Passes or defines style with FilledButton.styleFrom(. The receiving widget, build
          // tool or configuration reader uses that setting.
          style: FilledButton.styleFrom(
            // padding sets space inside the widget boundary; increasing it reduces the room
            // available for content.
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            // Passes or defines backgroundColor with teal. The receiving widget, build tool or
            // configuration reader uses that setting.
            backgroundColor: teal,
          ),
        ),
        // Passes or defines cardTheme with CardThemeData(. The receiving widget, build tool or
        // configuration reader uses that setting.
        cardTheme: CardThemeData(
          // color sets the foreground or fill color for this element; choose enough contrast.
          color: Colors.white,
          // Passes or defines elevation with 0. The receiving widget, build tool or configuration
          // reader uses that setting.
          elevation: 0,
          // Passes or defines shape with RoundedRectangleBorder(. The receiving widget, build
          // tool or configuration reader uses that setting.
          shape: RoundedRectangleBorder(
            // Passes or defines borderRadius with BorderRadius.circular(20). The receiving
            // widget, build tool or configuration reader uses that setting.
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      // Recreate the navigator when identity or role changes, clearing protected pages.
      key: ValueKey('${session.userId}:${session.role}'),
      // Passes or defines home with session.user == null. The receiving widget, build tool or
      // configuration reader uses that setting.
      home: session.user == null
          // Continues the surrounding expression with this member, branch, condition or spread.
          // Read the line with the preceding expression before changing it.
          ? AuthScreen(session: session)
          // Continues the surrounding expression with this member, branch, condition or spread.
          // Read the line with the preceding expression before changing it.
          : HomeScreen(session: session),
    ),
  );
}

// Shows the sign-in or registration form. StatefulWidget preserves inputs while the form rebuilds.
class AuthScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class AuthScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const AuthScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const AuthScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<AuthScreen> createState() => _AuthScreenState();
}

// Declares _AuthScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _AuthScreenState extends State<AuthScreen> {
  // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later
  // reads and calculations receive.
  final _form = GlobalKey<FormState>();
  // Initializes _name from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _name = TextEditingController();
  // Initializes _email from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _email = TextEditingController();
  // Initializes _password from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _password = TextEditingController();
  // Initializes _register from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _register = false;
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  // Continues the surrounding declaration or expression near bool _busy = false;. This value or
  // token is interpreted with the adjacent lines.
  String? _error;
  // Validates inputs and calls the chosen auth action. UI validation cannot replace server checks.
  Future<void> _submit() async {
    // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the
    // test changes when this path runs.
    if (!_form.currentState!.validate()) return;
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    setState(() {
      // Updates _busy using true. Later reads see this changed value.
      _busy = true;
      // Updates _error using null. Later reads see this changed value.
      _error = null;
    });
    // Continues the surrounding declaration or expression near });. This value or token is
    // interpreted with the adjacent lines.
    try {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      await widget.session.authenticate(_register ? 'register' : 'login', {
        // Sets the name object or request field to _name.text.trim(). A renamed wire key must
        // match the code that reads it.
        'name': _name.text.trim(),
        // Sets the email object or request field to _email.text.trim(). A renamed wire key must
        // match the code that reads it.
        'email': _email.text.trim(),
        // Sets the password object or request field to _password.text. A renamed wire key must
        // match the code that reads it.
        'password': _password.text,
      });
    // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
    // what happens after a failed or skipped operation.
    } catch (error) {
      // Checks whether the widget/context still exists after asynchronous work. Removing the
      // guard risks updating a disposed screen.
      if (mounted) setState(() => _error = '$error');
    // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
    // what happens after a failed or skipped operation.
    } finally {
      // Checks whether the widget/context still exists after asynchronous work. Removing the
      // guard risks updating a disposed screen.
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _name.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _email.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _password.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines body with Center(. The receiving widget, build tool or configuration
    // reader uses that setting.
    body: Center(
      // Passes or defines child with SingleChildScrollView(. The receiving widget, build tool or
      // configuration reader uses that setting.
      child: SingleChildScrollView(
        // padding sets space inside the widget boundary; increasing it reduces the room available
        // for content.
        padding: const EdgeInsets.all(24),
        // Passes or defines child with ConstrainedBox(. The receiving widget, build tool or
        // configuration reader uses that setting.
        child: ConstrainedBox(
          // Passes or defines constraints with const BoxConstraints(maxWidth: 440). The receiving
          // widget, build tool or configuration reader uses that setting.
          constraints: const BoxConstraints(maxWidth: 440),
          // Passes or defines child with Form(. The receiving widget, build tool or configuration
          // reader uses that setting.
          child: Form(
            // key identifies the widget or operation for its caller; changing it can reset widget
            // state or break a retry.
            key: _form,
            // Passes or defines child with Column(. The receiving widget, build tool or
            // configuration reader uses that setting.
            child: Column(
              // Passes or defines crossAxisAlignment with CrossAxisAlignment.stretch. The
              // receiving widget, build tool or configuration reader uses that setting.
              crossAxisAlignment: CrossAxisAlignment.stretch,
              // Passes or defines children with [. The receiving widget, build tool or
              // configuration reader uses that setting.
              children: [
                // Continues the surrounding declaration or expression near children: [. This
                // value or token is interpreted with the adjacent lines.
                const Icon(Icons.shopping_bag_outlined, color: teal, size: 64),
                // Continues the surrounding declaration or expression near const
                // Icon(Icons.shopping_bag_outlined, color: teal, size: 64),. This value or token
                // is interpreted with the adjacent lines.
                const SizedBox(height: 12),
                // Calls or declares Text with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Text(
                  // Supplies this literal string to the surrounding expression. Changing it can
                  // alter displayed text, a URL, or a key read by another component.
                  'JasTipGo',
                  // Passes or defines textAlign with TextAlign.center. The receiving widget,
                  // build tool or configuration reader uses that setting.
                  textAlign: TextAlign.center,
                  // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The
                  // receiving widget, build tool or configuration reader uses that setting.
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                // Continues the surrounding declaration or expression near ),. This value or
                // token is interpreted with the adjacent lines.
                const SizedBox(height: 8),
                // Continues the surrounding declaration or expression near const SizedBox(height:
                // 8),. This value or token is interpreted with the adjacent lines.
                const Text(
                  // Supplies this literal string to the surrounding expression. Changing it can
                  // alter displayed text, a URL, or a key read by another component.
                  'Titip dari mana saja.',
                  // Passes or defines textAlign with TextAlign.center. The receiving widget,
                  // build tool or configuration reader uses that setting.
                  textAlign: TextAlign.center,
                  // Passes or defines style with TextStyle(fontSize: 18, color: teal). The
                  // receiving widget, build tool or configuration reader uses that setting.
                  style: TextStyle(fontSize: 18, color: teal),
                ),
                // Continues the surrounding declaration or expression near ),. This value or
                // token is interpreted with the adjacent lines.
                const SizedBox(height: 40),
                // Calls or declares Text with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Text(
                  // Continues the surrounding declaration or expression near Text(. This value or
                  // token is interpreted with the adjacent lines.
                  _register ? 'Buat akun' : 'Selamat datang kembali',
                  // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The
                  // receiving widget, build tool or configuration reader uses that setting.
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                // Continues the surrounding declaration or expression near ),. This value or
                // token is interpreted with the adjacent lines.
                const SizedBox(height: 24),
                // Runs the following branch when _register) Input(_name, 'Nama lengkap' is
                // satisfied. Changing the test changes when this path runs.
                if (_register) Input(_name, 'Nama lengkap'),
                // Calls or declares Input with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Input(
                  // Continues the surrounding declaration or expression near Input(. This value
                  // or token is interpreted with the adjacent lines.
                  _email,
                  // Supplies this literal string to the surrounding expression. Changing it can
                  // alter displayed text, a URL, or a key read by another component.
                  'Email',
                  // validator decides which input is rejected in the form; PHP still validates
                  // the submitted value.
                  validator: (value) =>
                      // Calls or declares RegExp with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                          // Calls or declares .hasMatch with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          .hasMatch(value?.trim() ?? '')
                      // Continues the surrounding expression with this member, branch, condition
                      // or spread. Read the line with the preceding expression before changing
                      // it.
                      ? null
                      // Continues the surrounding expression with this member, branch, condition
                      // or spread. Read the line with the preceding expression before changing
                      // it.
                      : 'Masukkan email yang valid',
                ),
                // Calls or declares Input with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Input(
                  // Continues the surrounding declaration or expression near Input(. This value
                  // or token is interpreted with the adjacent lines.
                  _password,
                  // Supplies this literal string to the surrounding expression. Changing it can
                  // alter displayed text, a URL, or a key read by another component.
                  'Password',
                  // Passes or defines secret with true. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  secret: true,
                  // validator decides which input is rejected in the form; PHP still validates
                  // the submitted value.
                  validator: (value) =>
                      // Continues the surrounding declaration or expression near validator:
                      // (value) =>. This value or token is interpreted with the adjacent lines.
                      (value?.length ?? 0) < (_register ? 8 : 1)
                      // Continues the surrounding expression with this member, branch, condition
                      // or spread. Read the line with the preceding expression before changing
                      // it.
                      ? 'Password minimal ${_register ? 8 : 1} karakter'
                      // Continues the surrounding expression with this member, branch, condition
                      // or spread. Read the line with the preceding expression before changing
                      // it.
                      : null,
                ),
                // Runs the following branch when _error != null is satisfied. Changing the test
                // changes when this path runs.
                if (_error != null)
                  // Calls or declares Text with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  Text(
                    // Continues the surrounding declaration or expression near Text(. This value
                    // or token is interpreted with the adjacent lines.
                    _error!,
                    // Passes or defines style with TextStyle(. The receiving widget, build tool
                    // or configuration reader uses that setting.
                    style: TextStyle(
                      // color sets the foreground or fill color for this element; choose enough
                      // contrast.
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                // Calls or declares SubmitButton with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                SubmitButton(
                  // Passes or defines busy with _busy. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  busy: _busy,
                  // onPressed runs when the button is pressed; null disables the button where the
                  // widget supports that.
                  onPressed: _submit,
                  // Passes or defines label with _register ? 'Daftar' : 'Masuk'. The receiving
                  // widget, build tool or configuration reader uses that setting.
                  label: _register ? 'Daftar' : 'Masuk',
                ),
                // Calls or declares TextButton with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                TextButton(
                  // onPressed runs when the button is pressed; null disables the button where the
                  // widget supports that.
                  onPressed: _busy
                      // Continues the surrounding expression with this member, branch, condition
                      // or spread. Read the line with the preceding expression before changing
                      // it.
                      ? null
                      // Continues the surrounding expression with this member, branch, condition
                      // or spread. Read the line with the preceding expression before changing
                      // it.
                      : () => setState(() {
                          // Updates _register using !_register. Later reads see this changed
                          // value.
                          _register = !_register;
                          // Updates _error using null. Later reads see this changed value.
                          _error = null;
                        }),
                  // Passes or defines child with Text(. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  child: Text(
                    // Continues the surrounding declaration or expression near child: Text(. This
                    // value or token is interpreted with the adjacent lines.
                    _register
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? 'Sudah punya akun? Masuk'
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : 'Belum punya akun? Daftar',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

// Shows role-specific navigation within the same account.
class HomeScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class HomeScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const HomeScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const HomeScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<HomeScreen> createState() => _HomeScreenState();
}

// Declares _HomeScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _HomeScreenState extends State<HomeScreen> {
  // Initializes _index from 0. Changing that initial value changes what later reads and
  // calculations receive.
  int _index = 0;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) {
    // Initializes session from widget.session. Changing that initial value changes what later
    // reads and calculations receive.
    final session = widget.session;
    // Initializes pages from [. Changing that initial value changes what later reads and
    // calculations receive.
    final pages = [
      // Calls or declares CatalogScreen with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      CatalogScreen(session: session),
      // Calls or declares TripsScreen with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      TripsScreen(session: session),
      // Calls or declares OrdersScreen with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      OrdersScreen(session: session),
      // Calls or declares WalletScreen with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      WalletScreen(session: session),
    ];
    // Exits this function or callback with Scaffold(. Its caller uses this return value or
    // depends on the early exit.
    return Scaffold(
      // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration
      // reader uses that setting.
      appBar: AppBar(
        // Passes or defines title with const Text(. The receiving widget, build tool or
        // configuration reader uses that setting.
        title: const Text(
          // Supplies this literal string to the surrounding expression. Changing it can alter
          // displayed text, a URL, or a key read by another component.
          'JasTipGo',
          // Passes or defines style with TextStyle(fontWeight: FontWeight.w800). The receiving
          // widget, build tool or configuration reader uses that setting.
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        // Passes or defines actions with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        actions: [
          // Calls or declares IconButton with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          IconButton(
            // Passes or defines tooltip with 'Aktivitas'. The receiving widget, build tool or
            // configuration reader uses that setting.
            tooltip: 'Aktivitas',
            // onPressed runs when the button is pressed; null disables the button where the
            // widget supports that.
            onPressed: () => openPage(context, InboxScreen(session: session)),
            // Passes or defines icon with const Icon(Icons.notifications_none). The receiving
            // widget, build tool or configuration reader uses that setting.
            icon: const Icon(Icons.notifications_none),
          ),
          // Runs the following branch when !session.isSeller is satisfied. Changing the test
          // changes when this path runs.
          if (!session.isSeller)
            // Calls or declares IconButton with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            IconButton(
              // Passes or defines tooltip with 'Keranjang'. The receiving widget, build tool or
              // configuration reader uses that setting.
              tooltip: 'Keranjang',
              // onPressed runs when the button is pressed; null disables the button where the
              // widget supports that.
              onPressed: () => openPage(context, CartScreen(session: session)),
              // Passes or defines icon with const Icon(Icons.shopping_bag_outlined). The
              // receiving widget, build tool or configuration reader uses that setting.
              icon: const Icon(Icons.shopping_bag_outlined),
            ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(width: 8),
        ],
      ),
      // Passes or defines drawer with Drawer(. The receiving widget, build tool or configuration
      // reader uses that setting.
      drawer: Drawer(
        // Passes or defines child with SafeArea(. The receiving widget, build tool or
        // configuration reader uses that setting.
        child: SafeArea(
          // Passes or defines child with ListView(. The receiving widget, build tool or
          // configuration reader uses that setting.
          child: ListView(
            // padding sets space inside the widget boundary; increasing it reduces the room
            // available for content.
            padding: const EdgeInsets.all(20),
            // Passes or defines children with [. The receiving widget, build tool or
            // configuration reader uses that setting.
            children: [
              // Continues the surrounding declaration or expression near children: [. This value
              // or token is interpreted with the adjacent lines.
              const SizedBox(height: 20),
              // Continues the surrounding declaration or expression near const SizedBox(height:
              // 20),. This value or token is interpreted with the adjacent lines.
              const Icon(Icons.account_circle_outlined, size: 56, color: teal),
              // Continues the surrounding declaration or expression near const
              // Icon(Icons.account_circle_outlined, size: 56, color: teal),. This value or token
              // is interpreted with the adjacent lines.
              const SizedBox(height: 16),
              // Calls or declares Text with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Text(
                // Continues the surrounding declaration or expression near Text(. This value or
                // token is interpreted with the adjacent lines.
                session.user!.string('name'),
                // Passes or defines style with Theme.of(context).textTheme.titleLarge. The
                // receiving widget, build tool or configuration reader uses that setting.
                style: Theme.of(context).textTheme.titleLarge,
              ),
              // Calls or declares Text with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Text(session.user!.string('email')),
              // Continues the surrounding declaration or expression near
              // Text(session.user!.string('email')),. This value or token is interpreted with the
              // adjacent lines.
              const SizedBox(height: 24),
              // Calls or declares Text with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Text(
                // Supplies this literal string to the surrounding expression. Changing it can
                // alter displayed text, a URL, or a key read by another component.
                'Peran aktif · ${session.isSeller ? 'Jastiper' : 'Penitip'}',
              ),
              // Continues the surrounding declaration or expression near ),. This value or token
              // is interpreted with the adjacent lines.
              const SizedBox(height: 12),
              // Calls or declares FilledButton.tonalIcon with the shown arguments. Different
              // inputs can change its result, selection or side effects.
              FilledButton.tonalIcon(
                // onPressed runs when the button is pressed; null disables the button where the
                // widget supports that.
                onPressed: () async => session.switchRole(),
                // Passes or defines icon with const Icon(Icons.swap_horiz). The receiving widget,
                // build tool or configuration reader uses that setting.
                icon: const Icon(Icons.swap_horiz),
                // Passes or defines label with Text(. The receiving widget, build tool or
                // configuration reader uses that setting.
                label: Text(
                  // Supplies this literal string to the surrounding expression. Changing it can
                  // alter displayed text, a URL, or a key read by another component.
                  'Jadi ${session.isSeller ? 'Penitip' : 'Jastiper'}',
                ),
              ),
              // Continues the surrounding declaration or expression near ),. This value or token
              // is interpreted with the adjacent lines.
              const Divider(height: 40),
              // Calls or declares ListTile with the shown arguments. Different inputs can change
              // its result, selection or side effects.
              ListTile(
                // Passes or defines leading with const Icon(Icons.logout). The receiving widget,
                // build tool or configuration reader uses that setting.
                leading: const Icon(Icons.logout),
                // Passes or defines title with const Text('Keluar'). The receiving widget, build
                // tool or configuration reader uses that setting.
                title: const Text('Keluar'),
                // Passes or defines onTap with () async {. The receiving widget, build tool or
                // configuration reader uses that setting.
                onTap: () async {
                  // Runs the named operation before proceeding or schedules a widget update.
                  // Removing the await or notification can leave the UI out of sync.
                  await perform(context, session.logout);
                },
              ),
              // Continues the surrounding declaration or expression near ),. This value or token
              // is interpreted with the adjacent lines.
              const SizedBox(height: 24),
              // Calls or declares SelectableText with the shown arguments. Different inputs can
              // change its result, selection or side effects.
              SelectableText(
                // Continues the surrounding declaration or expression near SelectableText(. This
                // value or token is interpreted with the adjacent lines.
                session.baseUrl,
                // Passes or defines style with const TextStyle(fontSize: 12). The receiving
                // widget, build tool or configuration reader uses that setting.
                style: const TextStyle(fontSize: 12),
              ),
              // Continues the surrounding declaration or expression near ),. This value or token
              // is interpreted with the adjacent lines.
              const SizedBox(height: 16),
              // Continues the surrounding declaration or expression near const SizedBox(height:
              // 16),. This value or token is interpreted with the adjacent lines.
              const Text(
                // Supplies this literal string to the surrounding expression. Changing it can
                // alter displayed text, a URL, or a key read by another component.
                'Peta © OpenStreetMap contributors',
                // Passes or defines style with TextStyle(fontSize: 12). The receiving widget,
                // build tool or configuration reader uses that setting.
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
      // Passes or defines body with pages[_index]. The receiving widget, build tool or
      // configuration reader uses that setting.
      body: pages[_index],
      // Passes or defines bottomNavigationBar with NavigationBar(. The receiving widget, build
      // tool or configuration reader uses that setting.
      bottomNavigationBar: NavigationBar(
        // Passes or defines selectedIndex with _index. The receiving widget, build tool or
        // configuration reader uses that setting.
        selectedIndex: _index,
        // Passes or defines onDestinationSelected with (value) => setState(() => _index = value).
        // The receiving widget, build tool or configuration reader uses that setting.
        onDestinationSelected: (value) => setState(() => _index = value),
        // Passes or defines destinations with const [. The receiving widget, build tool or
        // configuration reader uses that setting.
        destinations: const [
          // Calls or declares NavigationDestination with the shown arguments. Different inputs
          // can change its result, selection or side effects.
          NavigationDestination(
            // Passes or defines icon with Icon(Icons.explore_outlined). The receiving widget,
            // build tool or configuration reader uses that setting.
            icon: Icon(Icons.explore_outlined),
            // Passes or defines selectedIcon with Icon(Icons.explore). The receiving widget,
            // build tool or configuration reader uses that setting.
            selectedIcon: Icon(Icons.explore),
            // Passes or defines label with 'Katalog'. The receiving widget, build tool or
            // configuration reader uses that setting.
            label: 'Katalog',
          ),
          // Calls or declares NavigationDestination with the shown arguments. Different inputs
          // can change its result, selection or side effects.
          NavigationDestination(
            // Passes or defines icon with Icon(Icons.flight_takeoff). The receiving widget, build
            // tool or configuration reader uses that setting.
            icon: Icon(Icons.flight_takeoff),
            // Passes or defines label with 'Trip'. The receiving widget, build tool or
            // configuration reader uses that setting.
            label: 'Trip',
          ),
          // Calls or declares NavigationDestination with the shown arguments. Different inputs
          // can change its result, selection or side effects.
          NavigationDestination(
            // Passes or defines icon with Icon(Icons.receipt_long_outlined). The receiving
            // widget, build tool or configuration reader uses that setting.
            icon: Icon(Icons.receipt_long_outlined),
            // Passes or defines label with 'Pesanan'. The receiving widget, build tool or
            // configuration reader uses that setting.
            label: 'Pesanan',
          ),
          // Calls or declares NavigationDestination with the shown arguments. Different inputs
          // can change its result, selection or side effects.
          NavigationDestination(
            // Passes or defines icon with Icon(Icons.account_balance_wallet_outlined). The
            // receiving widget, build tool or configuration reader uses that setting.
            icon: Icon(Icons.account_balance_wallet_outlined),
            // Passes or defines label with 'Saldo'. The receiving widget, build tool or
            // configuration reader uses that setting.
            label: 'Saldo',
          ),
        ],
      ),
    );
  }
}

// Loads notifications and lets the current user mark them as read.
class InboxScreen extends StatelessWidget {
  // Continues the surrounding declaration or expression near class InboxScreen extends
  // StatelessWidget {. This value or token is interpreted with the adjacent lines.
  const InboxScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const InboxScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(title: const Text('Aktivitas')). The receiving widget,
    // build tool or configuration reader uses that setting.
    appBar: AppBar(title: const Text('Aktivitas')),
    // Passes or defines body with DataView(. The receiving widget, build tool or configuration
    // reader uses that setting.
    body: DataView(
      // Passes or defines load with () => session.request('inbox'). The receiving widget, build
      // tool or configuration reader uses that setting.
      load: () => session.request('inbox'),
      // Passes or defines builder with (data, reload) {. The receiving widget, build tool or
      // configuration reader uses that setting.
      builder: (data, reload) {
        // Initializes rows from records(data). Changing that initial value changes what later
        // reads and calculations receive.
        final rows = records(data);
        // Exits this function or callback with PageBody(. Its caller uses this return value or
        // depends on the early exit.
        return PageBody(
          // Passes or defines children with [. The receiving widget, build tool or configuration
          // reader uses that setting.
          children: [
            // Runs the following branch when rows.isNotEmpty is satisfied. Changing the test
            // changes when this path runs.
            if (rows.isNotEmpty)
              // Calls or declares Align with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Align(
                // Passes or defines alignment with Alignment.centerRight. The receiving widget,
                // build tool or configuration reader uses that setting.
                alignment: Alignment.centerRight,
                // Passes or defines child with TextButton(. The receiving widget, build tool or
                // configuration reader uses that setting.
                child: TextButton(
                  // onPressed runs when the button is pressed; null disables the button where the
                  // widget supports that.
                  onPressed: () async {
                    // Runs the following branch when await perform(context, ( is satisfied.
                    // Changing the test changes when this path runs.
                    if (await perform(context, () async {
                      // Runs the named operation before proceeding or schedules a widget update.
                      // Removing the await or notification can leave the UI out of sync.
                      await session.request('read_inbox');
                    // Continues the surrounding declaration or expression near await
                    // session.request('read_inbox');. This value or token is interpreted with the
                    // adjacent lines.
                    })) {
                      // Calls or declares reload with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      reload();
                    }
                  },
                  // Passes or defines child with const Text('Tandai semua dibaca'). The receiving
                  // widget, build tool or configuration reader uses that setting.
                  child: const Text('Tandai semua dibaca'),
                ),
              ),
            // Runs the following branch when rows.isEmpty) const EmptyState('Belum ada
            // aktivitas.' is satisfied. Changing the test changes when this path runs.
            if (rows.isEmpty) const EmptyState('Belum ada aktivitas.'),
            // Calls or declares ...rows.map with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            ...rows.map(
              // Continues the surrounding declaration or expression near ...rows.map(. This value
              // or token is interpreted with the adjacent lines.
              (row) => Card(
                // Passes or defines child with ListTile(. The receiving widget, build tool or
                // configuration reader uses that setting.
                child: ListTile(
                  // Passes or defines leading with Icon(. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  leading: Icon(
                    // Calls or declares row.number with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    row.number('is_read') == 0
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? Icons.notifications_active_outlined
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : Icons.notifications_none,
                    // color sets the foreground or fill color for this element; choose enough
                    // contrast.
                    color: teal,
                  ),
                  // Passes or defines title with Text(row.string('message')). The receiving
                  // widget, build tool or configuration reader uses that setting.
                  title: Text(row.string('message')),
                  // Passes or defines subtitle with Text(row.string('created_at')). The receiving
                  // widget, build tool or configuration reader uses that setting.
                  subtitle: Text(row.string('created_at')),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}
