# lib/trips.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/lib/trips.dart)

1033 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import 'dart:async';
     | // Loads or exposes dart:async for this file. Moving the dependency requires updating this reference.
   2 | import 'dart:convert';
     | // Loads or exposes dart:convert for this file. Moving the dependency requires updating this reference.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | import 'package:flutter/foundation.dart';
     | // Loads or exposes package:flutter/foundation.dart for this file. Moving the dependency requires updating this reference.
   5 | import 'package:flutter/material.dart';
     | // Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires updating this reference.
   6 | import 'package:flutter_map/flutter_map.dart';
     | // Loads or exposes package:flutter_map/flutter_map.dart for this file. Moving the dependency requires updating this reference.
   7 | import 'package:geolocator/geolocator.dart';
     | // Loads or exposes package:geolocator/geolocator.dart for this file. Moving the dependency requires updating this reference.
   8 | import 'package:image_picker/image_picker.dart';
     | // Loads or exposes package:image_picker/image_picker.dart for this file. Moving the dependency requires updating this reference.
   9 | import 'package:latlong2/latlong.dart';
     | // Loads or exposes package:latlong2/latlong.dart for this file. Moving the dependency requires updating this reference.
  10 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  11 | import 'data.dart';
     | // Loads or exposes data.dart for this file. Moving the dependency requires updating this reference.
  12 | import 'widgets.dart';
     | // Loads or exposes widgets.dart for this file. Moving the dependency requires updating this reference.
  13 | import 'catalog.dart';
     | // Loads or exposes catalog.dart for this file. Moving the dependency requires updating this reference.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | // Shows trips from the API for the active role.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  16 | class TripsScreen extends StatelessWidget {
     | // Declares TripsScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  17 |   const TripsScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class TripsScreen extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
  18 |   final Session session;
     | // Continues the surrounding declaration or expression near const TripsScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
  19 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  20 |   Widget build(BuildContext context) => DataView(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  21 |     load: () => session.request('trips', {'mine': session.isSeller}),
     | // Passes or defines load with () => session.request('trips', {'mine': session.isSeller}). The receiving widget, build tool or configuration reader uses that setting.
  22 |     builder: (data, reload) {
     | // Passes or defines builder with (data, reload) {. The receiving widget, build tool or configuration reader uses that setting.
  23 |       final trips = records(data);
     | // Initializes trips from records(data). Changing that initial value changes what later reads and calculations receive.
  24 |       return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
  25 |         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  26 |           Row(
     | // Calls or declares Row with the shown arguments. Different inputs can change its result, selection or side effects.
  27 |             children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  28 |               Expanded(
     | // Calls or declares Expanded with the shown arguments. Different inputs can change its result, selection or side effects.
  29 |                 child: Text(
     | // Passes or defines child with Text(. The receiving widget, build tool or configuration reader uses that setting.
  30 |                   session.isSeller ? 'Trip saya' : 'Jelajahi trip',
     | // Continues the surrounding declaration or expression near child: Text(. This value or token is interpreted with the adjacent lines.
  31 |                   style: Theme.of(context).textTheme.headlineSmall,
     | // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The receiving widget, build tool or configuration reader uses that setting.
  32 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  33 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  34 |               if (session.isSeller)
     | // Runs the following branch when session.isSeller is satisfied. Changing the test changes when this path runs.
  35 |                 FilledButton.icon(
     | // Calls or declares FilledButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
  36 |                   onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
  37 |                     await openPage(context, TripEditor(session: session));
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  38 |                     reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
  39 |                   },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  40 |                   icon: const Icon(Icons.add),
     | // Passes or defines icon with const Icon(Icons.add). The receiving widget, build tool or configuration reader uses that setting.
  41 |                   label: const Text('Buka trip'),
     | // Passes or defines label with const Text('Buka trip'). The receiving widget, build tool or configuration reader uses that setting.
  42 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  43 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  44 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  45 |           const SizedBox(height: 20),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  46 |           if (trips.isEmpty)
     | // Runs the following branch when trips.isEmpty is satisfied. Changing the test changes when this path runs.
  47 |             EmptyState(
     | // Calls or declares EmptyState with the shown arguments. Different inputs can change its result, selection or side effects.
  48 |               session.isSeller
     | // Continues the surrounding declaration or expression near EmptyState(. This value or token is interpreted with the adjacent lines.
  49 |                   ? 'Buka trip pertama untuk mulai menerima titipan.'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  50 |                   : 'Belum ada trip aktif.',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  51 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  52 |           ...trips.map(
     | // Calls or declares ...trips.map with the shown arguments. Different inputs can change its result, selection or side effects.
  53 |             (trip) => Card(
     | // Continues the surrounding declaration or expression near ...trips.map(. This value or token is interpreted with the adjacent lines.
  54 |               child: ListTile(
     | // Passes or defines child with ListTile(. The receiving widget, build tool or configuration reader uses that setting.
  55 |                 contentPadding: const EdgeInsets.all(20),
     | // Passes or defines contentPadding with const EdgeInsets.all(20). The receiving widget, build tool or configuration reader uses that setting.
  56 |                 leading: const Icon(Icons.flight_takeoff, color: teal),
     | // Passes or defines leading with const Icon(Icons.flight_takeoff, color: teal). The receiving widget, build tool or configuration reader uses that setting.
  57 |                 title: Text(
     | // Passes or defines title with Text(. The receiving widget, build tool or configuration reader uses that setting.
  58 |                   trip.string('name'),
     | // Calls or declares trip.string with the shown arguments. Different inputs can change its result, selection or side effects.
  59 |                   style: const TextStyle(fontWeight: FontWeight.w700),
     | // Passes or defines style with const TextStyle(fontWeight: FontWeight.w700). The receiving widget, build tool or configuration reader uses that setting.
  60 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  61 |                 subtitle: Column(
     | // Passes or defines subtitle with Column(. The receiving widget, build tool or configuration reader uses that setting.
  62 |                   crossAxisAlignment: CrossAxisAlignment.start,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving widget, build tool or configuration reader uses that setting.
  63 |                   children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  64 |                     Text(trip.string('destination')),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |                     const SizedBox(height: 6),
     | // Continues the surrounding declaration or expression near Text(trip.string('destination')),. This value or token is interpreted with the adjacent lines.
  66 |                     Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
  67 |                       '${trip.string('departure')} — ${trip.string('return_date')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  68 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  69 |                     StatusLabel(trip.string('status')),
     | // Calls or declares StatusLabel with the shown arguments. Different inputs can change its result, selection or side effects.
  70 |                   ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  71 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  72 |                 trailing: const Icon(Icons.chevron_right),
     | // Passes or defines trailing with const Icon(Icons.chevron_right). The receiving widget, build tool or configuration reader uses that setting.
  73 |                 onTap: () async {
     | // Passes or defines onTap with () async {. The receiving widget, build tool or configuration reader uses that setting.
  74 |                   await openPage(
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  75 |                     context,
     | // Continues the surrounding declaration or expression near await openPage(. This value or token is interpreted with the adjacent lines.
  76 |                     TripScreen(session: session, id: trip.number('id')),
     | // Calls or declares TripScreen with the shown arguments. Different inputs can change its result, selection or side effects.
  77 |                   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  78 |                   reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
  79 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  80 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  81 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  82 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  83 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  84 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  85 |     },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  86 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  87 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  88 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  89 | // Displays products, buyer requests and check-in history for one trip ID.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  90 | class TripScreen extends StatefulWidget {
     | // Declares TripScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  91 |   const TripScreen({super.key, required this.session, required this.id});
     | // Continues the surrounding declaration or expression near class TripScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
  92 |   final Session session;
     | // Continues the surrounding declaration or expression near const TripScreen({super.key, required this.session, required this.id});. This value or token is interpreted with the adjacent lines.
  93 |   final int id;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
  94 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  95 |   State<TripScreen> createState() => _TripScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  96 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  97 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  98 | class _TripScreenState extends State<TripScreen> {
     | // Declares _TripScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  99 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 100 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 101 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 102 |     appBar: AppBar(title: const Text('Detail trip')),
     | // Passes or defines appBar with AppBar(title: const Text('Detail trip')). The receiving widget, build tool or configuration reader uses that setting.
 103 |     body: DataView(
     | // Passes or defines body with DataView(. The receiving widget, build tool or configuration reader uses that setting.
 104 |       load: () => widget.session.request('trip', {'id': widget.id}),
     | // Passes or defines load with () => widget.session.request('trip', {'id': widget.id}). The receiving widget, build tool or configuration reader uses that setting.
 105 |       builder: (value, reload) {
     | // Passes or defines builder with (value, reload) {. The receiving widget, build tool or configuration reader uses that setting.
 106 |         final trip = value as Json;
     | // Initializes trip from value as Json. Changing that initial value changes what later reads and calculations receive.
 107 |         final own =
     | // Initializes own from the expression below. Changing that initial value changes what later reads and calculations receive.
 108 |             trip.number('owner_id') == widget.session.userId &&
     | // Calls or declares trip.number with the shown arguments. Different inputs can change its result, selection or side effects.
 109 |             widget.session.isSeller;
     | // Continues the surrounding declaration or expression near trip.number('owner_id') == widget.session.userId &&. This value or token is interpreted with the adjacent lines.
 110 |         final active = ['open', 'live'].contains(trip.string('status'));
     | // Initializes active from ['open', 'live'].contains(trip.string('status')). Changing that initial value changes what later reads and calculations receive.
 111 |         Future<void> edit(Widget page) async {
     | // Continues the surrounding declaration or expression near final active = ['open', 'live'].contains(trip.string('status'));. This value or token is interpreted with the adjacent lines.
 112 |           await openPage(context, page);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 113 |           reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 114 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 115 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 116 |         return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
 117 |           children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 118 |             StatusLabel(trip.string('status')),
     | // Calls or declares StatusLabel with the shown arguments. Different inputs can change its result, selection or side effects.
 119 |             const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near StatusLabel(trip.string('status')),. This value or token is interpreted with the adjacent lines.
 120 |             Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 121 |               trip.string('name'),
     | // Calls or declares trip.string with the shown arguments. Different inputs can change its result, selection or side effects.
 122 |               style: Theme.of(context).textTheme.headlineLarge,
     | // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The receiving widget, build tool or configuration reader uses that setting.
 123 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 124 |             const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 125 |             Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 126 |               '${trip.string('destination')} · ${trip.string('owner_name')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 127 |               style: const TextStyle(fontSize: 18, color: teal),
     | // Passes or defines style with const TextStyle(fontSize: 18, color: teal). The receiving widget, build tool or configuration reader uses that setting.
 128 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 129 |             const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 130 |             Text('${trip.string('departure')} — ${trip.string('return_date')}'),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 131 |             const SizedBox(height: 20),
     | // Continues the surrounding declaration or expression near Text('${trip.string('departure')} — ${trip.string('return_date')}'),. This value or token is interpreted with the adjacent lines.
 132 |             Wrap(
     | // Calls or declares Wrap with the shown arguments. Different inputs can change its result, selection or side effects.
 133 |               spacing: 10,
     | // spacing sets the gap between items; increasing it fits fewer items in a row.
 134 |               runSpacing: 10,
     | // Passes or defines runSpacing with 10. The receiving widget, build tool or configuration reader uses that setting.
 135 |               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 136 |                 OutlinedButton.icon(
     | // Calls or declares OutlinedButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 137 |                   onPressed: () => edit(
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 138 |                     TrackingScreen(session: widget.session, tripId: widget.id),
     | // Calls or declares TrackingScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 139 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 140 |                   icon: const Icon(Icons.map_outlined),
     | // Passes or defines icon with const Icon(Icons.map_outlined). The receiving widget, build tool or configuration reader uses that setting.
 141 |                   label: const Text('Lacak trip'),
     | // Passes or defines label with const Text('Lacak trip'). The receiving widget, build tool or configuration reader uses that setting.
 142 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 143 |                 if (own && active) ...[
     | // Runs the following branch when own && active is satisfied. Changing the test changes when this path runs.
 144 |                   OutlinedButton.icon(
     | // Calls or declares OutlinedButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 145 |                     onPressed: () =>
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 146 |                         edit(TripEditor(session: widget.session, trip: trip)),
     | // Calls or declares edit with the shown arguments. Different inputs can change its result, selection or side effects.
 147 |                     icon: const Icon(Icons.edit_outlined),
     | // Passes or defines icon with const Icon(Icons.edit_outlined). The receiving widget, build tool or configuration reader uses that setting.
 148 |                     label: const Text('Edit trip'),
     | // Passes or defines label with const Text('Edit trip'). The receiving widget, build tool or configuration reader uses that setting.
 149 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 150 |                   FilledButton.icon(
     | // Calls or declares FilledButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 151 |                     onPressed: () => edit(
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 152 |                       ProductEditor(session: widget.session, tripId: widget.id),
     | // Calls or declares ProductEditor with the shown arguments. Different inputs can change its result, selection or side effects.
 153 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 154 |                     icon: const Icon(Icons.add),
     | // Passes or defines icon with const Icon(Icons.add). The receiving widget, build tool or configuration reader uses that setting.
 155 |                     label: const Text('Tambah barang'),
     | // Passes or defines label with const Text('Tambah barang'). The receiving widget, build tool or configuration reader uses that setting.
 156 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 157 |                   OutlinedButton(
     | // Calls or declares OutlinedButton with the shown arguments. Different inputs can change its result, selection or side effects.
 158 |                     onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 159 |                         ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 160 |                         : () async {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 161 |                             final next = trip.string('status') == 'open'
     | // Initializes next from trip.string('status') == 'open'. Changing that initial value changes what later reads and calculations receive.
 162 |                                 ? 'live'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 163 |                                 : 'finished';
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 164 |                             if (!await confirm(
     | // Runs the following branch when !await confirm( is satisfied. Changing the test changes when this path runs.
 165 |                               context,
     | // Continues the surrounding declaration or expression near if (!await confirm(. This value or token is interpreted with the adjacent lines.
 166 |                               'Ubah status trip?',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 167 |                               next == 'live'
     | // Updates next using = 'live'. Later reads see this changed value.
 168 |                                   ? 'Mulai perjalanan sesuai tanggal trip.'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 169 |                                   : 'Tutup katalog trip ini. Pesanan yang berjalan tetap perlu diselesaikan.',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 170 |                             )) {
     | // Continues the surrounding declaration or expression near : 'Tutup katalog trip ini. Pesanan yang berjalan tetap perlu diselesaikan.',. This value or token is interpreted with the adjacent lines.
 171 |                               return;
     | // Exits this function or callback with no value. Its caller uses this return value or depends on the early exit.
 172 |                             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 173 |                             // Avoid updating or navigating from a screen that was closed while waiting for an async result.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 174 |                             if (!mounted || !context.mounted) return;
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 175 |                             setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 176 |                             if (await perform(context, () async {
     | // Runs the following branch when await perform(context, ( is satisfied. Changing the test changes when this path runs.
 177 |                               await widget.session.request('trip_status', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 178 |                                 'id': widget.id,
     | // Sets the id object or request field to widget.id. A renamed wire key must match the code that reads it.
 179 |                                 'status': next,
     | // Sets the status object or request field to next. A renamed wire key must match the code that reads it.
 180 |                               });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 181 |                             })) {
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 182 |                               reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 183 |                             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 184 |                             if (mounted) setState(() => _busy = false);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 185 |                           },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 186 |                     child: Text(
     | // Passes or defines child with Text(. The receiving widget, build tool or configuration reader uses that setting.
 187 |                       trip.string('status') == 'open'
     | // Calls or declares trip.string with the shown arguments. Different inputs can change its result, selection or side effects.
 188 |                           ? 'Mulai live trip'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 189 |                           : 'Selesaikan trip',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 190 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 191 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 192 |                   if (trip.string('status') == 'live')
     | // Runs the following branch when trip.string('status') == 'live' is satisfied. Changing the test changes when this path runs.
 193 |                     FilledButton.icon(
     | // Calls or declares FilledButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 194 |                       onPressed: () => edit(
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 195 |                         CheckinEditor(
     | // Calls or declares CheckinEditor with the shown arguments. Different inputs can change its result, selection or side effects.
 196 |                           session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 197 |                           tripId: widget.id,
     | // Passes or defines tripId with widget.id. The receiving widget, build tool or configuration reader uses that setting.
 198 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 199 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 200 |                       icon: const Icon(Icons.my_location),
     | // Passes or defines icon with const Icon(Icons.my_location). The receiving widget, build tool or configuration reader uses that setting.
 201 |                       label: const Text('Check-in lokasi saat ini'),
     | // Passes or defines label with const Text('Check-in lokasi saat ini'). The receiving widget, build tool or configuration reader uses that setting.
 202 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 203 |                 ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 204 |                 if (!widget.session.isSeller &&
     | // Runs the following branch when !widget.session.isSeller && is satisfied. Changing the test changes when this path runs.
 205 |                     trip.number('owner_id') != widget.session.userId &&
     | // Calls or declares trip.number with the shown arguments. Different inputs can change its result, selection or side effects.
 206 |                     active)
     | // Continues the surrounding declaration or expression near trip.number('owner_id') != widget.session.userId &&. This value or token is interpreted with the adjacent lines.
 207 |                   FilledButton.icon(
     | // Calls or declares FilledButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 208 |                     onPressed: () => edit(
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 209 |                       RequestEditor(session: widget.session, tripId: widget.id),
     | // Calls or declares RequestEditor with the shown arguments. Different inputs can change its result, selection or side effects.
 210 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 211 |                     icon: const Icon(Icons.add_comment_outlined),
     | // Passes or defines icon with const Icon(Icons.add_comment_outlined). The receiving widget, build tool or configuration reader uses that setting.
 212 |                     label: const Text('Request barang'),
     | // Passes or defines label with const Text('Request barang'). The receiving widget, build tool or configuration reader uses that setting.
 213 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 214 |               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 215 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 216 |             const Divider(height: 40),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 217 |             Text('Katalog trip', style: Theme.of(context).textTheme.titleLarge),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 218 |             const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near Text('Katalog trip', style: Theme.of(context).textTheme.titleLarge),. This value or token is interpreted with the adjacent lines.
 219 |             if (trip.rows('products').isEmpty)
     | // Runs the following branch when trip.rows('products').isEmpty is satisfied. Changing the test changes when this path runs.
 220 |               const EmptyState('Belum ada barang di trip ini.'),
     | // Continues the surrounding declaration or expression near if (trip.rows('products').isEmpty). This value or token is interpreted with the adjacent lines.
 221 |             if (own)
     | // Runs the following branch when own is satisfied. Changing the test changes when this path runs.
 222 |               ...trip
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 223 |                   .rows('products')
     | // Calls or declares .rows with the shown arguments. Different inputs can change its result, selection or side effects.
 224 |                   .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 225 |                     (product) => Card(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 226 |                       child: ListTile(
     | // Passes or defines child with ListTile(. The receiving widget, build tool or configuration reader uses that setting.
 227 |                         title: Text(product.string('name')),
     | // Passes or defines title with Text(product.string('name')). The receiving widget, build tool or configuration reader uses that setting.
 228 |                         subtitle: Text(
     | // Passes or defines subtitle with Text(. The receiving widget, build tool or configuration reader uses that setting.
 229 |                           '${money(product.number('price'))} · Stok ${product.number('stock')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 230 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 231 |                         trailing: const Icon(Icons.edit_outlined),
     | // Passes or defines trailing with const Icon(Icons.edit_outlined). The receiving widget, build tool or configuration reader uses that setting.
 232 |                         onTap: () => edit(
     | // Passes or defines onTap with () => edit(. The receiving widget, build tool or configuration reader uses that setting.
 233 |                           ProductEditor(
     | // Calls or declares ProductEditor with the shown arguments. Different inputs can change its result, selection or side effects.
 234 |                             session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 235 |                             tripId: widget.id,
     | // Passes or defines tripId with widget.id. The receiving widget, build tool or configuration reader uses that setting.
 236 |                             product: product,
     | // Passes or defines product with product. The receiving widget, build tool or configuration reader uses that setting.
 237 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 238 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 239 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 240 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 241 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 242 |             if (!own)
     | // Runs the following branch when !own is satisfied. Changing the test changes when this path runs.
 243 |               ProductGrid(
     | // Calls or declares ProductGrid with the shown arguments. Different inputs can change its result, selection or side effects.
 244 |                 session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 245 |                 products: trip.rows('products'),
     | // Passes or defines products with trip.rows('products'). The receiving widget, build tool or configuration reader uses that setting.
 246 |                 onReturn: reload,
     | // Passes or defines onReturn with reload. The receiving widget, build tool or configuration reader uses that setting.
 247 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 248 |             const Divider(height: 40),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 249 |             Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 250 |               'Request barang',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 251 |               style: Theme.of(context).textTheme.titleLarge,
     | // Passes or defines style with Theme.of(context).textTheme.titleLarge. The receiving widget, build tool or configuration reader uses that setting.
 252 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 253 |             if (trip.rows('requests').isEmpty)
     | // Runs the following branch when trip.rows('requests').isEmpty is satisfied. Changing the test changes when this path runs.
 254 |               const Padding(
     | // Continues the surrounding declaration or expression near if (trip.rows('requests').isEmpty). This value or token is interpreted with the adjacent lines.
 255 |                 padding: EdgeInsets.symmetric(vertical: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 256 |                 child: Text('Belum ada request.'),
     | // Passes or defines child with Text('Belum ada request.'). The receiving widget, build tool or configuration reader uses that setting.
 257 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 258 |             ...trip
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 259 |                 .rows('requests')
     | // Calls or declares .rows with the shown arguments. Different inputs can change its result, selection or side effects.
 260 |                 .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 261 |                   (request) => Card(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 262 |                     child: Padding(
     | // Passes or defines child with Padding(. The receiving widget, build tool or configuration reader uses that setting.
 263 |                       padding: const EdgeInsets.all(16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 264 |                       child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 265 |                         crossAxisAlignment: CrossAxisAlignment.start,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving widget, build tool or configuration reader uses that setting.
 266 |                         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 267 |                           Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 268 |                             request.string('name'),
     | // Calls or declares request.string with the shown arguments. Different inputs can change its result, selection or side effects.
 269 |                             style: const TextStyle(fontWeight: FontWeight.w700),
     | // Passes or defines style with const TextStyle(fontWeight: FontWeight.w700). The receiving widget, build tool or configuration reader uses that setting.
 270 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 271 |                           Text(request.string('description')),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 272 |                           Text('Dari ${request.string('buyer_name')}'),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 273 |                           StatusLabel(request.string('status')),
     | // Calls or declares StatusLabel with the shown arguments. Different inputs can change its result, selection or side effects.
 274 |                           if (own &&
     | // Runs the following branch when own && is satisfied. Changing the test changes when this path runs.
 275 |                               active &&
     | // Continues the surrounding declaration or expression near if (own &&. This value or token is interpreted with the adjacent lines.
 276 |                               request.string('status') == 'pending')
     | // Calls or declares request.string with the shown arguments. Different inputs can change its result, selection or side effects.
 277 |                             Wrap(
     | // Calls or declares Wrap with the shown arguments. Different inputs can change its result, selection or side effects.
 278 |                               spacing: 12,
     | // spacing sets the gap between items; increasing it fits fewer items in a row.
 279 |                               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 280 |                                 TextButton(
     | // Calls or declares TextButton with the shown arguments. Different inputs can change its result, selection or side effects.
 281 |                                   onPressed: () => edit(
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 282 |                                     ProductEditor(
     | // Calls or declares ProductEditor with the shown arguments. Different inputs can change its result, selection or side effects.
 283 |                                       session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 284 |                                       tripId: widget.id,
     | // Passes or defines tripId with widget.id. The receiving widget, build tool or configuration reader uses that setting.
 285 |                                       request: request,
     | // Passes or defines request with request. The receiving widget, build tool or configuration reader uses that setting.
 286 |                                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 287 |                                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 288 |                                   child: const Text('Setujui & buat barang'),
     | // Passes or defines child with const Text('Setujui & buat barang'). The receiving widget, build tool or configuration reader uses that setting.
 289 |                                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 290 |                                 TextButton(
     | // Calls or declares TextButton with the shown arguments. Different inputs can change its result, selection or side effects.
 291 |                                   onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 292 |                                       ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 293 |                                       : () async {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 294 |                                           setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 295 |                                           if (await perform(context, () async {
     | // Runs the following branch when await perform(context, ( is satisfied. Changing the test changes when this path runs.
 296 |                                             await widget.session.request(
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 297 |                                               'review_request',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 298 |                                               {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 299 |                                                 'id': request.number('id'),
     | // Sets the id object or request field to request.number('id'). A renamed wire key must match the code that reads it.
 300 |                                                 'approve': false,
     | // Sets the approve object or request field to false. A renamed wire key must match the code that reads it.
 301 |                                               },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 302 |                                             );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 303 |                                           })) {
     | // Continues the surrounding declaration or expression near );. This value or token is interpreted with the adjacent lines.
 304 |                                             reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 305 |                                           }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 306 |                                           if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 307 |                                             setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 308 |                                           }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 309 |                                         },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 310 |                                   child: const Text('Tolak'),
     | // Passes or defines child with const Text('Tolak'). The receiving widget, build tool or configuration reader uses that setting.
 311 |                                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 312 |                               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 313 |                             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 314 |                         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 315 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 316 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 317 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 318 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 319 |             if (own) ...[
     | // Runs the following branch when own is satisfied. Changing the test changes when this path runs.
 320 |               const Divider(height: 40),
     | // Continues the surrounding declaration or expression near if (own) ...[. This value or token is interpreted with the adjacent lines.
 321 |               Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 322 |                 'Ringkasan belanja',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 323 |                 style: Theme.of(context).textTheme.titleLarge,
     | // Passes or defines style with Theme.of(context).textTheme.titleLarge. The receiving widget, build tool or configuration reader uses that setting.
 324 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 325 |               if (trip.rows('summary').isEmpty)
     | // Runs the following branch when trip.rows('summary').isEmpty is satisfied. Changing the test changes when this path runs.
 326 |                 const Padding(
     | // Continues the surrounding declaration or expression near if (trip.rows('summary').isEmpty). This value or token is interpreted with the adjacent lines.
 327 |                   padding: EdgeInsets.symmetric(vertical: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 328 |                   child: Text('Belum ada pesanan.'),
     | // Passes or defines child with Text('Belum ada pesanan.'). The receiving widget, build tool or configuration reader uses that setting.
 329 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 330 |               ...trip
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 331 |                   .rows('summary')
     | // Calls or declares .rows with the shown arguments. Different inputs can change its result, selection or side effects.
 332 |                   .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 333 |                     (item) => ListTile(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 334 |                       contentPadding: EdgeInsets.zero,
     | // Passes or defines contentPadding with EdgeInsets.zero. The receiving widget, build tool or configuration reader uses that setting.
 335 |                       title: Text(item.string('name')),
     | // Passes or defines title with Text(item.string('name')). The receiving widget, build tool or configuration reader uses that setting.
 336 |                       subtitle: Text('${item.number('quantity')} barang'),
     | // Passes or defines subtitle with Text('${item.number('quantity')} barang'). The receiving widget, build tool or configuration reader uses that setting.
 337 |                       trailing: Text(money(item.number('total'))),
     | // Passes or defines trailing with Text(money(item.number('total'))). The receiving widget, build tool or configuration reader uses that setting.
 338 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 339 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 340 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 341 |           ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 342 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 343 |       },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 344 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 345 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 346 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 347 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 348 | // Creates or edits trip dates and destination. Existing values prefill the editor.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 349 | class TripEditor extends StatefulWidget {
     | // Declares TripEditor and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 350 |   const TripEditor({super.key, required this.session, this.trip});
     | // Continues the surrounding declaration or expression near class TripEditor extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 351 |   final Session session;
     | // Continues the surrounding declaration or expression near const TripEditor({super.key, required this.session, this.trip});. This value or token is interpreted with the adjacent lines.
 352 |   final Json? trip;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 353 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 354 |   State<TripEditor> createState() => _TripEditorState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 355 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 356 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 357 | class _TripEditorState extends State<TripEditor> {
     | // Declares _TripEditorState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 358 |   final _form = GlobalKey<FormState>();
     | // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later reads and calculations receive.
 359 |   late final _name = TextEditingController(text: widget.trip?.string('name'));
     | // Initializes final _name from TextEditingController(text: widget.trip?.string('name')). Changing that initial value changes what later reads and calculations receive.
 360 |   late final _destination = TextEditingController(
     | // Initializes final _destination from TextEditingController(. Changing that initial value changes what later reads and calculations receive.
 361 |     text: widget.trip?.string('destination'),
     | // Passes or defines text with widget.trip?.string('destination'). The receiving widget, build tool or configuration reader uses that setting.
 362 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 363 |   late final _departure = TextEditingController(
     | // Initializes final _departure from TextEditingController(. Changing that initial value changes what later reads and calculations receive.
 364 |     text: widget.trip?.string('departure'),
     | // Passes or defines text with widget.trip?.string('departure'). The receiving widget, build tool or configuration reader uses that setting.
 365 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 366 |   late final _return = TextEditingController(
     | // Initializes final _return from TextEditingController(. Changing that initial value changes what later reads and calculations receive.
 367 |     text: widget.trip?.string('return_date'),
     | // Passes or defines text with widget.trip?.string('return_date'). The receiving widget, build tool or configuration reader uses that setting.
 368 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 369 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 370 |   // Opens the date picker for the controller supplied by the caller.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 371 |   Future<void> _pick(TextEditingController controller) async {
     | // Continues the surrounding declaration or expression near // Opens the date picker for the controller supplied by the caller.. This value or token is interpreted with the adjacent lines.
 372 |     final date = await showDatePicker(
     | // Initializes date from await showDatePicker(. Changing that initial value changes what later reads and calculations receive.
 373 |       context: context,
     | // Passes or defines context with context. The receiving widget, build tool or configuration reader uses that setting.
 374 |       initialDate: DateTime.tryParse(controller.text) ?? DateTime.now(),
     | // Passes or defines initialDate with DateTime.tryParse(controller.text) ?? DateTime.now(). The receiving widget, build tool or configuration reader uses that setting.
 375 |       // Sets the earliest selectable date. This changes the picker only; the API still validates submitted dates.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 376 |       firstDate: DateTime(2020),
     | // Passes or defines firstDate with DateTime(2020). The receiving widget, build tool or configuration reader uses that setting.
 377 |       // Sets the latest selectable date. Raising it expands picker choices.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 378 |       lastDate: DateTime(2100),
     | // Passes or defines lastDate with DateTime(2100). The receiving widget, build tool or configuration reader uses that setting.
 379 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 380 |     if (date != null) controller.text = date.toIso8601String().substring(0, 10);
     | // Runs the following branch when date != null) controller.text = date.toIso8601String().substring(0, 10 is satisfied. Changing the test changes when this path runs.
 381 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 382 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 383 |   Future<void> _submit() async {
     | // Provides Future<void> _submit() async { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 384 |     if (!_form.currentState!.validate()) return;
     | // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the test changes when this path runs.
 385 |     if (_return.text.compareTo(_departure.text) < 0) {
     | // Runs the following branch when _return.text.compareTo(_departure.text) < 0 is satisfied. Changing the test changes when this path runs.
 386 |       showMessage(context, 'Tanggal kembali harus setelah tanggal berangkat.');
     | // Calls or declares showMessage with the shown arguments. Different inputs can change its result, selection or side effects.
 387 |       return;
     | // Exits this function or callback with no value. Its caller uses this return value or depends on the early exit.
 388 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 389 |     setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 390 |     final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 391 |       await widget.session.request('save_trip', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 392 |         if (widget.trip != null) 'id': widget.trip!.number('id'),
     | // Runs the following branch when widget.trip != null) 'id': widget.trip!.number('id' is satisfied. Changing the test changes when this path runs.
 393 |         'name': _name.text,
     | // Sets the name object or request field to _name.text. A renamed wire key must match the code that reads it.
 394 |         'destination': _destination.text,
     | // Sets the destination object or request field to _destination.text. A renamed wire key must match the code that reads it.
 395 |         'departure': _departure.text,
     | // Sets the departure object or request field to _departure.text. A renamed wire key must match the code that reads it.
 396 |         'return_date': _return.text,
     | // Sets the return_date object or request field to _return.text. A renamed wire key must match the code that reads it.
 397 |       });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 398 |     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 399 |     if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 400 |       setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 401 |       if (ok) Navigator.pop(context, true);
     | // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the test changes when this path runs.
 402 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 403 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 404 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 405 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 406 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 407 |     for (final controller in [_name, _destination, _departure, _return]) {
     | // Iterates according to final controller in [_name, _destination, _departure, _return]. Changing bounds or the source changes which entries are visited.
 408 |       controller.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 409 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 410 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 411 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 412 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 413 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 414 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 415 |     appBar: AppBar(
     | // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration reader uses that setting.
 416 |       title: Text(widget.trip == null ? 'Buka trip' : 'Edit trip'),
     | // Passes or defines title with Text(widget.trip == null ? 'Buka trip' : 'Edit trip'). The receiving widget, build tool or configuration reader uses that setting.
 417 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 418 |     body: Form(
     | // Passes or defines body with Form(. The receiving widget, build tool or configuration reader uses that setting.
 419 |       key: _form,
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
 420 |       child: PageBody(
     | // Passes or defines child with PageBody(. The receiving widget, build tool or configuration reader uses that setting.
 421 |         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 422 |           Input(_name, 'Nama trip'),
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 423 |           Input(_destination, 'Destinasi'),
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 424 |           for (final entry in {
     | // Iterates according to final entry in {. Changing bounds or the source changes which entries are visited.
 425 |             _departure: 'Tanggal berangkat',
     | // Passes or defines _departure with 'Tanggal berangkat'. The receiving widget, build tool or configuration reader uses that setting.
 426 |             _return: 'Tanggal kembali',
     | // Passes or defines _return with 'Tanggal kembali'. The receiving widget, build tool or configuration reader uses that setting.
 427 |           }.entries)
     | // Continues the surrounding declaration or expression near _return: 'Tanggal kembali',. This value or token is interpreted with the adjacent lines.
 428 |             Padding(
     | // Calls or declares Padding with the shown arguments. Different inputs can change its result, selection or side effects.
 429 |               padding: const EdgeInsets.only(bottom: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 430 |               child: TextFormField(
     | // Passes or defines child with TextFormField(. The receiving widget, build tool or configuration reader uses that setting.
 431 |                 controller: entry.key,
     | // controller connects the field to its saved input; using another controller reads or edits a different value.
 432 |                 readOnly: true,
     | // Passes or defines readOnly with true. The receiving widget, build tool or configuration reader uses that setting.
 433 |                 validator: requiredText,
     | // validator decides which input is rejected in the form; PHP still validates the submitted value.
 434 |                 onTap: () => _pick(entry.key),
     | // Passes or defines onTap with () => _pick(entry.key). The receiving widget, build tool or configuration reader uses that setting.
 435 |                 decoration: InputDecoration(
     | // Passes or defines decoration with InputDecoration(. The receiving widget, build tool or configuration reader uses that setting.
 436 |                   labelText: entry.value,
     | // Passes or defines labelText with entry.value. The receiving widget, build tool or configuration reader uses that setting.
 437 |                   suffixIcon: const Icon(Icons.calendar_today_outlined),
     | // Passes or defines suffixIcon with const Icon(Icons.calendar_today_outlined). The receiving widget, build tool or configuration reader uses that setting.
 438 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 439 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 440 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 441 |           SubmitButton(busy: _busy, onPressed: _submit, label: 'Simpan trip'),
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 442 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 443 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 444 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 445 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 446 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 447 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 448 | // Lets the user pick a photo and uploads it to the PHP endpoint. Cancellation returns no path.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 449 | Future<String?> pickAndUpload(
     | // Continues the surrounding declaration or expression near // Lets the user pick a photo and uploads it to the PHP endpoint. Cancellation return. This value or token is interpreted with the adjacent lines.
 450 |   BuildContext context,
     | // Continues the surrounding declaration or expression near Future<String?> pickAndUpload(. This value or token is interpreted with the adjacent lines.
 451 |   Session session, {
     | // Continues the surrounding declaration or expression near BuildContext context,. This value or token is interpreted with the adjacent lines.
 452 |   bool selfie = false,
     | // Initializes selfie from false. Changing that initial value changes what later reads and calculations receive.
 453 | }) async {
     | // Continues the surrounding declaration or expression near bool selfie = false,. This value or token is interpreted with the adjacent lines.
 454 |   ImageSource? source;
     | // Continues the surrounding declaration or expression near }) async {. This value or token is interpreted with the adjacent lines.
 455 |   if (selfie) {
     | // Runs the following branch when selfie is satisfied. Changing the test changes when this path runs.
 456 |     source = ImageSource.camera;
     | // Updates source using ImageSource.camera. Later reads see this changed value.
 457 |   } else {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 458 |     source = await showModalBottomSheet<ImageSource>(
     | // Updates source using await showModalBottomSheet<ImageSource>(. Later reads see this changed value.
 459 |       context: context,
     | // Passes or defines context with context. The receiving widget, build tool or configuration reader uses that setting.
 460 |       builder: (context) => SafeArea(
     | // Passes or defines builder with (context) => SafeArea(. The receiving widget, build tool or configuration reader uses that setting.
 461 |         child: Wrap(
     | // Passes or defines child with Wrap(. The receiving widget, build tool or configuration reader uses that setting.
 462 |           children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 463 |             ListTile(
     | // Calls or declares ListTile with the shown arguments. Different inputs can change its result, selection or side effects.
 464 |               leading: const Icon(Icons.camera_alt_outlined),
     | // Passes or defines leading with const Icon(Icons.camera_alt_outlined). The receiving widget, build tool or configuration reader uses that setting.
 465 |               title: const Text('Kamera'),
     | // Passes or defines title with const Text('Kamera'). The receiving widget, build tool or configuration reader uses that setting.
 466 |               onTap: () => Navigator.pop(context, ImageSource.camera),
     | // Passes or defines onTap with () => Navigator.pop(context, ImageSource.camera). The receiving widget, build tool or configuration reader uses that setting.
 467 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 468 |             ListTile(
     | // Calls or declares ListTile with the shown arguments. Different inputs can change its result, selection or side effects.
 469 |               leading: const Icon(Icons.photo_library_outlined),
     | // Passes or defines leading with const Icon(Icons.photo_library_outlined). The receiving widget, build tool or configuration reader uses that setting.
 470 |               title: const Text('Galeri'),
     | // Passes or defines title with const Text('Galeri'). The receiving widget, build tool or configuration reader uses that setting.
 471 |               onTap: () => Navigator.pop(context, ImageSource.gallery),
     | // Passes or defines onTap with () => Navigator.pop(context, ImageSource.gallery). The receiving widget, build tool or configuration reader uses that setting.
 472 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 473 |           ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 474 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 475 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 476 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 477 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 478 |   if (source == null) return null;
     | // Runs the following branch when source == null is satisfied. Changing the test changes when this path runs.
 479 |   if (selfie &&
     | // Runs the following branch when selfie && is satisfied. Changing the test changes when this path runs.
 480 |       !kIsWeb &&
     | // Continues the surrounding declaration or expression near if (selfie &&. This value or token is interpreted with the adjacent lines.
 481 |       [
     | // Opens a list. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 482 |         TargetPlatform.windows,
     | // Continues the surrounding declaration or expression near [. This value or token is interpreted with the adjacent lines.
 483 |         TargetPlatform.linux,
     | // Continues the surrounding declaration or expression near TargetPlatform.windows,. This value or token is interpreted with the adjacent lines.
 484 |         TargetPlatform.macOS,
     | // Continues the surrounding declaration or expression near TargetPlatform.linux,. This value or token is interpreted with the adjacent lines.
 485 |       ].contains(defaultTargetPlatform)) {
     | // Continues the surrounding declaration or expression near TargetPlatform.macOS,. This value or token is interpreted with the adjacent lines.
 486 |     throw const ApiException(
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 487 |       'Gunakan ponsel atau browser dengan kamera untuk selfie check-in.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 488 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 489 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 490 |   final image = await ImagePicker().pickImage(
     | // Initializes image from await ImagePicker().pickImage(. Changing that initial value changes what later reads and calculations receive.
 491 |     source: source,
     | // Passes or defines source with source. The receiving widget, build tool or configuration reader uses that setting.
 492 |     preferredCameraDevice: selfie ? CameraDevice.front : CameraDevice.rear,
     | // Passes or defines preferredCameraDevice with selfie ? CameraDevice.front : CameraDevice.rear. The receiving widget, build tool or configuration reader uses that setting.
 493 |     maxWidth: 1200,
     | // maxWidth caps image size or layout width depending on the calling widget.
 494 |     maxHeight: 1200,
     | // Passes or defines maxHeight with 1200. The receiving widget, build tool or configuration reader uses that setting.
 495 |     // Sets JPEG quality to 80 where supported. Higher quality generally increases upload size.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 496 |     imageQuality: 80,
     | // imageQuality trades compression quality for upload size where image_picker supports it.
 497 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 498 |   if (image == null) return null;
     | // Runs the following branch when image == null is satisfied. Changing the test changes when this path runs.
 499 |   final bytes = await image.readAsBytes();
     | // Initializes bytes from await image.readAsBytes(). Changing that initial value changes what later reads and calculations receive.
 500 |   if (bytes.length > 6000000) throw const ApiException('Foto maksimal 6 MB.');
     | // Runs the following branch when bytes.length > 6000000) throw const ApiException('Foto maksimal 6 MB.' is satisfied. Changing the test changes when this path runs.
 501 |   final result =
     | // Initializes result from the expression below. Changing that initial value changes what later reads and calculations receive.
 502 |       await session.request('upload', {'image': base64Encode(bytes)}) as Map;
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 503 |   return result['path'] as String;
     | // Exits this function or callback with result['path'] as String. Its caller uses this return value or depends on the early exit.
 504 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 505 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 506 | // Edits price, inventory, category IDs and product photo for a trip.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 507 | class ProductEditor extends StatefulWidget {
     | // Declares ProductEditor and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 508 |   const ProductEditor({
     | // Continues the surrounding declaration or expression near class ProductEditor extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 509 |     super.key,
     | // Continues the surrounding declaration or expression near const ProductEditor({. This value or token is interpreted with the adjacent lines.
 510 |     required this.session,
     | // Loads or exposes d this.session, for this file. Moving the dependency requires updating this reference.
 511 |     required this.tripId,
     | // Loads or exposes d this.tripId, for this file. Moving the dependency requires updating this reference.
 512 |     this.product,
     | // Continues the surrounding declaration or expression near required this.tripId,. This value or token is interpreted with the adjacent lines.
 513 |     this.request,
     | // Continues the surrounding declaration or expression near this.product,. This value or token is interpreted with the adjacent lines.
 514 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 515 |   final Session session;
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 516 |   final int tripId;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 517 |   final Json? product;
     | // Continues the surrounding declaration or expression near final int tripId;. This value or token is interpreted with the adjacent lines.
 518 |   final Json? request;
     | // Continues the surrounding declaration or expression near final Json? product;. This value or token is interpreted with the adjacent lines.
 519 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 520 |   State<ProductEditor> createState() => _ProductEditorState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 521 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 522 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 523 | class _ProductEditorState extends State<ProductEditor> {
     | // Declares _ProductEditorState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 524 |   final _form = GlobalKey<FormState>();
     | // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later reads and calculations receive.
 525 |   late final _name = TextEditingController(
     | // Initializes final _name from TextEditingController(. Changing that initial value changes what later reads and calculations receive.
 526 |     text: (widget.product ?? widget.request)?.string('name'),
     | // Passes or defines text with (widget.product ?? widget.request)?.string('name'). The receiving widget, build tool or configuration reader uses that setting.
 527 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 528 |   late final _description = TextEditingController(
     | // Initializes final _description from TextEditingController(. Changing that initial value changes what later reads and calculations receive.
 529 |     text: (widget.product ?? widget.request)?.string('description'),
     | // Passes or defines text with (widget.product ?? widget.request)?.string('description'). The receiving widget, build tool or configuration reader uses that setting.
 530 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 531 |   late final _price = TextEditingController(
     | // Initializes final _price from TextEditingController(. Changing that initial value changes what later reads and calculations receive.
 532 |     text: widget.product?.string('price'),
     | // Passes or defines text with widget.product?.string('price'). The receiving widget, build tool or configuration reader uses that setting.
 533 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 534 |   late final _stock = TextEditingController(
     | // Initializes final _stock from TextEditingController(. Changing that initial value changes what later reads and calculations receive.
 535 |     text: widget.product?.string('stock'),
     | // Passes or defines text with widget.product?.string('stock'). The receiving widget, build tool or configuration reader uses that setting.
 536 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 537 |   late String _photo = widget.product?.string('photo') ?? '';
     | // Initializes String _photo from widget.product?.string('photo') ?? ''. Changing that initial value changes what later reads and calculations receive.
 538 |   late final Set<int> _categories =
     | // Initializes final Set<int> _categories from the expression below. Changing that initial value changes what later reads and calculations receive.
 539 |       widget.product?.rows('categories').map((c) => c.number('id')).toSet() ??
     | // Continues the surrounding declaration or expression near late final Set<int> _categories =. This value or token is interpreted with the adjacent lines.
 540 |       {};
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 541 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 542 |   // Uploads a product photo and updates the editor only after the API returns its path.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 543 |   Future<void> _upload() async {
     | // Continues the surrounding declaration or expression near // Uploads a product photo and updates the editor only after the API returns its path. This value or token is interpreted with the adjacent lines.
 544 |     setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 545 |     await perform(context, () async {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 546 |       final path = await pickAndUpload(context, widget.session);
     | // Initializes path from await pickAndUpload(context, widget.session). Changing that initial value changes what later reads and calculations receive.
 547 |       if (path != null && mounted) setState(() => _photo = path);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 548 |     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 549 |     if (mounted) setState(() => _busy = false);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 550 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 551 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 552 |   Future<void> _submit() async {
     | // Provides Future<void> _submit() async { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 553 |     if (!_form.currentState!.validate()) return;
     | // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the test changes when this path runs.
 554 |     if (_photo.isEmpty || _categories.isEmpty) {
     | // Runs the following branch when _photo.isEmpty || _categories.isEmpty is satisfied. Changing the test changes when this path runs.
 555 |       showMessage(context, 'Unggah foto dan pilih minimal satu kategori.');
     | // Calls or declares showMessage with the shown arguments. Different inputs can change its result, selection or side effects.
 556 |       return;
     | // Exits this function or callback with no value. Its caller uses this return value or depends on the early exit.
 557 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 558 |     setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 559 |     final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 560 |       await widget.session.request(
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 561 |         widget.request == null ? 'save_product' : 'review_request',
     | // Updates widget.request using = null ? 'save_product' : 'review_request'. Later reads see this changed value.
 562 |         {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 563 |           'trip_id': widget.tripId,
     | // Sets the trip_id object or request field to widget.tripId. A renamed wire key must match the code that reads it.
 564 |           if (widget.product != null) 'id': widget.product!.number('id'),
     | // Runs the following branch when widget.product != null) 'id': widget.product!.number('id' is satisfied. Changing the test changes when this path runs.
 565 |           if (widget.request != null) ...{
     | // Runs the following branch when widget.request != null is satisfied. Changing the test changes when this path runs.
 566 |             'id': widget.request!.number('id'),
     | // Sets the id object or request field to widget.request!.number('id'). A renamed wire key must match the code that reads it.
 567 |             'approve': true,
     | // Sets the approve object or request field to true. A renamed wire key must match the code that reads it.
 568 |           },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 569 |           'name': _name.text,
     | // Sets the name object or request field to _name.text. A renamed wire key must match the code that reads it.
 570 |           'description': _description.text,
     | // Sets the description object or request field to _description.text. A renamed wire key must match the code that reads it.
 571 |           'price': int.parse(_price.text),
     | // price represents the price in whole rupiah; checkout uses current server prices and saves an order snapshot.
 572 |           'stock': int.parse(_stock.text),
     | // stock sets the available unit count; checkout holds row locks before decreasing it.
 573 |           'photo': _photo,
     | // Sets the photo object or request field to _photo. A renamed wire key must match the code that reads it.
 574 |           'category_ids': _categories.toList(),
     | // Sets the category_ids object or request field to _categories.toList(). A renamed wire key must match the code that reads it.
 575 |         },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 576 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 577 |     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 578 |     if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 579 |       setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 580 |       if (ok) Navigator.pop(context, true);
     | // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the test changes when this path runs.
 581 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 582 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 583 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 584 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 585 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 586 |     for (final controller in [_name, _description, _price, _stock]) {
     | // Iterates according to final controller in [_name, _description, _price, _stock]. Changing bounds or the source changes which entries are visited.
 587 |       controller.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 588 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 589 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 590 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 591 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 592 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 593 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 594 |     appBar: AppBar(
     | // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration reader uses that setting.
 595 |       title: Text(
     | // Passes or defines title with Text(. The receiving widget, build tool or configuration reader uses that setting.
 596 |         widget.request != null
     | // Continues the surrounding declaration or expression near title: Text(. This value or token is interpreted with the adjacent lines.
 597 |             ? 'Setujui request'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 598 |             : widget.product != null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 599 |             ? 'Edit barang'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 600 |             : 'Tambah barang',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 601 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 602 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 603 |     body: DataView(
     | // Passes or defines body with DataView(. The receiving widget, build tool or configuration reader uses that setting.
 604 |       load: () => widget.session.request('categories'),
     | // Passes or defines load with () => widget.session.request('categories'). The receiving widget, build tool or configuration reader uses that setting.
 605 |       builder: (data, reload) => Form(
     | // Passes or defines builder with (data, reload) => Form(. The receiving widget, build tool or configuration reader uses that setting.
 606 |         key: _form,
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
 607 |         child: PageBody(
     | // Passes or defines child with PageBody(. The receiving widget, build tool or configuration reader uses that setting.
 608 |           children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 609 |             if (_photo.isNotEmpty)
     | // Runs the following branch when _photo.isNotEmpty is satisfied. Changing the test changes when this path runs.
 610 |               Padding(
     | // Calls or declares Padding with the shown arguments. Different inputs can change its result, selection or side effects.
 611 |                 padding: const EdgeInsets.only(bottom: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 612 |                 child: Photo(widget.session.photo(_photo), height: 220),
     | // Passes or defines child with Photo(widget.session.photo(_photo), height: 220). The receiving widget, build tool or configuration reader uses that setting.
 613 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 614 |             OutlinedButton.icon(
     | // Calls or declares OutlinedButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 615 |               onPressed: _busy ? null : _upload,
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 616 |               icon: const Icon(Icons.add_a_photo_outlined),
     | // Passes or defines icon with const Icon(Icons.add_a_photo_outlined). The receiving widget, build tool or configuration reader uses that setting.
 617 |               label: const Text('Pilih foto barang'),
     | // Passes or defines label with const Text('Pilih foto barang'). The receiving widget, build tool or configuration reader uses that setting.
 618 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 619 |             const SizedBox(height: 20),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 620 |             if (widget.request == null) ...[
     | // Runs the following branch when widget.request == null is satisfied. Changing the test changes when this path runs.
 621 |               Input(_name, 'Nama barang'),
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 622 |               Input(_description, 'Deskripsi', lines: 4),
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 623 |             ] else ...[
     | // Continues the surrounding declaration or expression near Input(_description, 'Deskripsi', lines: 4),. This value or token is interpreted with the adjacent lines.
 624 |               Text(_name.text, style: Theme.of(context).textTheme.titleLarge),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 625 |               Text(_description.text),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 626 |               const SizedBox(height: 20),
     | // Continues the surrounding declaration or expression near Text(_description.text),. This value or token is interpreted with the adjacent lines.
 627 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 628 |             Input(
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 629 |               _price,
     | // Continues the surrounding declaration or expression near Input(. This value or token is interpreted with the adjacent lines.
 630 |               'Harga (Rp)',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 631 |               number: true,
     | // Passes or defines number with true. The receiving widget, build tool or configuration reader uses that setting.
 632 |               validator: positiveNumber,
     | // validator decides which input is rejected in the form; PHP still validates the submitted value.
 633 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 634 |             Input(
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 635 |               _stock,
     | // Continues the surrounding declaration or expression near Input(. This value or token is interpreted with the adjacent lines.
 636 |               'Stok tersedia',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 637 |               number: true,
     | // Passes or defines number with true. The receiving widget, build tool or configuration reader uses that setting.
 638 |               validator: (value) {
     | // validator decides which input is rejected in the form; PHP still validates the submitted value.
 639 |                 final stock = int.tryParse(value ?? '');
     | // Initializes stock from int.tryParse(value ?? ''). Changing that initial value changes what later reads and calculations receive.
 640 |                 return stock == null || stock < (widget.request == null ? 0 : 1)
     | // Exits this function or callback with stock == null || stock < (widget.request == null ? 0 : 1). Its caller uses this return value or depends on the early exit.
 641 |                     ? 'Masukkan stok yang valid'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 642 |                     : null;
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 643 |               },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 644 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 645 |             const Text('Kategori (boleh lebih dari satu)'),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 646 |             const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near const Text('Kategori (boleh lebih dari satu)'),. This value or token is interpreted with the adjacent lines.
 647 |             Wrap(
     | // Calls or declares Wrap with the shown arguments. Different inputs can change its result, selection or side effects.
 648 |               spacing: 8,
     | // spacing sets the gap between items; increasing it fits fewer items in a row.
 649 |               runSpacing: 8,
     | // Passes or defines runSpacing with 8. The receiving widget, build tool or configuration reader uses that setting.
 650 |               children: records(data)
     | // Passes or defines children with records(data). The receiving widget, build tool or configuration reader uses that setting.
 651 |                   .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 652 |                     (category) => FilterChip(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 653 |                       label: Text(category.string('name')),
     | // Passes or defines label with Text(category.string('name')). The receiving widget, build tool or configuration reader uses that setting.
 654 |                       selected: _categories.contains(category.number('id')),
     | // Passes or defines selected with _categories.contains(category.number('id')). The receiving widget, build tool or configuration reader uses that setting.
 655 |                       onSelected: _busy
     | // Passes or defines onSelected with _busy. The receiving widget, build tool or configuration reader uses that setting.
 656 |                           ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 657 |                           : (selected) => setState(() {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 658 |                               selected
     | // Continues the surrounding declaration or expression near : (selected) => setState(() {. This value or token is interpreted with the adjacent lines.
 659 |                                   ? _categories.add(category.number('id'))
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 660 |                                   : _categories.remove(category.number('id'));
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 661 |                             }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 662 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 663 |                   )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 664 |                   .toList(),
     | // Calls or declares .toList with the shown arguments. Different inputs can change its result, selection or side effects.
 665 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 666 |             SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 667 |               busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 668 |               onPressed: _submit,
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 669 |               label: widget.request == null
     | // Passes or defines label with widget.request == null. The receiving widget, build tool or configuration reader uses that setting.
 670 |                   ? 'Simpan barang'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 671 |                   : 'Setujui & tayangkan di katalog',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 672 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 673 |           ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 674 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 675 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 676 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 677 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 678 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 679 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 680 | // Sends a buyer request associated with the selected trip.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 681 | class RequestEditor extends StatefulWidget {
     | // Declares RequestEditor and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 682 |   const RequestEditor({super.key, required this.session, required this.tripId});
     | // Continues the surrounding declaration or expression near class RequestEditor extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 683 |   final Session session;
     | // Continues the surrounding declaration or expression near const RequestEditor({super.key, required this.session, required this.tripId});. This value or token is interpreted with the adjacent lines.
 684 |   final int tripId;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 685 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 686 |   State<RequestEditor> createState() => _RequestEditorState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 687 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 688 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 689 | class _RequestEditorState extends State<RequestEditor> {
     | // Declares _RequestEditorState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 690 |   final _form = GlobalKey<FormState>();
     | // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later reads and calculations receive.
 691 |   final _name = TextEditingController();
     | // Initializes _name from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
 692 |   final _description = TextEditingController();
     | // Initializes _description from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
 693 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 694 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 695 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 696 |     _name.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 697 |     _description.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 698 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 699 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 700 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 701 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 702 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 703 |     appBar: AppBar(title: const Text('Request barang')),
     | // Passes or defines appBar with AppBar(title: const Text('Request barang')). The receiving widget, build tool or configuration reader uses that setting.
 704 |     body: Form(
     | // Passes or defines body with Form(. The receiving widget, build tool or configuration reader uses that setting.
 705 |       key: _form,
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
 706 |       child: PageBody(
     | // Passes or defines child with PageBody(. The receiving widget, build tool or configuration reader uses that setting.
 707 |         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 708 |           Input(_name, 'Nama barang'),
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 709 |           Input(
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 710 |             _description,
     | // Continues the surrounding declaration or expression near Input(. This value or token is interpreted with the adjacent lines.
 711 |             'Detail barang, varian, dan jumlah yang diinginkan',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 712 |             lines: 5,
     | // Passes or defines lines with 5. The receiving widget, build tool or configuration reader uses that setting.
 713 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 714 |           SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 715 |             busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 716 |             label: 'Kirim request',
     | // Passes or defines label with 'Kirim request'. The receiving widget, build tool or configuration reader uses that setting.
 717 |             onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 718 |               if (!_form.currentState!.validate()) return;
     | // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the test changes when this path runs.
 719 |               setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 720 |               final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 721 |                 await widget.session.request('request', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 722 |                   'trip_id': widget.tripId,
     | // Sets the trip_id object or request field to widget.tripId. A renamed wire key must match the code that reads it.
 723 |                   'name': _name.text,
     | // Sets the name object or request field to _name.text. A renamed wire key must match the code that reads it.
 724 |                   'description': _description.text,
     | // Sets the description object or request field to _description.text. A renamed wire key must match the code that reads it.
 725 |                 });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 726 |               });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 727 |               if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 728 |                 setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 729 |                 if (ok) Navigator.pop(context, true);
     | // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the test changes when this path runs.
 730 |               }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 731 |             },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 732 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 733 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 734 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 735 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 736 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 737 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 738 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 739 | // Collects a selfie and device location for a seller check-in.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 740 | class CheckinEditor extends StatefulWidget {
     | // Declares CheckinEditor and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 741 |   const CheckinEditor({super.key, required this.session, required this.tripId});
     | // Continues the surrounding declaration or expression near class CheckinEditor extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 742 |   final Session session;
     | // Continues the surrounding declaration or expression near const CheckinEditor({super.key, required this.session, required this.tripId});. This value or token is interpreted with the adjacent lines.
 743 |   final int tripId;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 744 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 745 |   State<CheckinEditor> createState() => _CheckinEditorState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 746 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 747 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 748 | class _CheckinEditorState extends State<CheckinEditor> {
     | // Declares _CheckinEditorState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 749 |   final _note = TextEditingController();
     | // Initializes _note from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
 750 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 751 |   Future<void> _submit() async {
     | // Continues the surrounding declaration or expression near bool _busy = false;. This value or token is interpreted with the adjacent lines.
 752 |     if (_note.text.trim().isEmpty) {
     | // Runs the following branch when _note.text.trim().isEmpty is satisfied. Changing the test changes when this path runs.
 753 |       showMessage(context, 'Isi nama toko atau catatan lokasi.');
     | // Calls or declares showMessage with the shown arguments. Different inputs can change its result, selection or side effects.
 754 |       return;
     | // Exits this function or callback with no value. Its caller uses this return value or depends on the early exit.
 755 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 756 |     setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 757 |     final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 758 |       if (!await Geolocator.isLocationServiceEnabled()) {
     | // Runs the following branch when !await Geolocator.isLocationServiceEnabled() is satisfied. Changing the test changes when this path runs.
 759 |         throw const ApiException('Aktifkan layanan lokasi perangkat.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 760 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 761 |       // Checks OS location permission before requesting a position.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 762 |       var permission = await Geolocator.checkPermission();
     | // Initializes permission from await Geolocator.checkPermission(). Changing that initial value changes what later reads and calculations receive.
 763 |       if (permission == LocationPermission.denied) {
     | // Runs the following branch when permission == LocationPermission.denied is satisfied. Changing the test changes when this path runs.
 764 |         // Prompts for permission if needed. The user can still refuse.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 765 |         permission = await Geolocator.requestPermission();
     | // Updates permission using await Geolocator.requestPermission(). Later reads see this changed value.
 766 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 767 |       // Stop before requesting GPS if access is blocked. Permanently denied permission requires OS settings.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 768 |       if (permission == LocationPermission.denied ||
     | // Runs the following branch when permission == LocationPermission.denied || is satisfied. Changing the test changes when this path runs.
 769 |           permission == LocationPermission.deniedForever) {
     | // Updates permission using = LocationPermission.deniedForever) {. Later reads see this changed value.
 770 |         throw const ApiException(
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 771 |           'Izin lokasi diperlukan. Aktifkan di pengaturan perangkat/browser.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 772 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 773 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 774 |       // Avoid updating or navigating from a screen that was closed while waiting for an async result.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 775 |       if (!mounted || !context.mounted) return;
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 776 |       final photo = await pickAndUpload(context, widget.session, selfie: true);
     | // Initializes photo from await pickAndUpload(context, widget.session, selfie: true). Changing that initial value changes what later reads and calculations receive.
 777 |       if (photo == null) {
     | // Runs the following branch when photo == null is satisfied. Changing the test changes when this path runs.
 778 |         throw const ApiException('Check-in dibatalkan. Selfie diperlukan.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 779 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 780 |       final position = await Geolocator.getCurrentPosition(
     | // Initializes position from await Geolocator.getCurrentPosition(. Changing that initial value changes what later reads and calculations receive.
 781 |         locationSettings: const LocationSettings(
     | // Passes or defines locationSettings with const LocationSettings(. The receiving widget, build tool or configuration reader uses that setting.
 782 |           // Requests higher precision. Lower precision can be faster but reduces map accuracy.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 783 |           accuracy: LocationAccuracy.high,
     | // accuracy describes the expected location error in meters, or requests the precision when passed to Geolocator.
 784 |           // Limits how long to wait for a position. Shorter limits may fail indoors.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 785 |           timeLimit: Duration(seconds: 25),
     | // timeLimit caps how long to wait for this operation.
 786 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 787 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 788 |       if (position.isMocked) {
     | // Runs the following branch when position.isMocked is satisfied. Changing the test changes when this path runs.
 789 |         throw const ApiException('Gunakan lokasi GPS perangkat yang asli.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 790 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 791 |       await widget.session.request('checkin', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 792 |         'trip_id': widget.tripId,
     | // Sets the trip_id object or request field to widget.tripId. A renamed wire key must match the code that reads it.
 793 |         'note': _note.text,
     | // Sets the note object or request field to _note.text. A renamed wire key must match the code that reads it.
 794 |         'photo': photo,
     | // Sets the photo object or request field to photo. A renamed wire key must match the code that reads it.
 795 |         'latitude': position.latitude,
     | // latitude sets north/south position in degrees; values outside ±90 are invalid.
 796 |         'longitude': position.longitude,
     | // longitude sets east/west position in degrees; values outside ±180 are invalid.
 797 |         // Send estimated GPS error alongside the coordinates for the history display.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 798 |         'accuracy': position.accuracy,
     | // accuracy describes the expected location error in meters, or requests the precision when passed to Geolocator.
 799 |       });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 800 |     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 801 |     if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 802 |       setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 803 |       if (ok) Navigator.pop(context, true);
     | // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the test changes when this path runs.
 804 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 805 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 806 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 807 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 808 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 809 |     _note.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 810 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 811 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 812 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 813 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 814 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 815 |     appBar: AppBar(title: const Text('Check-in lokasi')),
     | // Passes or defines appBar with AppBar(title: const Text('Check-in lokasi')). The receiving widget, build tool or configuration reader uses that setting.
 816 |     body: PageBody(
     | // Passes or defines body with PageBody(. The receiving widget, build tool or configuration reader uses that setting.
 817 |       children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 818 |         const Icon(Icons.my_location, size: 64, color: teal),
     | // Continues the surrounding declaration or expression near children: [. This value or token is interpreted with the adjacent lines.
 819 |         const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near const Icon(Icons.my_location, size: 64, color: teal),. This value or token is interpreted with the adjacent lines.
 820 |         const Text(
     | // Continues the surrounding declaration or expression near const SizedBox(height: 24),. This value or token is interpreted with the adjacent lines.
 821 |           'Ambil selfie di lokasi toko. Posisi GPS saat ini akan disimpan bersama foto dan waktu check-in.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 822 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 823 |         const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 824 |         Input(_note, 'Nama toko / catatan lokasi'),
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 825 |         SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 826 |           busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 827 |           onPressed: _submit,
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 828 |           label: 'Ambil selfie & check-in',
     | // Passes or defines label with 'Ambil selfie & check-in'. The receiving widget, build tool or configuration reader uses that setting.
 829 |         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 830 |       ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 831 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 832 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 833 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 834 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 835 | // Displays saved trip check-ins on a map and in a list.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 836 | class TrackingScreen extends StatefulWidget {
     | // Declares TrackingScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 837 |   const TrackingScreen({
     | // Continues the surrounding declaration or expression near class TrackingScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 838 |     super.key,
     | // Continues the surrounding declaration or expression near const TrackingScreen({. This value or token is interpreted with the adjacent lines.
 839 |     required this.session,
     | // Loads or exposes d this.session, for this file. Moving the dependency requires updating this reference.
 840 |     required this.tripId,
     | // Loads or exposes d this.tripId, for this file. Moving the dependency requires updating this reference.
 841 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 842 |   final Session session;
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 843 |   final int tripId;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 844 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 845 |   State<TrackingScreen> createState() => _TrackingScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 846 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 847 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 848 | class _TrackingScreenState extends State<TrackingScreen> {
     | // Declares _TrackingScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 849 |   Timer? _timer;
     | // Continues the surrounding declaration or expression near class _TrackingScreenState extends State<TrackingScreen> {. This value or token is interpreted with the adjacent lines.
 850 |   Json? _trip;
     | // Continues the surrounding declaration or expression near Timer? _timer;. This value or token is interpreted with the adjacent lines.
 851 |   String? _error;
     | // Continues the surrounding declaration or expression near Json? _trip;. This value or token is interpreted with the adjacent lines.
 852 |   bool _loading = false;
     | // Initializes _loading from false. Changing that initial value changes what later reads and calculations receive.
 853 |   final _map = MapController();
     | // Initializes _map from MapController(). Changing that initial value changes what later reads and calculations receive.
 854 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 855 |   void initState() {
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 856 |     super.initState();
     | // Calls or declares super.initState with the shown arguments. Different inputs can change its result, selection or side effects.
 857 |     _refresh();
     | // Calls or declares _refresh with the shown arguments. Different inputs can change its result, selection or side effects.
 858 |     // Refreshes every 15 seconds. Shorter intervals add API traffic. Disposing the timer stops polling.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 859 |     _timer = Timer.periodic(const Duration(seconds: 15), (_) => _refresh());
     | // Passes or defines _timer with Timer.periodic(const Duration(seconds: 15), (_) => _refresh());. The receiving widget, build tool or configuration reader uses that setting.
 860 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 861 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 862 |   // Loads fresh check-ins and updates UI if the screen is still mounted.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 863 |   Future<void> _refresh() async {
     | // Continues the surrounding declaration or expression near // Loads fresh check-ins and updates UI if the screen is still mounted.. This value or token is interpreted with the adjacent lines.
 864 |     if (_loading) return;
     | // Runs the following branch when _loading is satisfied. Changing the test changes when this path runs.
 865 |     _loading = true;
     | // Updates _loading using true. Later reads see this changed value.
 866 |     try {
     | // Continues the surrounding declaration or expression near _loading = true;. This value or token is interpreted with the adjacent lines.
 867 |       final result =
     | // Initializes result from the expression below. Changing that initial value changes what later reads and calculations receive.
 868 |           await widget.session.request('trip', {'id': widget.tripId}) as Json;
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 869 |       if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 870 |         setState(() {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 871 |           _trip = result;
     | // Updates _trip using result. Later reads see this changed value.
 872 |           _error = null;
     | // Updates _error using null. Later reads see this changed value.
 873 |         });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 874 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 875 |     } catch (error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 876 |       if (mounted) setState(() => _error = '$error');
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 877 |     } finally {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 878 |       _loading = false;
     | // Updates _loading using false. Later reads see this changed value.
 879 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 880 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 881 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 882 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 883 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 884 |     _timer?.cancel();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 885 |     _map.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 886 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 887 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 888 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 889 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 890 |   Widget build(BuildContext context) {
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 891 |     final checkins = _trip?.rows('checkins') ?? [];
     | // Initializes checkins from _trip?.rows('checkins') ?? []. Changing that initial value changes what later reads and calculations receive.
 892 |     final latest = checkins.isEmpty
     | // Initializes latest from checkins.isEmpty. Changing that initial value changes what later reads and calculations receive.
 893 |         ? const LatLng(-7.2575, 112.7521)
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 894 |         : LatLng(
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 895 |             checkins.first.decimal('latitude'),
     | // Calls or declares checkins.first.decimal with the shown arguments. Different inputs can change its result, selection or side effects.
 896 |             checkins.first.decimal('longitude'),
     | // Calls or declares checkins.first.decimal with the shown arguments. Different inputs can change its result, selection or side effects.
 897 |           );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 898 |     return Scaffold(
     | // Exits this function or callback with Scaffold(. Its caller uses this return value or depends on the early exit.
 899 |       appBar: AppBar(
     | // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration reader uses that setting.
 900 |         title: const Text('Lacak trip'),
     | // Passes or defines title with const Text('Lacak trip'). The receiving widget, build tool or configuration reader uses that setting.
 901 |         actions: [
     | // Passes or defines actions with [. The receiving widget, build tool or configuration reader uses that setting.
 902 |           IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
 903 |             tooltip: 'Perbarui lokasi',
     | // Passes or defines tooltip with 'Perbarui lokasi'. The receiving widget, build tool or configuration reader uses that setting.
 904 |             onPressed: _refresh,
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 905 |             icon: const Icon(Icons.refresh),
     | // Passes or defines icon with const Icon(Icons.refresh). The receiving widget, build tool or configuration reader uses that setting.
 906 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 907 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 908 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 909 |       body: _trip == null && _error == null
     | // Passes or defines body with _trip == null && _error == null. The receiving widget, build tool or configuration reader uses that setting.
 910 |           ? const Center(child: CircularProgressIndicator())
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 911 |           : PageBody(
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 912 |               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 913 |                 if (_error != null)
     | // Runs the following branch when _error != null is satisfied. Changing the test changes when this path runs.
 914 |                   Padding(
     | // Calls or declares Padding with the shown arguments. Different inputs can change its result, selection or side effects.
 915 |                     padding: const EdgeInsets.only(bottom: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 916 |                     child: Text(
     | // Passes or defines child with Text(. The receiving widget, build tool or configuration reader uses that setting.
 917 |                       _error!,
     | // Continues the surrounding declaration or expression near child: Text(. This value or token is interpreted with the adjacent lines.
 918 |                       style: TextStyle(
     | // Passes or defines style with TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
 919 |                         color: Theme.of(context).colorScheme.error,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 920 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 921 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 922 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 923 |                 if (_trip != null)
     | // Runs the following branch when _trip != null is satisfied. Changing the test changes when this path runs.
 924 |                   Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 925 |                     _trip!.string('name'),
     | // Continues the surrounding declaration or expression near Text(. This value or token is interpreted with the adjacent lines.
 926 |                     style: Theme.of(context).textTheme.headlineSmall,
     | // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The receiving widget, build tool or configuration reader uses that setting.
 927 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 928 |                 const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 929 |                 const Text(
     | // Continues the surrounding declaration or expression near const SizedBox(height: 12),. This value or token is interpreted with the adjacent lines.
 930 |                   'Riwayat check-in diperbarui otomatis setiap 15 detik.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 931 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 932 |                 const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 933 |                 SizedBox(
     | // Calls or declares SizedBox with the shown arguments. Different inputs can change its result, selection or side effects.
 934 |                   height: 360,
     | // height sets vertical size in logical pixels; increasing it takes more room.
 935 |                   child: ClipRRect(
     | // Passes or defines child with ClipRRect(. The receiving widget, build tool or configuration reader uses that setting.
 936 |                     borderRadius: BorderRadius.circular(20),
     | // Passes or defines borderRadius with BorderRadius.circular(20). The receiving widget, build tool or configuration reader uses that setting.
 937 |                     child: FlutterMap(
     | // Passes or defines child with FlutterMap(. The receiving widget, build tool or configuration reader uses that setting.
 938 |                       mapController: _map,
     | // Passes or defines mapController with _map. The receiving widget, build tool or configuration reader uses that setting.
 939 |                       options: MapOptions(
     | // Passes or defines options with MapOptions(. The receiving widget, build tool or configuration reader uses that setting.
 940 |                         initialCenter: latest,
     | // Passes or defines initialCenter with latest. The receiving widget, build tool or configuration reader uses that setting.
 941 |                         // Starts farther out for an empty history and closer to an existing point. Higher numbers zoom farther in.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 942 |                         initialZoom: checkins.isEmpty ? 5 : 14,
     | // initialZoom sets how closely the map opens centered on its starting location.
 943 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 944 |                       children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 945 |                         TileLayer(
     | // Calls or declares TileLayer with the shown arguments. Different inputs can change its result, selection or side effects.
 946 |                           urlTemplate:
     | // Passes or defines urlTemplate with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
 947 |                               'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
     | // Sets the https object or request field to //tile.openstreetmap.org/{z}/{x}/{y}.png'. A renamed wire key must match the code that reads it.
 948 |                           userAgentPackageName: 'id.ac.ubaya.jastipgo',
     | // Passes or defines userAgentPackageName with 'id.ac.ubaya.jastipgo'. The receiving widget, build tool or configuration reader uses that setting.
 949 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 950 |                         PolylineLayer(
     | // Calls or declares PolylineLayer with the shown arguments. Different inputs can change its result, selection or side effects.
 951 |                           polylines: [
     | // Passes or defines polylines with [. The receiving widget, build tool or configuration reader uses that setting.
 952 |                             Polyline(
     | // Calls or declares Polyline with the shown arguments. Different inputs can change its result, selection or side effects.
 953 |                               points: checkins.reversed
     | // Passes or defines points with checkins.reversed. The receiving widget, build tool or configuration reader uses that setting.
 954 |                                   .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 955 |                                     (p) => LatLng(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 956 |                                       p.decimal('latitude'),
     | // Calls or declares p.decimal with the shown arguments. Different inputs can change its result, selection or side effects.
 957 |                                       p.decimal('longitude'),
     | // Calls or declares p.decimal with the shown arguments. Different inputs can change its result, selection or side effects.
 958 |                                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 959 |                                   )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 960 |                                   .toList(),
     | // Calls or declares .toList with the shown arguments. Different inputs can change its result, selection or side effects.
 961 |                               color: teal,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 962 |                               strokeWidth: 4,
     | // Passes or defines strokeWidth with 4. The receiving widget, build tool or configuration reader uses that setting.
 963 |                             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 964 |                           ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 965 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 966 |                         MarkerLayer(
     | // Calls or declares MarkerLayer with the shown arguments. Different inputs can change its result, selection or side effects.
 967 |                           markers: checkins
     | // Passes or defines markers with checkins. The receiving widget, build tool or configuration reader uses that setting.
 968 |                               .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 969 |                                 (point) => Marker(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 970 |                                   point: LatLng(
     | // Passes or defines point with LatLng(. The receiving widget, build tool or configuration reader uses that setting.
 971 |                                     point.decimal('latitude'),
     | // Calls or declares point.decimal with the shown arguments. Different inputs can change its result, selection or side effects.
 972 |                                     point.decimal('longitude'),
     | // Calls or declares point.decimal with the shown arguments. Different inputs can change its result, selection or side effects.
 973 |                                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 974 |                                   width: 44,
     | // width sets horizontal size in logical pixels; increasing it can cause overflow on narrow screens.
 975 |                                   height: 44,
     | // height sets vertical size in logical pixels; increasing it takes more room.
 976 |                                   child: Tooltip(
     | // Passes or defines child with Tooltip(. The receiving widget, build tool or configuration reader uses that setting.
 977 |                                     message:
     | // Passes or defines message with the nested values below. The receiving widget, build tool or configuration reader uses that setting.
 978 |                                         '${point.string('note')} · ${point.string('created_at')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 979 |                                     child: const Icon(
     | // Passes or defines child with const Icon(. The receiving widget, build tool or configuration reader uses that setting.
 980 |                                       Icons.location_on,
     | // Continues the surrounding declaration or expression near child: const Icon(. This value or token is interpreted with the adjacent lines.
 981 |                                       color: orange,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 982 |                                       size: 42,
     | // Passes or defines size with 42. The receiving widget, build tool or configuration reader uses that setting.
 983 |                                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 984 |                                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 985 |                                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 986 |                               )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 987 |                               .toList(),
     | // Calls or declares .toList with the shown arguments. Different inputs can change its result, selection or side effects.
 988 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 989 |                         const SimpleAttributionWidget(
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 990 |                           source: Text('OpenStreetMap contributors'),
     | // Passes or defines source with Text('OpenStreetMap contributors'). The receiving widget, build tool or configuration reader uses that setting.
 991 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 992 |                       ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 993 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 994 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 995 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 996 |                 if (checkins.isNotEmpty)
     | // Runs the following branch when checkins.isNotEmpty is satisfied. Changing the test changes when this path runs.
 997 |                   TextButton.icon(
     | // Calls or declares TextButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 998 |                     onPressed: () => _map.move(latest, 15),
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 999 |                     icon: const Icon(Icons.center_focus_strong),
     | // Passes or defines icon with const Icon(Icons.center_focus_strong). The receiving widget, build tool or configuration reader uses that setting.
1000 |                     label: const Text('Ke lokasi terbaru'),
     | // Passes or defines label with const Text('Ke lokasi terbaru'). The receiving widget, build tool or configuration reader uses that setting.
1001 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1002 |                 if (checkins.isEmpty)
     | // Runs the following branch when checkins.isEmpty is satisfied. Changing the test changes when this path runs.
1003 |                   const EmptyState('Belum ada check-in lokasi.'),
     | // Continues the surrounding declaration or expression near if (checkins.isEmpty). This value or token is interpreted with the adjacent lines.
1004 |                 ...checkins.map(
     | // Calls or declares ...checkins.map with the shown arguments. Different inputs can change its result, selection or side effects.
1005 |                   (point) => Card(
     | // Continues the surrounding declaration or expression near ...checkins.map(. This value or token is interpreted with the adjacent lines.
1006 |                     child: Padding(
     | // Passes or defines child with Padding(. The receiving widget, build tool or configuration reader uses that setting.
1007 |                       padding: const EdgeInsets.all(16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
1008 |                       child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
1009 |                         crossAxisAlignment: CrossAxisAlignment.start,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving widget, build tool or configuration reader uses that setting.
1010 |                         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
1011 |                           Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
1012 |                             point.string('note'),
     | // Calls or declares point.string with the shown arguments. Different inputs can change its result, selection or side effects.
1013 |                             style: const TextStyle(fontWeight: FontWeight.w700),
     | // Passes or defines style with const TextStyle(fontWeight: FontWeight.w700). The receiving widget, build tool or configuration reader uses that setting.
1014 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1015 |                           Text(point.string('created_at')),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
1016 |                           Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
1017 |                             '${point.decimal('latitude').toStringAsFixed(5)}, ${point.decimal('longitude').toStringAsFixed(5)} · ±${point.decimal('accuracy').round()} m',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
1018 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1019 |                           const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
1020 |                           Photo(
     | // Calls or declares Photo with the shown arguments. Different inputs can change its result, selection or side effects.
1021 |                             widget.session.photo(point.string('photo')),
     | // Calls or declares widget.session.photo with the shown arguments. Different inputs can change its result, selection or side effects.
1022 |                             height: 200,
     | // height sets vertical size in logical pixels; increasing it takes more room.
1023 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1024 |                         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1025 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1026 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1027 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1028 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1029 |               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1030 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1031 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1032 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
1033 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
