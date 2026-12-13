// Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires
// updating this reference.
import 'package:flutter/material.dart';

// Loads or exposes data.dart for this file. Moving the dependency requires updating this
// reference.
import 'data.dart';

// Initializes ink from Color(0xFF153B38). Changing that initial value changes what later reads
// and calculations receive.
const ink = Color(0xFF153B38);
// Initializes teal from Color(0xFF18776C). Changing that initial value changes what later reads
// and calculations receive.
const teal = Color(0xFF18776C);
// Initializes paper from Color(0xFFF7F6F0). Changing that initial value changes what later reads
// and calculations receive.
const paper = Color(0xFFF7F6F0);
// Initializes orange from Color(0xFFE47745). Changing that initial value changes what later reads
// and calculations receive.
const orange = Color(0xFFE47745);
// Continues the surrounding declaration or expression near const orange = Color(0xFFE47745);.
// This value or token is interpreted with the adjacent lines.
Future<T?> openPage<T>(BuildContext context, Widget page) =>
    // Calls or declares Navigator.of with the shown arguments. Different inputs can change its
    // result, selection or side effects.
    Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));
// Continues the surrounding declaration or expression near
// Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));. This value or token is
// interpreted with the adjacent lines.
void showMessage(BuildContext context, Object message) {
  // Calls or declares ScaffoldMessenger.of with the shown arguments. Different inputs can change
  // its result, selection or side effects.
  ScaffoldMessenger.of(context)
      // Calls or declares .showSnackBar with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      .showSnackBar(SnackBar(content: Text('$message')));
}

// Provides Future<bool> perform(BuildContext context, Future<void> Function() work) async { to
// the enclosing declaration. Its meaning depends on the surrounding block and file format.
Future<bool> perform(BuildContext context, Future<void> Function() work) async {
  // Continues the surrounding declaration or expression near Future<bool> perform(BuildContext
  // context, Future<void> Function() work) async {. This value or token is interpreted with the
  // adjacent lines.
  try {
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await work();
    // Exits this function or callback with true. Its caller uses this return value or depends on
    // the early exit.
    return true;
  // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
  // what happens after a failed or skipped operation.
  } catch (error) {
    // Checks whether the widget/context still exists after asynchronous work. Removing the guard
    // risks updating a disposed screen.
    if (context.mounted) showMessage(context, error);
    // Exits this function or callback with false. Its caller uses this return value or depends on
    // the early exit.
    return false;
  }
}

// Provides Future<bool> confirm( to the enclosing declaration. Its meaning depends on the
// surrounding block and file format.
Future<bool> confirm(
  // Continues the surrounding declaration or expression near Future<bool> confirm(. This value or
  // token is interpreted with the adjacent lines.
  BuildContext context,
  // Continues the surrounding declaration or expression near BuildContext context,. This value or
  // token is interpreted with the adjacent lines.
  String title,
  // Continues the surrounding declaration or expression near String title,. This value or token
  // is interpreted with the adjacent lines.
  String message,
// Continues the surrounding declaration or expression near String message,. This value or token
// is interpreted with the adjacent lines.
) async =>
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await showDialog<bool>(
      // Passes or defines context with context. The receiving widget, build tool or configuration
      // reader uses that setting.
      context: context,
      // Passes or defines builder with (context) => AlertDialog(. The receiving widget, build
      // tool or configuration reader uses that setting.
      builder: (context) => AlertDialog(
        // Passes or defines title with Text(title). The receiving widget, build tool or
        // configuration reader uses that setting.
        title: Text(title),
        // Passes or defines content with Text(message). The receiving widget, build tool or
        // configuration reader uses that setting.
        content: Text(message),
        // Passes or defines actions with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        actions: [
          // Calls or declares TextButton with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          TextButton(
            // onPressed runs when the button is pressed; null disables the button where the
            // widget supports that.
            onPressed: () => Navigator.pop(context, false),
            // Passes or defines child with const Text('Batal'). The receiving widget, build tool
            // or configuration reader uses that setting.
            child: const Text('Batal'),
          ),
          // Calls or declares FilledButton with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          FilledButton(
            // onPressed runs when the button is pressed; null disables the button where the
            // widget supports that.
            onPressed: () => Navigator.pop(context, true),
            // Passes or defines child with const Text('Lanjutkan'). The receiving widget, build
            // tool or configuration reader uses that setting.
            child: const Text('Lanjutkan'),
          ),
        ],
      ),
    // Continues the surrounding declaration or expression near ),. This value or token is
    // interpreted with the adjacent lines.
    ) ??
    // Continues the surrounding declaration or expression near ) ??. This value or token is
    // interpreted with the adjacent lines.
    false;

// Centers the page and caps its width. A larger limit widens desktop layouts.
class PageBody extends StatelessWidget {
  // Continues the surrounding declaration or expression near class PageBody extends
  // StatelessWidget {. This value or token is interpreted with the adjacent lines.
  const PageBody({super.key, required this.children});
  // Continues the surrounding declaration or expression near const PageBody({super.key, required
  // this.children});. This value or token is interpreted with the adjacent lines.
  final List<Widget> children;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Center(
    // Passes or defines child with ConstrainedBox(. The receiving widget, build tool or
    // configuration reader uses that setting.
    child: ConstrainedBox(
      // Passes or defines constraints with const BoxConstraints(maxWidth: 1050). The receiving
      // widget, build tool or configuration reader uses that setting.
      constraints: const BoxConstraints(maxWidth: 1050),
      // Passes or defines child with ListView(. The receiving widget, build tool or configuration
      // reader uses that setting.
      child: ListView(
        // Passes or defines physics with const AlwaysScrollableScrollPhysics(). The receiving
        // widget, build tool or configuration reader uses that setting.
        physics: const AlwaysScrollableScrollPhysics(),
        // padding sets space inside the widget boundary; increasing it reduces the room available
        // for content.
        padding: const EdgeInsets.all(20),
        // Passes or defines children with children. The receiving widget, build tool or
        // configuration reader uses that setting.
        children: children,
      ),
    ),
  );
}

// Accepts a loader and renders its progress, result or error.
class DataView extends StatefulWidget {
  // Continues the surrounding declaration or expression near class DataView extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const DataView({super.key, required this.load, required this.builder});
  // Continues the surrounding declaration or expression near const DataView({super.key, required
  // this.load, required this.builder});. This value or token is interpreted with the adjacent
  // lines.
  final Future<dynamic> Function() load;
  // Continues the surrounding declaration or expression near final Future<dynamic> Function()
  // load;. This value or token is interpreted with the adjacent lines.
  final Widget Function(dynamic data, VoidCallback reload) builder;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<DataView> createState() => DataViewState();
}

// Declares DataViewState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class DataViewState extends State<DataView> {
  // Continues the surrounding declaration or expression near class DataViewState extends
  // State<DataView> {. This value or token is interpreted with the adjacent lines.
  late Future<dynamic> _future;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  void initState() {
    // Calls or declares super.initState with the shown arguments. Different inputs can change its
    // result, selection or side effects.
    super.initState();
    // Updates _future using widget.load(). Later reads see this changed value.
    _future = widget.load();
  }

  // Starts a fresh request after a mutation or user retry.
  void reload() {
    // Checks whether the widget/context still exists after asynchronous work. Removing the guard
    // risks updating a disposed screen.
    if (mounted) setState(() => _future = widget.load());
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => FutureBuilder<dynamic>(
    // Passes or defines future with _future. The receiving widget, build tool or configuration
    // reader uses that setting.
    future: _future,
    // Passes or defines builder with (context, snapshot) {. The receiving widget, build tool or
    // configuration reader uses that setting.
    builder: (context, snapshot) {
      // Runs the following branch when snapshot.connectionState != ConnectionState.done is
      // satisfied. Changing the test changes when this path runs.
      if (snapshot.connectionState != ConnectionState.done) {
        // Exits this function or callback with const Center(child: CircularProgressIndicator()).
        // Its caller uses this return value or depends on the early exit.
        return const Center(child: CircularProgressIndicator());
      }
      // Runs the following branch when snapshot.hasError is satisfied. Changing the test changes
      // when this path runs.
      if (snapshot.hasError) {
        // Exits this function or callback with Center(. Its caller uses this return value or
        // depends on the early exit.
        return Center(
          // Passes or defines child with Padding(. The receiving widget, build tool or
          // configuration reader uses that setting.
          child: Padding(
            // padding sets space inside the widget boundary; increasing it reduces the room
            // available for content.
            padding: const EdgeInsets.all(24),
            // Passes or defines child with Column(. The receiving widget, build tool or
            // configuration reader uses that setting.
            child: Column(
              // Passes or defines mainAxisSize with MainAxisSize.min. The receiving widget, build
              // tool or configuration reader uses that setting.
              mainAxisSize: MainAxisSize.min,
              // Passes or defines children with [. The receiving widget, build tool or
              // configuration reader uses that setting.
              children: [
                // Continues the surrounding declaration or expression near children: [. This
                // value or token is interpreted with the adjacent lines.
                const Icon(Icons.cloud_off_outlined, size: 40, color: teal),
                // Continues the surrounding declaration or expression near const
                // Icon(Icons.cloud_off_outlined, size: 40, color: teal),. This value or token is
                // interpreted with the adjacent lines.
                const SizedBox(height: 16),
                // Calls or declares Text with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Text('${snapshot.error}', textAlign: TextAlign.center),
                // Continues the surrounding declaration or expression near
                // Text('${snapshot.error}', textAlign: TextAlign.center),. This value or token is
                // interpreted with the adjacent lines.
                const SizedBox(height: 16),
                // Calls or declares FilledButton with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                FilledButton(onPressed: reload, child: const Text('Coba lagi')),
              ],
            ),
          ),
        );
      }
      // Exits this function or callback with RefreshIndicator(. Its caller uses this return value
      // or depends on the early exit.
      return RefreshIndicator(
        // Passes or defines onRefresh with () async {. The receiving widget, build tool or
        // configuration reader uses that setting.
        onRefresh: () async {
          // Calls or declares reload with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          reload();
          // Continues the surrounding declaration or expression near reload();. This value or
          // token is interpreted with the adjacent lines.
          try {
            // Runs the named operation before proceeding or schedules a widget update. Removing
            // the await or notification can leave the UI out of sync.
            await _future;
          // Starts the alternate, error or cleanup branch of the preceding block. Changing it
          // changes what happens after a failed or skipped operation.
          } catch (_) {
            // The FutureBuilder renders the fetch error and retry action.
          }
        },
        // Passes or defines child with widget.builder(snapshot.data, reload). The receiving
        // widget, build tool or configuration reader uses that setting.
        child: widget.builder(snapshot.data, reload),
      );
    },
  );
}

// Displays a message when there are no rows to show.
class EmptyState extends StatelessWidget {
  // Initializes EmptyState(this.text, {super.key, this.icon from Icons.travel_explore}). Changing
  // that initial value changes what later reads and calculations receive.
  const EmptyState(this.text, {super.key, this.icon = Icons.travel_explore});
  // Continues the surrounding declaration or expression near const EmptyState(this.text,
  // {super.key, this.icon = Icons.travel_explore});. This value or token is interpreted with the
  // adjacent lines.
  final String text;
  // Continues the surrounding declaration or expression near final String text;. This value or
  // token is interpreted with the adjacent lines.
  final IconData icon;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Padding(
    // padding sets space inside the widget boundary; increasing it reduces the room available for
    // content.
    padding: const EdgeInsets.symmetric(vertical: 48),
    // Passes or defines child with Column(. The receiving widget, build tool or configuration
    // reader uses that setting.
    child: Column(
      // Passes or defines children with [. The receiving widget, build tool or configuration
      // reader uses that setting.
      children: [
        // Calls or declares Icon with the shown arguments. Different inputs can change its
        // result, selection or side effects.
        Icon(icon, size: 48, color: teal),
        // Continues the surrounding declaration or expression near Icon(icon, size: 48, color:
        // teal),. This value or token is interpreted with the adjacent lines.
        const SizedBox(height: 16),
        // Calls or declares Text with the shown arguments. Different inputs can change its
        // result, selection or side effects.
        Text(text, textAlign: TextAlign.center),
      ],
    ),
  );
}

// Loads uploaded photos with a fallback for missing or failed images.
class Photo extends StatelessWidget {
  // Continues the surrounding declaration or expression near class Photo extends StatelessWidget
  // {. This value or token is interpreted with the adjacent lines.
  const Photo(
    // Continues the surrounding declaration or expression near const Photo(. This value or token
    // is interpreted with the adjacent lines.
    this.url, {
    // Continues the surrounding declaration or expression near this.url, {. This value or token
    // is interpreted with the adjacent lines.
    super.key,
    // Updates this.height using 180. Later reads see this changed value.
    this.height = 180,
    // Updates this.fit using BoxFit.cover. Later reads see this changed value.
    this.fit = BoxFit.cover,
  });
  // Continues the surrounding declaration or expression near });. This value or token is
  // interpreted with the adjacent lines.
  final String url;
  // Continues the surrounding declaration or expression near final String url;. This value or
  // token is interpreted with the adjacent lines.
  final double height;
  // Continues the surrounding declaration or expression near final double height;. This value or
  // token is interpreted with the adjacent lines.
  final BoxFit fit;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) {
    // Initializes fallback from Container(. Changing that initial value changes what later reads
    // and calculations receive.
    final fallback = Container(
      // height sets vertical size in logical pixels; increasing it takes more room.
      height: height,
      // color sets the foreground or fill color for this element; choose enough contrast.
      color: const Color(0xFFE8EDE5),
      // Passes or defines alignment with Alignment.center. The receiving widget, build tool or
      // configuration reader uses that setting.
      alignment: Alignment.center,
      // Passes or defines child with const Icon(Icons.shopping_bag_outlined, size: 44, color:
      // teal). The receiving widget, build tool or configuration reader uses that setting.
      child: const Icon(Icons.shopping_bag_outlined, size: 44, color: teal),
    );
    // Runs the following branch when url.isEmpty is satisfied. Changing the test changes when
    // this path runs.
    if (url.isEmpty) return fallback;
    // Exits this function or callback with Image.network(. Its caller uses this return value or
    // depends on the early exit.
    return Image.network(
      // Continues the surrounding declaration or expression near return Image.network(. This
      // value or token is interpreted with the adjacent lines.
      url,
      // height sets vertical size in logical pixels; increasing it takes more room.
      height: height,
      // width sets horizontal size in logical pixels; increasing it can cause overflow on narrow
      // screens.
      width: double.infinity,
      // Passes or defines fit with fit. The receiving widget, build tool or configuration reader
      // uses that setting.
      fit: fit,
      // Passes or defines errorBuilder with (_, _, _) => fallback. The receiving widget, build
      // tool or configuration reader uses that setting.
      errorBuilder: (_, _, _) => fallback,
    );
  }
}

// Translates one status code for display without changing backend state.
class StatusLabel extends StatelessWidget {
  // Continues the surrounding declaration or expression near class StatusLabel extends
  // StatelessWidget {. This value or token is interpreted with the adjacent lines.
  const StatusLabel(this.status, {super.key});
  // Continues the surrounding declaration or expression near const StatusLabel(this.status,
  // {super.key});. This value or token is interpreted with the adjacent lines.
  final String status;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Text(
    // Continues the surrounding declaration or expression near Widget build(BuildContext context)
    // => Text(. This value or token is interpreted with the adjacent lines.
    statusNames[status] ?? status,
    // Passes or defines style with const TextStyle(color: teal, fontWeight: FontWeight.w700). The
    // receiving widget, build tool or configuration reader uses that setting.
    style: const TextStyle(color: teal, fontWeight: FontWeight.w700),
  );
}

// Displays the submission button and handles its busy state.
class SubmitButton extends StatelessWidget {
  // Continues the surrounding declaration or expression near class SubmitButton extends
  // StatelessWidget {. This value or token is interpreted with the adjacent lines.
  const SubmitButton({
    // Continues the surrounding declaration or expression near const SubmitButton({. This value
    // or token is interpreted with the adjacent lines.
    super.key,
    // Loads or exposes d this.busy, for this file. Moving the dependency requires updating this
    // reference.
    required this.busy,
    // Loads or exposes d this.onPressed, for this file. Moving the dependency requires updating
    // this reference.
    required this.onPressed,
    // Loads or exposes d this.label, for this file. Moving the dependency requires updating this
    // reference.
    required this.label,
  });
  // Continues the surrounding declaration or expression near });. This value or token is
  // interpreted with the adjacent lines.
  final bool busy;
  // Continues the surrounding declaration or expression near final bool busy;. This value or
  // token is interpreted with the adjacent lines.
  final VoidCallback onPressed;
  // Continues the surrounding declaration or expression near final VoidCallback onPressed;. This
  // value or token is interpreted with the adjacent lines.
  final String label;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Padding(
    // padding sets space inside the widget boundary; increasing it reduces the room available for
    // content.
    padding: const EdgeInsets.symmetric(vertical: 16),
    // Passes or defines child with FilledButton(. The receiving widget, build tool or
    // configuration reader uses that setting.
    child: FilledButton(
      // onPressed runs when the button is pressed; null disables the button where the widget
      // supports that.
      onPressed: busy ? null : onPressed,
      // Passes or defines child with busy. The receiving widget, build tool or configuration
      // reader uses that setting.
      child: busy
          // Continues the surrounding expression with this member, branch, condition or spread.
          // Read the line with the preceding expression before changing it.
          ? const SizedBox(
              // width sets horizontal size in logical pixels; increasing it can cause overflow on
              // narrow screens.
              width: 22,
              // height sets vertical size in logical pixels; increasing it takes more room.
              height: 22,
              // Passes or defines child with CircularProgressIndicator(strokeWidth: 2). The
              // receiving widget, build tool or configuration reader uses that setting.
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          // Continues the surrounding expression with this member, branch, condition or spread.
          // Read the line with the preceding expression before changing it.
          : Text(label),
    ),
  );
}

// Provides String? requiredText(String? value) => to the enclosing declaration. Its meaning
// depends on the surrounding block and file format.
String? requiredText(String? value) =>
    // Updates value using = null || value.trim().isEmpty ? 'Wajib diisi' : null. Later reads see
    // this changed value.
    value == null || value.trim().isEmpty ? 'Wajib diisi' : null;
// Continues the surrounding declaration or expression near value == null || value.trim().isEmpty
// ? 'Wajib diisi' : null;. This value or token is interpreted with the adjacent lines.
String? positiveNumber(String? value) => (int.tryParse(value ?? '') ?? 0) <= 0
    // Continues the surrounding expression with this member, branch, condition or spread. Read
    // the line with the preceding expression before changing it.
    ? 'Masukkan angka lebih dari 0'
    // Continues the surrounding expression with this member, branch, condition or spread. Read
    // the line with the preceding expression before changing it.
    : null;

// Applies shared styling and validation to a form field.
class Input extends StatelessWidget {
  // Continues the surrounding declaration or expression near class Input extends StatelessWidget
  // {. This value or token is interpreted with the adjacent lines.
  const Input(
    // Continues the surrounding declaration or expression near const Input(. This value or token
    // is interpreted with the adjacent lines.
    this.controller,
    // Continues the surrounding declaration or expression near this.controller,. This value or
    // token is interpreted with the adjacent lines.
    this.label, {
    // Continues the surrounding declaration or expression near this.label, {. This value or token
    // is interpreted with the adjacent lines.
    super.key,
    // Updates this.lines using 1. Later reads see this changed value.
    this.lines = 1,
    // Updates this.number using false. Later reads see this changed value.
    this.number = false,
    // Updates this.secret using false. Later reads see this changed value.
    this.secret = false,
    // Continues the surrounding declaration or expression near this.secret = false,. This value
    // or token is interpreted with the adjacent lines.
    this.validator,
  });
  // Continues the surrounding declaration or expression near });. This value or token is
  // interpreted with the adjacent lines.
  final TextEditingController controller;
  // Continues the surrounding declaration or expression near final TextEditingController
  // controller;. This value or token is interpreted with the adjacent lines.
  final String label;
  // Continues the surrounding declaration or expression near final String label;. This value or
  // token is interpreted with the adjacent lines.
  final int lines;
  // Continues the surrounding declaration or expression near final int lines;. This value or
  // token is interpreted with the adjacent lines.
  final bool number;
  // Continues the surrounding declaration or expression near final bool number;. This value or
  // token is interpreted with the adjacent lines.
  final bool secret;
  // Continues the surrounding declaration or expression near final bool secret;. This value or
  // token is interpreted with the adjacent lines.
  final String? Function(String?)? validator;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Padding(
    // padding sets space inside the widget boundary; increasing it reduces the room available for
    // content.
    padding: const EdgeInsets.only(bottom: 16),
    // Passes or defines child with TextFormField(. The receiving widget, build tool or
    // configuration reader uses that setting.
    child: TextFormField(
      // controller connects the field to its saved input; using another controller reads or edits
      // a different value.
      controller: controller,
      // Passes or defines obscureText with secret. The receiving widget, build tool or
      // configuration reader uses that setting.
      obscureText: secret,
      // Passes or defines maxLines with lines. The receiving widget, build tool or configuration
      // reader uses that setting.
      maxLines: lines,
      // Passes or defines keyboardType with number ? TextInputType.number : TextInputType.text.
      // The receiving widget, build tool or configuration reader uses that setting.
      keyboardType: number ? TextInputType.number : TextInputType.text,
      // Passes or defines decoration with InputDecoration(. The receiving widget, build tool or
      // configuration reader uses that setting.
      decoration: InputDecoration(
        // Passes or defines labelText with label. The receiving widget, build tool or
        // configuration reader uses that setting.
        labelText: label,
        // Passes or defines alignLabelWithHint with lines > 1. The receiving widget, build tool
        // or configuration reader uses that setting.
        alignLabelWithHint: lines > 1,
      ),
      // Uses the caller validator when supplied, otherwise requires text. Making a field optional here does not loosen server validation.
      validator: validator ?? requiredText,
    ),
  );
}
