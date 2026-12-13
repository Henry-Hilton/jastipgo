# lib/widgets.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/lib/widgets.dart)

253 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import 'package:flutter/material.dart';
     | // Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | import 'data.dart';
     | // Loads or exposes data.dart for this file. Moving the dependency requires updating this reference.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | const ink = Color(0xFF153B38);
     | // Initializes ink from Color(0xFF153B38). Changing that initial value changes what later reads and calculations receive.
   6 | const teal = Color(0xFF18776C);
     | // Initializes teal from Color(0xFF18776C). Changing that initial value changes what later reads and calculations receive.
   7 | const paper = Color(0xFFF7F6F0);
     | // Initializes paper from Color(0xFFF7F6F0). Changing that initial value changes what later reads and calculations receive.
   8 | const orange = Color(0xFFE47745);
     | // Initializes orange from Color(0xFFE47745). Changing that initial value changes what later reads and calculations receive.
   9 | Future<T?> openPage<T>(BuildContext context, Widget page) =>
     | // Continues the surrounding declaration or expression near const orange = Color(0xFFE47745);. This value or token is interpreted with the adjacent lines.
  10 |     Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));
     | // Calls or declares Navigator.of with the shown arguments. Different inputs can change its result, selection or side effects.
  11 | void showMessage(BuildContext context, Object message) {
     | // Continues the surrounding declaration or expression near Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));. This value or token is interpreted with the adjacent lines.
  12 |   ScaffoldMessenger.of(context)
     | // Calls or declares ScaffoldMessenger.of with the shown arguments. Different inputs can change its result, selection or side effects.
  13 |       .showSnackBar(SnackBar(content: Text('$message')));
     | // Calls or declares .showSnackBar with the shown arguments. Different inputs can change its result, selection or side effects.
  14 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  15 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  16 | Future<bool> perform(BuildContext context, Future<void> Function() work) async {
     | // Provides Future<bool> perform(BuildContext context, Future<void> Function() work) async { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  17 |   try {
     | // Continues the surrounding declaration or expression near Future<bool> perform(BuildContext context, Future<void> Function() work) async {. This value or token is interpreted with the adjacent lines.
  18 |     await work();
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  19 |     return true;
     | // Exits this function or callback with true. Its caller uses this return value or depends on the early exit.
  20 |   } catch (error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  21 |     if (context.mounted) showMessage(context, error);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
  22 |     return false;
     | // Exits this function or callback with false. Its caller uses this return value or depends on the early exit.
  23 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  24 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  25 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  26 | Future<bool> confirm(
     | // Provides Future<bool> confirm( to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  27 |   BuildContext context,
     | // Continues the surrounding declaration or expression near Future<bool> confirm(. This value or token is interpreted with the adjacent lines.
  28 |   String title,
     | // Continues the surrounding declaration or expression near BuildContext context,. This value or token is interpreted with the adjacent lines.
  29 |   String message,
     | // Continues the surrounding declaration or expression near String title,. This value or token is interpreted with the adjacent lines.
  30 | ) async =>
     | // Continues the surrounding declaration or expression near String message,. This value or token is interpreted with the adjacent lines.
  31 |     await showDialog<bool>(
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  32 |       context: context,
     | // Passes or defines context with context. The receiving widget, build tool or configuration reader uses that setting.
  33 |       builder: (context) => AlertDialog(
     | // Passes or defines builder with (context) => AlertDialog(. The receiving widget, build tool or configuration reader uses that setting.
  34 |         title: Text(title),
     | // Passes or defines title with Text(title). The receiving widget, build tool or configuration reader uses that setting.
  35 |         content: Text(message),
     | // Passes or defines content with Text(message). The receiving widget, build tool or configuration reader uses that setting.
  36 |         actions: [
     | // Passes or defines actions with [. The receiving widget, build tool or configuration reader uses that setting.
  37 |           TextButton(
     | // Calls or declares TextButton with the shown arguments. Different inputs can change its result, selection or side effects.
  38 |             onPressed: () => Navigator.pop(context, false),
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
  39 |             child: const Text('Batal'),
     | // Passes or defines child with const Text('Batal'). The receiving widget, build tool or configuration reader uses that setting.
  40 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  41 |           FilledButton(
     | // Calls or declares FilledButton with the shown arguments. Different inputs can change its result, selection or side effects.
  42 |             onPressed: () => Navigator.pop(context, true),
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
  43 |             child: const Text('Lanjutkan'),
     | // Passes or defines child with const Text('Lanjutkan'). The receiving widget, build tool or configuration reader uses that setting.
  44 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  45 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  46 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  47 |     ) ??
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  48 |     false;
     | // Continues the surrounding declaration or expression near ) ??. This value or token is interpreted with the adjacent lines.
  49 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  50 | // Centers the page and caps its width. A larger limit widens desktop layouts.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  51 | class PageBody extends StatelessWidget {
     | // Declares PageBody and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  52 |   const PageBody({super.key, required this.children});
     | // Continues the surrounding declaration or expression near class PageBody extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
  53 |   final List<Widget> children;
     | // Continues the surrounding declaration or expression near const PageBody({super.key, required this.children});. This value or token is interpreted with the adjacent lines.
  54 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  55 |   Widget build(BuildContext context) => Center(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  56 |     child: ConstrainedBox(
     | // Passes or defines child with ConstrainedBox(. The receiving widget, build tool or configuration reader uses that setting.
  57 |       constraints: const BoxConstraints(maxWidth: 1050),
     | // Passes or defines constraints with const BoxConstraints(maxWidth: 1050). The receiving widget, build tool or configuration reader uses that setting.
  58 |       child: ListView(
     | // Passes or defines child with ListView(. The receiving widget, build tool or configuration reader uses that setting.
  59 |         physics: const AlwaysScrollableScrollPhysics(),
     | // Passes or defines physics with const AlwaysScrollableScrollPhysics(). The receiving widget, build tool or configuration reader uses that setting.
  60 |         padding: const EdgeInsets.all(20),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
  61 |         children: children,
     | // Passes or defines children with children. The receiving widget, build tool or configuration reader uses that setting.
  62 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  63 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  64 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  65 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  66 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  67 | // Accepts a loader and renders its progress, result or error.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  68 | class DataView extends StatefulWidget {
     | // Declares DataView and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  69 |   const DataView({super.key, required this.load, required this.builder});
     | // Continues the surrounding declaration or expression near class DataView extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
  70 |   final Future<dynamic> Function() load;
     | // Continues the surrounding declaration or expression near const DataView({super.key, required this.load, required this.builder});. This value or token is interpreted with the adjacent lines.
  71 |   final Widget Function(dynamic data, VoidCallback reload) builder;
     | // Continues the surrounding declaration or expression near final Future<dynamic> Function() load;. This value or token is interpreted with the adjacent lines.
  72 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  73 |   State<DataView> createState() => DataViewState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  74 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  75 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  76 | class DataViewState extends State<DataView> {
     | // Declares DataViewState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  77 |   late Future<dynamic> _future;
     | // Continues the surrounding declaration or expression near class DataViewState extends State<DataView> {. This value or token is interpreted with the adjacent lines.
  78 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  79 |   void initState() {
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  80 |     super.initState();
     | // Calls or declares super.initState with the shown arguments. Different inputs can change its result, selection or side effects.
  81 |     _future = widget.load();
     | // Updates _future using widget.load(). Later reads see this changed value.
  82 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  83 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  84 |   // Starts a fresh request after a mutation or user retry.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  85 |   void reload() {
     | // Continues the surrounding declaration or expression near // Starts a fresh request after a mutation or user retry.. This value or token is interpreted with the adjacent lines.
  86 |     if (mounted) setState(() => _future = widget.load());
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
  87 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  88 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  89 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  90 |   Widget build(BuildContext context) => FutureBuilder<dynamic>(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  91 |     future: _future,
     | // Passes or defines future with _future. The receiving widget, build tool or configuration reader uses that setting.
  92 |     builder: (context, snapshot) {
     | // Passes or defines builder with (context, snapshot) {. The receiving widget, build tool or configuration reader uses that setting.
  93 |       if (snapshot.connectionState != ConnectionState.done) {
     | // Runs the following branch when snapshot.connectionState != ConnectionState.done is satisfied. Changing the test changes when this path runs.
  94 |         return const Center(child: CircularProgressIndicator());
     | // Exits this function or callback with const Center(child: CircularProgressIndicator()). Its caller uses this return value or depends on the early exit.
  95 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  96 |       if (snapshot.hasError) {
     | // Runs the following branch when snapshot.hasError is satisfied. Changing the test changes when this path runs.
  97 |         return Center(
     | // Exits this function or callback with Center(. Its caller uses this return value or depends on the early exit.
  98 |           child: Padding(
     | // Passes or defines child with Padding(. The receiving widget, build tool or configuration reader uses that setting.
  99 |             padding: const EdgeInsets.all(24),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 100 |             child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 101 |               mainAxisSize: MainAxisSize.min,
     | // Passes or defines mainAxisSize with MainAxisSize.min. The receiving widget, build tool or configuration reader uses that setting.
 102 |               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 103 |                 const Icon(Icons.cloud_off_outlined, size: 40, color: teal),
     | // Continues the surrounding declaration or expression near children: [. This value or token is interpreted with the adjacent lines.
 104 |                 const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near const Icon(Icons.cloud_off_outlined, size: 40, color: teal),. This value or token is interpreted with the adjacent lines.
 105 |                 Text('${snapshot.error}', textAlign: TextAlign.center),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 106 |                 const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near Text('${snapshot.error}', textAlign: TextAlign.center),. This value or token is interpreted with the adjacent lines.
 107 |                 FilledButton(onPressed: reload, child: const Text('Coba lagi')),
     | // Calls or declares FilledButton with the shown arguments. Different inputs can change its result, selection or side effects.
 108 |               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 109 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 110 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 111 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 112 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 113 |       return RefreshIndicator(
     | // Exits this function or callback with RefreshIndicator(. Its caller uses this return value or depends on the early exit.
 114 |         onRefresh: () async {
     | // Passes or defines onRefresh with () async {. The receiving widget, build tool or configuration reader uses that setting.
 115 |           reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 116 |           try {
     | // Continues the surrounding declaration or expression near reload();. This value or token is interpreted with the adjacent lines.
 117 |             await _future;
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 118 |           } catch (_) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 119 |             // The FutureBuilder renders the fetch error and retry action.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 120 |           }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 121 |         },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 122 |         child: widget.builder(snapshot.data, reload),
     | // Passes or defines child with widget.builder(snapshot.data, reload). The receiving widget, build tool or configuration reader uses that setting.
 123 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 124 |     },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 125 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 126 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 127 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 128 | // Displays a message when there are no rows to show.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 129 | class EmptyState extends StatelessWidget {
     | // Declares EmptyState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 130 |   const EmptyState(this.text, {super.key, this.icon = Icons.travel_explore});
     | // Initializes EmptyState(this.text, {super.key, this.icon from Icons.travel_explore}). Changing that initial value changes what later reads and calculations receive.
 131 |   final String text;
     | // Continues the surrounding declaration or expression near const EmptyState(this.text, {super.key, this.icon = Icons.travel_explore});. This value or token is interpreted with the adjacent lines.
 132 |   final IconData icon;
     | // Continues the surrounding declaration or expression near final String text;. This value or token is interpreted with the adjacent lines.
 133 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 134 |   Widget build(BuildContext context) => Padding(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 135 |     padding: const EdgeInsets.symmetric(vertical: 48),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 136 |     child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 137 |       children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 138 |         Icon(icon, size: 48, color: teal),
     | // Calls or declares Icon with the shown arguments. Different inputs can change its result, selection or side effects.
 139 |         const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near Icon(icon, size: 48, color: teal),. This value or token is interpreted with the adjacent lines.
 140 |         Text(text, textAlign: TextAlign.center),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 141 |       ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 142 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 143 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 144 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 145 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 146 | // Loads uploaded photos with a fallback for missing or failed images.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 147 | class Photo extends StatelessWidget {
     | // Declares Photo and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 148 |   const Photo(
     | // Continues the surrounding declaration or expression near class Photo extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
 149 |     this.url, {
     | // Continues the surrounding declaration or expression near const Photo(. This value or token is interpreted with the adjacent lines.
 150 |     super.key,
     | // Continues the surrounding declaration or expression near this.url, {. This value or token is interpreted with the adjacent lines.
 151 |     this.height = 180,
     | // Updates this.height using 180. Later reads see this changed value.
 152 |     this.fit = BoxFit.cover,
     | // Updates this.fit using BoxFit.cover. Later reads see this changed value.
 153 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 154 |   final String url;
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 155 |   final double height;
     | // Continues the surrounding declaration or expression near final String url;. This value or token is interpreted with the adjacent lines.
 156 |   final BoxFit fit;
     | // Continues the surrounding declaration or expression near final double height;. This value or token is interpreted with the adjacent lines.
 157 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 158 |   Widget build(BuildContext context) {
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 159 |     final fallback = Container(
     | // Initializes fallback from Container(. Changing that initial value changes what later reads and calculations receive.
 160 |       height: height,
     | // height sets vertical size in logical pixels; increasing it takes more room.
 161 |       color: const Color(0xFFE8EDE5),
     | // color sets the foreground or fill color for this element; choose enough contrast.
 162 |       alignment: Alignment.center,
     | // Passes or defines alignment with Alignment.center. The receiving widget, build tool or configuration reader uses that setting.
 163 |       child: const Icon(Icons.shopping_bag_outlined, size: 44, color: teal),
     | // Passes or defines child with const Icon(Icons.shopping_bag_outlined, size: 44, color: teal). The receiving widget, build tool or configuration reader uses that setting.
 164 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 165 |     if (url.isEmpty) return fallback;
     | // Runs the following branch when url.isEmpty is satisfied. Changing the test changes when this path runs.
 166 |     return Image.network(
     | // Exits this function or callback with Image.network(. Its caller uses this return value or depends on the early exit.
 167 |       url,
     | // Continues the surrounding declaration or expression near return Image.network(. This value or token is interpreted with the adjacent lines.
 168 |       height: height,
     | // height sets vertical size in logical pixels; increasing it takes more room.
 169 |       width: double.infinity,
     | // width sets horizontal size in logical pixels; increasing it can cause overflow on narrow screens.
 170 |       fit: fit,
     | // Passes or defines fit with fit. The receiving widget, build tool or configuration reader uses that setting.
 171 |       errorBuilder: (_, _, _) => fallback,
     | // Passes or defines errorBuilder with (_, _, _) => fallback. The receiving widget, build tool or configuration reader uses that setting.
 172 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 173 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 174 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 175 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 176 | // Translates one status code for display without changing backend state.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 177 | class StatusLabel extends StatelessWidget {
     | // Declares StatusLabel and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 178 |   const StatusLabel(this.status, {super.key});
     | // Continues the surrounding declaration or expression near class StatusLabel extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
 179 |   final String status;
     | // Continues the surrounding declaration or expression near const StatusLabel(this.status, {super.key});. This value or token is interpreted with the adjacent lines.
 180 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 181 |   Widget build(BuildContext context) => Text(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 182 |     statusNames[status] ?? status,
     | // Continues the surrounding declaration or expression near Widget build(BuildContext context) => Text(. This value or token is interpreted with the adjacent lines.
 183 |     style: const TextStyle(color: teal, fontWeight: FontWeight.w700),
     | // Passes or defines style with const TextStyle(color: teal, fontWeight: FontWeight.w700). The receiving widget, build tool or configuration reader uses that setting.
 184 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 185 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 186 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 187 | // Displays the submission button and handles its busy state.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 188 | class SubmitButton extends StatelessWidget {
     | // Declares SubmitButton and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 189 |   const SubmitButton({
     | // Continues the surrounding declaration or expression near class SubmitButton extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
 190 |     super.key,
     | // Continues the surrounding declaration or expression near const SubmitButton({. This value or token is interpreted with the adjacent lines.
 191 |     required this.busy,
     | // Loads or exposes d this.busy, for this file. Moving the dependency requires updating this reference.
 192 |     required this.onPressed,
     | // Loads or exposes d this.onPressed, for this file. Moving the dependency requires updating this reference.
 193 |     required this.label,
     | // Loads or exposes d this.label, for this file. Moving the dependency requires updating this reference.
 194 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 195 |   final bool busy;
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 196 |   final VoidCallback onPressed;
     | // Continues the surrounding declaration or expression near final bool busy;. This value or token is interpreted with the adjacent lines.
 197 |   final String label;
     | // Continues the surrounding declaration or expression near final VoidCallback onPressed;. This value or token is interpreted with the adjacent lines.
 198 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 199 |   Widget build(BuildContext context) => Padding(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 200 |     padding: const EdgeInsets.symmetric(vertical: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 201 |     child: FilledButton(
     | // Passes or defines child with FilledButton(. The receiving widget, build tool or configuration reader uses that setting.
 202 |       onPressed: busy ? null : onPressed,
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 203 |       child: busy
     | // Passes or defines child with busy. The receiving widget, build tool or configuration reader uses that setting.
 204 |           ? const SizedBox(
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 205 |               width: 22,
     | // width sets horizontal size in logical pixels; increasing it can cause overflow on narrow screens.
 206 |               height: 22,
     | // height sets vertical size in logical pixels; increasing it takes more room.
 207 |               child: CircularProgressIndicator(strokeWidth: 2),
     | // Passes or defines child with CircularProgressIndicator(strokeWidth: 2). The receiving widget, build tool or configuration reader uses that setting.
 208 |             )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 209 |           : Text(label),
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 210 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 211 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 212 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 213 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 214 | String? requiredText(String? value) =>
     | // Provides String? requiredText(String? value) => to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 215 |     value == null || value.trim().isEmpty ? 'Wajib diisi' : null;
     | // Updates value using = null || value.trim().isEmpty ? 'Wajib diisi' : null. Later reads see this changed value.
 216 | String? positiveNumber(String? value) => (int.tryParse(value ?? '') ?? 0) <= 0
     | // Continues the surrounding declaration or expression near value == null || value.trim().isEmpty ? 'Wajib diisi' : null;. This value or token is interpreted with the adjacent lines.
 217 |     ? 'Masukkan angka lebih dari 0'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 218 |     : null;
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 219 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 220 | // Applies shared styling and validation to a form field.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 221 | class Input extends StatelessWidget {
     | // Declares Input and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 222 |   const Input(
     | // Continues the surrounding declaration or expression near class Input extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
 223 |     this.controller,
     | // Continues the surrounding declaration or expression near const Input(. This value or token is interpreted with the adjacent lines.
 224 |     this.label, {
     | // Continues the surrounding declaration or expression near this.controller,. This value or token is interpreted with the adjacent lines.
 225 |     super.key,
     | // Continues the surrounding declaration or expression near this.label, {. This value or token is interpreted with the adjacent lines.
 226 |     this.lines = 1,
     | // Updates this.lines using 1. Later reads see this changed value.
 227 |     this.number = false,
     | // Updates this.number using false. Later reads see this changed value.
 228 |     this.secret = false,
     | // Updates this.secret using false. Later reads see this changed value.
 229 |     this.validator,
     | // Continues the surrounding declaration or expression near this.secret = false,. This value or token is interpreted with the adjacent lines.
 230 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 231 |   final TextEditingController controller;
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 232 |   final String label;
     | // Continues the surrounding declaration or expression near final TextEditingController controller;. This value or token is interpreted with the adjacent lines.
 233 |   final int lines;
     | // Continues the surrounding declaration or expression near final String label;. This value or token is interpreted with the adjacent lines.
 234 |   final bool number;
     | // Continues the surrounding declaration or expression near final int lines;. This value or token is interpreted with the adjacent lines.
 235 |   final bool secret;
     | // Continues the surrounding declaration or expression near final bool number;. This value or token is interpreted with the adjacent lines.
 236 |   final String? Function(String?)? validator;
     | // Continues the surrounding declaration or expression near final bool secret;. This value or token is interpreted with the adjacent lines.
 237 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 238 |   Widget build(BuildContext context) => Padding(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 239 |     padding: const EdgeInsets.only(bottom: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 240 |     child: TextFormField(
     | // Passes or defines child with TextFormField(. The receiving widget, build tool or configuration reader uses that setting.
 241 |       controller: controller,
     | // controller connects the field to its saved input; using another controller reads or edits a different value.
 242 |       obscureText: secret,
     | // Passes or defines obscureText with secret. The receiving widget, build tool or configuration reader uses that setting.
 243 |       maxLines: lines,
     | // Passes or defines maxLines with lines. The receiving widget, build tool or configuration reader uses that setting.
 244 |       keyboardType: number ? TextInputType.number : TextInputType.text,
     | // Passes or defines keyboardType with number ? TextInputType.number : TextInputType.text. The receiving widget, build tool or configuration reader uses that setting.
 245 |       decoration: InputDecoration(
     | // Passes or defines decoration with InputDecoration(. The receiving widget, build tool or configuration reader uses that setting.
 246 |         labelText: label,
     | // Passes or defines labelText with label. The receiving widget, build tool or configuration reader uses that setting.
 247 |         alignLabelWithHint: lines > 1,
     | // Passes or defines alignLabelWithHint with lines > 1. The receiving widget, build tool or configuration reader uses that setting.
 248 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 249 |       // Uses the caller validator when supplied, otherwise requires text. Making a field optional here does not loosen server validation.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 250 |       validator: validator ?? requiredText,
     | // validator decides which input is rejected in the form; PHP still validates the submitted value.
 251 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 252 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 253 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
