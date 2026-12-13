// Loads or exposes dart:async for this file. Moving the dependency requires updating this
// reference.
import 'dart:async';
// Loads or exposes dart:convert for this file. Moving the dependency requires updating this
// reference.
import 'dart:convert';

// Loads or exposes package:flutter/foundation.dart for this file. Moving the dependency requires
// updating this reference.
import 'package:flutter/foundation.dart';
// Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires
// updating this reference.
import 'package:flutter/material.dart';
// Loads or exposes package:flutter_map/flutter_map.dart for this file. Moving the dependency
// requires updating this reference.
import 'package:flutter_map/flutter_map.dart';
// Loads or exposes package:geolocator/geolocator.dart for this file. Moving the dependency
// requires updating this reference.
import 'package:geolocator/geolocator.dart';
// Loads or exposes package:image_picker/image_picker.dart for this file. Moving the dependency
// requires updating this reference.
import 'package:image_picker/image_picker.dart';
// Loads or exposes package:latlong2/latlong.dart for this file. Moving the dependency requires
// updating this reference.
import 'package:latlong2/latlong.dart';

// Loads or exposes data.dart for this file. Moving the dependency requires updating this
// reference.
import 'data.dart';
// Loads or exposes widgets.dart for this file. Moving the dependency requires updating this
// reference.
import 'widgets.dart';
// Loads or exposes catalog.dart for this file. Moving the dependency requires updating this
// reference.
import 'catalog.dart';

// Shows trips from the API for the active role.
class TripsScreen extends StatelessWidget {
  // Continues the surrounding declaration or expression near class TripsScreen extends
  // StatelessWidget {. This value or token is interpreted with the adjacent lines.
  const TripsScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const TripsScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => DataView(
    // Passes or defines load with () => session.request('trips', {'mine': session.isSeller}). The
    // receiving widget, build tool or configuration reader uses that setting.
    load: () => session.request('trips', {'mine': session.isSeller}),
    // Passes or defines builder with (data, reload) {. The receiving widget, build tool or
    // configuration reader uses that setting.
    builder: (data, reload) {
      // Initializes trips from records(data). Changing that initial value changes what later
      // reads and calculations receive.
      final trips = records(data);
      // Exits this function or callback with PageBody(. Its caller uses this return value or
      // depends on the early exit.
      return PageBody(
        // Passes or defines children with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        children: [
          // Calls or declares Row with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Row(
            // Passes or defines children with [. The receiving widget, build tool or
            // configuration reader uses that setting.
            children: [
              // Calls or declares Expanded with the shown arguments. Different inputs can change
              // its result, selection or side effects.
              Expanded(
                // Passes or defines child with Text(. The receiving widget, build tool or
                // configuration reader uses that setting.
                child: Text(
                  // Continues the surrounding declaration or expression near child: Text(. This
                  // value or token is interpreted with the adjacent lines.
                  session.isSeller ? 'Trip saya' : 'Jelajahi trip',
                  // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The
                  // receiving widget, build tool or configuration reader uses that setting.
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              // Runs the following branch when session.isSeller is satisfied. Changing the test
              // changes when this path runs.
              if (session.isSeller)
                // Calls or declares FilledButton.icon with the shown arguments. Different inputs
                // can change its result, selection or side effects.
                FilledButton.icon(
                  // onPressed runs when the button is pressed; null disables the button where the
                  // widget supports that.
                  onPressed: () async {
                    // Runs the named operation before proceeding or schedules a widget update.
                    // Removing the await or notification can leave the UI out of sync.
                    await openPage(context, TripEditor(session: session));
                    // Calls or declares reload with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    reload();
                  },
                  // Passes or defines icon with const Icon(Icons.add). The receiving widget,
                  // build tool or configuration reader uses that setting.
                  icon: const Icon(Icons.add),
                  // Passes or defines label with const Text('Buka trip'). The receiving widget,
                  // build tool or configuration reader uses that setting.
                  label: const Text('Buka trip'),
                ),
            ],
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 20),
          // Runs the following branch when trips.isEmpty is satisfied. Changing the test changes
          // when this path runs.
          if (trips.isEmpty)
            // Calls or declares EmptyState with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            EmptyState(
              // Continues the surrounding declaration or expression near EmptyState(. This value
              // or token is interpreted with the adjacent lines.
              session.isSeller
                  // Continues the surrounding expression with this member, branch, condition or
                  // spread. Read the line with the preceding expression before changing it.
                  ? 'Buka trip pertama untuk mulai menerima titipan.'
                  // Continues the surrounding expression with this member, branch, condition or
                  // spread. Read the line with the preceding expression before changing it.
                  : 'Belum ada trip aktif.',
            ),
          // Calls or declares ...trips.map with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          ...trips.map(
            // Continues the surrounding declaration or expression near ...trips.map(. This value
            // or token is interpreted with the adjacent lines.
            (trip) => Card(
              // Passes or defines child with ListTile(. The receiving widget, build tool or
              // configuration reader uses that setting.
              child: ListTile(
                // Passes or defines contentPadding with const EdgeInsets.all(20). The receiving
                // widget, build tool or configuration reader uses that setting.
                contentPadding: const EdgeInsets.all(20),
                // Passes or defines leading with const Icon(Icons.flight_takeoff, color: teal).
                // The receiving widget, build tool or configuration reader uses that setting.
                leading: const Icon(Icons.flight_takeoff, color: teal),
                // Passes or defines title with Text(. The receiving widget, build tool or
                // configuration reader uses that setting.
                title: Text(
                  // Calls or declares trip.string with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  trip.string('name'),
                  // Passes or defines style with const TextStyle(fontWeight: FontWeight.w700).
                  // The receiving widget, build tool or configuration reader uses that setting.
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                // Passes or defines subtitle with Column(. The receiving widget, build tool or
                // configuration reader uses that setting.
                subtitle: Column(
                  // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The
                  // receiving widget, build tool or configuration reader uses that setting.
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // Passes or defines children with [. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  children: [
                    // Calls or declares Text with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    Text(trip.string('destination')),
                    // Continues the surrounding declaration or expression near
                    // Text(trip.string('destination')),. This value or token is interpreted with
                    // the adjacent lines.
                    const SizedBox(height: 6),
                    // Calls or declares Text with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    Text(
                      // Supplies this literal string to the surrounding expression. Changing it
                      // can alter displayed text, a URL, or a key read by another component.
                      '${trip.string('departure')} — ${trip.string('return_date')}',
                    ),
                    // Calls or declares StatusLabel with the shown arguments. Different inputs
                    // can change its result, selection or side effects.
                    StatusLabel(trip.string('status')),
                  ],
                ),
                // Passes or defines trailing with const Icon(Icons.chevron_right). The receiving
                // widget, build tool or configuration reader uses that setting.
                trailing: const Icon(Icons.chevron_right),
                // Passes or defines onTap with () async {. The receiving widget, build tool or
                // configuration reader uses that setting.
                onTap: () async {
                  // Runs the named operation before proceeding or schedules a widget update.
                  // Removing the await or notification can leave the UI out of sync.
                  await openPage(
                    // Continues the surrounding declaration or expression near await openPage(.
                    // This value or token is interpreted with the adjacent lines.
                    context,
                    // Calls or declares TripScreen with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    TripScreen(session: session, id: trip.number('id')),
                  );
                  // Calls or declares reload with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  reload();
                },
              ),
            ),
          ),
        ],
      );
    },
  );
}

// Displays products, buyer requests and check-in history for one trip ID.
class TripScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class TripScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const TripScreen({super.key, required this.session, required this.id});
  // Continues the surrounding declaration or expression near const TripScreen({super.key,
  // required this.session, required this.id});. This value or token is interpreted with the
  // adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final int id;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<TripScreen> createState() => _TripScreenState();
}

// Declares _TripScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _TripScreenState extends State<TripScreen> {
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(title: const Text('Detail trip')). The receiving
    // widget, build tool or configuration reader uses that setting.
    appBar: AppBar(title: const Text('Detail trip')),
    // Passes or defines body with DataView(. The receiving widget, build tool or configuration
    // reader uses that setting.
    body: DataView(
      // Passes or defines load with () => widget.session.request('trip', {'id': widget.id}). The
      // receiving widget, build tool or configuration reader uses that setting.
      load: () => widget.session.request('trip', {'id': widget.id}),
      // Passes or defines builder with (value, reload) {. The receiving widget, build tool or
      // configuration reader uses that setting.
      builder: (value, reload) {
        // Initializes trip from value as Json. Changing that initial value changes what later
        // reads and calculations receive.
        final trip = value as Json;
        // Initializes own from the expression below. Changing that initial value changes what
        // later reads and calculations receive.
        final own =
            // Calls or declares trip.number with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            trip.number('owner_id') == widget.session.userId &&
            // Continues the surrounding declaration or expression near trip.number('owner_id') ==
            // widget.session.userId &&. This value or token is interpreted with the adjacent
            // lines.
            widget.session.isSeller;
        // Initializes active from ['open', 'live'].contains(trip.string('status')). Changing that
        // initial value changes what later reads and calculations receive.
        final active = ['open', 'live'].contains(trip.string('status'));
        // Continues the surrounding declaration or expression near final active = ['open',
        // 'live'].contains(trip.string('status'));. This value or token is interpreted with the
        // adjacent lines.
        Future<void> edit(Widget page) async {
          // Runs the named operation before proceeding or schedules a widget update. Removing the
          // await or notification can leave the UI out of sync.
          await openPage(context, page);
          // Calls or declares reload with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          reload();
        }

        // Exits this function or callback with PageBody(. Its caller uses this return value or
        // depends on the early exit.
        return PageBody(
          // Passes or defines children with [. The receiving widget, build tool or configuration
          // reader uses that setting.
          children: [
            // Calls or declares StatusLabel with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            StatusLabel(trip.string('status')),
            // Continues the surrounding declaration or expression near
            // StatusLabel(trip.string('status')),. This value or token is interpreted with the
            // adjacent lines.
            const SizedBox(height: 12),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text(
              // Calls or declares trip.string with the shown arguments. Different inputs can
              // change its result, selection or side effects.
              trip.string('name'),
              // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The
              // receiving widget, build tool or configuration reader uses that setting.
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const SizedBox(height: 12),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              '${trip.string('destination')} · ${trip.string('owner_name')}',
              // Passes or defines style with const TextStyle(fontSize: 18, color: teal). The
              // receiving widget, build tool or configuration reader uses that setting.
              style: const TextStyle(fontSize: 18, color: teal),
            ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const SizedBox(height: 8),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text('${trip.string('departure')} — ${trip.string('return_date')}'),
            // Continues the surrounding declaration or expression near
            // Text('${trip.string('departure')} — ${trip.string('return_date')}'),. This value or
            // token is interpreted with the adjacent lines.
            const SizedBox(height: 20),
            // Calls or declares Wrap with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Wrap(
              // spacing sets the gap between items; increasing it fits fewer items in a row.
              spacing: 10,
              // Passes or defines runSpacing with 10. The receiving widget, build tool or
              // configuration reader uses that setting.
              runSpacing: 10,
              // Passes or defines children with [. The receiving widget, build tool or
              // configuration reader uses that setting.
              children: [
                // Calls or declares OutlinedButton.icon with the shown arguments. Different
                // inputs can change its result, selection or side effects.
                OutlinedButton.icon(
                  // onPressed runs when the button is pressed; null disables the button where the
                  // widget supports that.
                  onPressed: () => edit(
                    // Calls or declares TrackingScreen with the shown arguments. Different inputs
                    // can change its result, selection or side effects.
                    TrackingScreen(session: widget.session, tripId: widget.id),
                  ),
                  // Passes or defines icon with const Icon(Icons.map_outlined). The receiving
                  // widget, build tool or configuration reader uses that setting.
                  icon: const Icon(Icons.map_outlined),
                  // Passes or defines label with const Text('Lacak trip'). The receiving widget,
                  // build tool or configuration reader uses that setting.
                  label: const Text('Lacak trip'),
                ),
                // Runs the following branch when own && active is satisfied. Changing the test
                // changes when this path runs.
                if (own && active) ...[
                  // Calls or declares OutlinedButton.icon with the shown arguments. Different
                  // inputs can change its result, selection or side effects.
                  OutlinedButton.icon(
                    // onPressed runs when the button is pressed; null disables the button where
                    // the widget supports that.
                    onPressed: () =>
                        // Calls or declares edit with the shown arguments. Different inputs can
                        // change its result, selection or side effects.
                        edit(TripEditor(session: widget.session, trip: trip)),
                    // Passes or defines icon with const Icon(Icons.edit_outlined). The receiving
                    // widget, build tool or configuration reader uses that setting.
                    icon: const Icon(Icons.edit_outlined),
                    // Passes or defines label with const Text('Edit trip'). The receiving widget,
                    // build tool or configuration reader uses that setting.
                    label: const Text('Edit trip'),
                  ),
                  // Calls or declares FilledButton.icon with the shown arguments. Different
                  // inputs can change its result, selection or side effects.
                  FilledButton.icon(
                    // onPressed runs when the button is pressed; null disables the button where
                    // the widget supports that.
                    onPressed: () => edit(
                      // Calls or declares ProductEditor with the shown arguments. Different
                      // inputs can change its result, selection or side effects.
                      ProductEditor(session: widget.session, tripId: widget.id),
                    ),
                    // Passes or defines icon with const Icon(Icons.add). The receiving widget,
                    // build tool or configuration reader uses that setting.
                    icon: const Icon(Icons.add),
                    // Passes or defines label with const Text('Tambah barang'). The receiving
                    // widget, build tool or configuration reader uses that setting.
                    label: const Text('Tambah barang'),
                  ),
                  // Calls or declares OutlinedButton with the shown arguments. Different inputs
                  // can change its result, selection or side effects.
                  OutlinedButton(
                    // onPressed runs when the button is pressed; null disables the button where
                    // the widget supports that.
                    onPressed: _busy
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? null
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : () async {
                            // Initializes next from trip.string('status') == 'open'. Changing
                            // that initial value changes what later reads and calculations
                            // receive.
                            final next = trip.string('status') == 'open'
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                ? 'live'
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                : 'finished';
                            // Runs the following branch when !await confirm( is satisfied.
                            // Changing the test changes when this path runs.
                            if (!await confirm(
                              // Continues the surrounding declaration or expression near if
                              // (!await confirm(. This value or token is interpreted with the
                              // adjacent lines.
                              context,
                              // Supplies this literal string to the surrounding expression.
                              // Changing it can alter displayed text, a URL, or a key read by
                              // another component.
                              'Ubah status trip?',
                              // Updates next using = 'live'. Later reads see this changed value.
                              next == 'live'
                                  // Continues the surrounding expression with this member,
                                  // branch, condition or spread. Read the line with the preceding
                                  // expression before changing it.
                                  ? 'Mulai perjalanan sesuai tanggal trip.'
                                  // Continues the surrounding expression with this member,
                                  // branch, condition or spread. Read the line with the preceding
                                  // expression before changing it.
                                  : 'Tutup katalog trip ini. Pesanan yang berjalan tetap perlu diselesaikan.',
                            // Continues the surrounding declaration or expression near : 'Tutup
                            // katalog trip ini. Pesanan yang berjalan tetap perlu
                            // diselesaikan.',. This value or token is interpreted with the
                            // adjacent lines.
                            )) {
                              // Exits this function or callback with no value. Its caller uses
                              // this return value or depends on the early exit.
                              return;
                            }
                            // Avoid updating or navigating from a screen that was closed while waiting for an async result.
                            if (!mounted || !context.mounted) return;
                            // Runs the named operation before proceeding or schedules a widget
                            // update. Removing the await or notification can leave the UI out of
                            // sync.
                            setState(() => _busy = true);
                            // Runs the following branch when await perform(context, ( is
                            // satisfied. Changing the test changes when this path runs.
                            if (await perform(context, () async {
                              // Runs the named operation before proceeding or schedules a widget
                              // update. Removing the await or notification can leave the UI out
                              // of sync.
                              await widget.session.request('trip_status', {
                                // Sets the id object or request field to widget.id. A renamed
                                // wire key must match the code that reads it.
                                'id': widget.id,
                                // Sets the status object or request field to next. A renamed wire
                                // key must match the code that reads it.
                                'status': next,
                              });
                            // Continues the surrounding declaration or expression near });. This
                            // value or token is interpreted with the adjacent lines.
                            })) {
                              // Calls or declares reload with the shown arguments. Different
                              // inputs can change its result, selection or side effects.
                              reload();
                            }
                            // Checks whether the widget/context still exists after asynchronous
                            // work. Removing the guard risks updating a disposed screen.
                            if (mounted) setState(() => _busy = false);
                          },
                    // Passes or defines child with Text(. The receiving widget, build tool or
                    // configuration reader uses that setting.
                    child: Text(
                      // Calls or declares trip.string with the shown arguments. Different inputs
                      // can change its result, selection or side effects.
                      trip.string('status') == 'open'
                          // Continues the surrounding expression with this member, branch,
                          // condition or spread. Read the line with the preceding expression
                          // before changing it.
                          ? 'Mulai live trip'
                          // Continues the surrounding expression with this member, branch,
                          // condition or spread. Read the line with the preceding expression
                          // before changing it.
                          : 'Selesaikan trip',
                    ),
                  ),
                  // Runs the following branch when trip.string('status') == 'live' is satisfied.
                  // Changing the test changes when this path runs.
                  if (trip.string('status') == 'live')
                    // Calls or declares FilledButton.icon with the shown arguments. Different
                    // inputs can change its result, selection or side effects.
                    FilledButton.icon(
                      // onPressed runs when the button is pressed; null disables the button where
                      // the widget supports that.
                      onPressed: () => edit(
                        // Calls or declares CheckinEditor with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        CheckinEditor(
                          // session provides the shared sign-in, role and API connection for this
                          // screen.
                          session: widget.session,
                          // Passes or defines tripId with widget.id. The receiving widget, build
                          // tool or configuration reader uses that setting.
                          tripId: widget.id,
                        ),
                      ),
                      // Passes or defines icon with const Icon(Icons.my_location). The receiving
                      // widget, build tool or configuration reader uses that setting.
                      icon: const Icon(Icons.my_location),
                      // Passes or defines label with const Text('Check-in lokasi saat ini'). The
                      // receiving widget, build tool or configuration reader uses that setting.
                      label: const Text('Check-in lokasi saat ini'),
                    ),
                ],
                // Runs the following branch when !widget.session.isSeller && is satisfied.
                // Changing the test changes when this path runs.
                if (!widget.session.isSeller &&
                    // Calls or declares trip.number with the shown arguments. Different inputs
                    // can change its result, selection or side effects.
                    trip.number('owner_id') != widget.session.userId &&
                    // Continues the surrounding declaration or expression near
                    // trip.number('owner_id') != widget.session.userId &&. This value or token is
                    // interpreted with the adjacent lines.
                    active)
                  // Calls or declares FilledButton.icon with the shown arguments. Different
                  // inputs can change its result, selection or side effects.
                  FilledButton.icon(
                    // onPressed runs when the button is pressed; null disables the button where
                    // the widget supports that.
                    onPressed: () => edit(
                      // Calls or declares RequestEditor with the shown arguments. Different
                      // inputs can change its result, selection or side effects.
                      RequestEditor(session: widget.session, tripId: widget.id),
                    ),
                    // Passes or defines icon with const Icon(Icons.add_comment_outlined). The
                    // receiving widget, build tool or configuration reader uses that setting.
                    icon: const Icon(Icons.add_comment_outlined),
                    // Passes or defines label with const Text('Request barang'). The receiving
                    // widget, build tool or configuration reader uses that setting.
                    label: const Text('Request barang'),
                  ),
              ],
            ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const Divider(height: 40),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text('Katalog trip', style: Theme.of(context).textTheme.titleLarge),
            // Continues the surrounding declaration or expression near Text('Katalog trip',
            // style: Theme.of(context).textTheme.titleLarge),. This value or token is interpreted
            // with the adjacent lines.
            const SizedBox(height: 16),
            // Runs the following branch when trip.rows('products').isEmpty is satisfied. Changing
            // the test changes when this path runs.
            if (trip.rows('products').isEmpty)
              // Continues the surrounding declaration or expression near if
              // (trip.rows('products').isEmpty). This value or token is interpreted with the
              // adjacent lines.
              const EmptyState('Belum ada barang di trip ini.'),
            // Runs the following branch when own is satisfied. Changing the test changes when
            // this path runs.
            if (own)
              // Continues the surrounding expression with this member, branch, condition or
              // spread. Read the line with the preceding expression before changing it.
              ...trip
                  // Calls or declares .rows with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  .rows('products')
                  // Calls or declares .map with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  .map(
                    // Continues the surrounding declaration or expression near .map(. This value
                    // or token is interpreted with the adjacent lines.
                    (product) => Card(
                      // Passes or defines child with ListTile(. The receiving widget, build tool
                      // or configuration reader uses that setting.
                      child: ListTile(
                        // Passes or defines title with Text(product.string('name')). The
                        // receiving widget, build tool or configuration reader uses that setting.
                        title: Text(product.string('name')),
                        // Passes or defines subtitle with Text(. The receiving widget, build tool
                        // or configuration reader uses that setting.
                        subtitle: Text(
                          // Supplies this literal string to the surrounding expression. Changing
                          // it can alter displayed text, a URL, or a key read by another
                          // component.
                          '${money(product.number('price'))} · Stok ${product.number('stock')}',
                        ),
                        // Passes or defines trailing with const Icon(Icons.edit_outlined). The
                        // receiving widget, build tool or configuration reader uses that setting.
                        trailing: const Icon(Icons.edit_outlined),
                        // Passes or defines onTap with () => edit(. The receiving widget, build
                        // tool or configuration reader uses that setting.
                        onTap: () => edit(
                          // Calls or declares ProductEditor with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          ProductEditor(
                            // session provides the shared sign-in, role and API connection for
                            // this screen.
                            session: widget.session,
                            // Passes or defines tripId with widget.id. The receiving widget,
                            // build tool or configuration reader uses that setting.
                            tripId: widget.id,
                            // Passes or defines product with product. The receiving widget, build
                            // tool or configuration reader uses that setting.
                            product: product,
                          ),
                        ),
                      ),
                    ),
                  ),
            // Runs the following branch when !own is satisfied. Changing the test changes when
            // this path runs.
            if (!own)
              // Calls or declares ProductGrid with the shown arguments. Different inputs can
              // change its result, selection or side effects.
              ProductGrid(
                // session provides the shared sign-in, role and API connection for this screen.
                session: widget.session,
                // Passes or defines products with trip.rows('products'). The receiving widget,
                // build tool or configuration reader uses that setting.
                products: trip.rows('products'),
                // Passes or defines onReturn with reload. The receiving widget, build tool or
                // configuration reader uses that setting.
                onReturn: reload,
              ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const Divider(height: 40),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Request barang',
              // Passes or defines style with Theme.of(context).textTheme.titleLarge. The
              // receiving widget, build tool or configuration reader uses that setting.
              style: Theme.of(context).textTheme.titleLarge,
            ),
            // Runs the following branch when trip.rows('requests').isEmpty is satisfied. Changing
            // the test changes when this path runs.
            if (trip.rows('requests').isEmpty)
              // Continues the surrounding declaration or expression near if
              // (trip.rows('requests').isEmpty). This value or token is interpreted with the
              // adjacent lines.
              const Padding(
                // padding sets space inside the widget boundary; increasing it reduces the room
                // available for content.
                padding: EdgeInsets.symmetric(vertical: 16),
                // Passes or defines child with Text('Belum ada request.'). The receiving widget,
                // build tool or configuration reader uses that setting.
                child: Text('Belum ada request.'),
              ),
            // Continues the surrounding expression with this member, branch, condition or spread.
            // Read the line with the preceding expression before changing it.
            ...trip
                // Calls or declares .rows with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                .rows('requests')
                // Calls or declares .map with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                .map(
                  // Continues the surrounding declaration or expression near .map(. This value or
                  // token is interpreted with the adjacent lines.
                  (request) => Card(
                    // Passes or defines child with Padding(. The receiving widget, build tool or
                    // configuration reader uses that setting.
                    child: Padding(
                      // padding sets space inside the widget boundary; increasing it reduces the
                      // room available for content.
                      padding: const EdgeInsets.all(16),
                      // Passes or defines child with Column(. The receiving widget, build tool or
                      // configuration reader uses that setting.
                      child: Column(
                        // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The
                        // receiving widget, build tool or configuration reader uses that setting.
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // Passes or defines children with [. The receiving widget, build tool or
                        // configuration reader uses that setting.
                        children: [
                          // Calls or declares Text with the shown arguments. Different inputs can
                          // change its result, selection or side effects.
                          Text(
                            // Calls or declares request.string with the shown arguments.
                            // Different inputs can change its result, selection or side effects.
                            request.string('name'),
                            // Passes or defines style with const TextStyle(fontWeight:
                            // FontWeight.w700). The receiving widget, build tool or configuration
                            // reader uses that setting.
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          // Calls or declares Text with the shown arguments. Different inputs can
                          // change its result, selection or side effects.
                          Text(request.string('description')),
                          // Calls or declares Text with the shown arguments. Different inputs can
                          // change its result, selection or side effects.
                          Text('Dari ${request.string('buyer_name')}'),
                          // Calls or declares StatusLabel with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          StatusLabel(request.string('status')),
                          // Runs the following branch when own && is satisfied. Changing the test
                          // changes when this path runs.
                          if (own &&
                              // Continues the surrounding declaration or expression near if (own
                              // &&. This value or token is interpreted with the adjacent lines.
                              active &&
                              // Calls or declares request.string with the shown arguments.
                              // Different inputs can change its result, selection or side
                              // effects.
                              request.string('status') == 'pending')
                            // Calls or declares Wrap with the shown arguments. Different inputs
                            // can change its result, selection or side effects.
                            Wrap(
                              // spacing sets the gap between items; increasing it fits fewer
                              // items in a row.
                              spacing: 12,
                              // Passes or defines children with [. The receiving widget, build
                              // tool or configuration reader uses that setting.
                              children: [
                                // Calls or declares TextButton with the shown arguments.
                                // Different inputs can change its result, selection or side
                                // effects.
                                TextButton(
                                  // onPressed runs when the button is pressed; null disables the
                                  // button where the widget supports that.
                                  onPressed: () => edit(
                                    // Calls or declares ProductEditor with the shown arguments.
                                    // Different inputs can change its result, selection or side
                                    // effects.
                                    ProductEditor(
                                      // session provides the shared sign-in, role and API
                                      // connection for this screen.
                                      session: widget.session,
                                      // Passes or defines tripId with widget.id. The receiving
                                      // widget, build tool or configuration reader uses that
                                      // setting.
                                      tripId: widget.id,
                                      // Passes or defines request with request. The receiving
                                      // widget, build tool or configuration reader uses that
                                      // setting.
                                      request: request,
                                    ),
                                  ),
                                  // Passes or defines child with const Text('Setujui & buat
                                  // barang'). The receiving widget, build tool or configuration
                                  // reader uses that setting.
                                  child: const Text('Setujui & buat barang'),
                                ),
                                // Calls or declares TextButton with the shown arguments.
                                // Different inputs can change its result, selection or side
                                // effects.
                                TextButton(
                                  // onPressed runs when the button is pressed; null disables the
                                  // button where the widget supports that.
                                  onPressed: _busy
                                      // Continues the surrounding expression with this member,
                                      // branch, condition or spread. Read the line with the
                                      // preceding expression before changing it.
                                      ? null
                                      // Continues the surrounding expression with this member,
                                      // branch, condition or spread. Read the line with the
                                      // preceding expression before changing it.
                                      : () async {
                                          // Runs the named operation before proceeding or
                                          // schedules a widget update. Removing the await or
                                          // notification can leave the UI out of sync.
                                          setState(() => _busy = true);
                                          // Runs the following branch when await perform(context,
                                          // ( is satisfied. Changing the test changes when this
                                          // path runs.
                                          if (await perform(context, () async {
                                            // Runs the named operation before proceeding or
                                            // schedules a widget update. Removing the await or
                                            // notification can leave the UI out of sync.
                                            await widget.session.request(
                                              // Supplies this literal string to the surrounding
                                              // expression. Changing it can alter displayed text, a
                                              // URL, or a key read by another component.
                                              'review_request',
                                              {
                                                // Sets the id object or request field to
                                                // request.number('id'). A renamed wire key must match
                                                // the code that reads it.
                                                'id': request.number('id'),
                                                // Sets the approve object or request field to false. A
                                                // renamed wire key must match the code that reads it.
                                                'approve': false,
                                              },
                                            );
                                          // Continues the surrounding declaration or expression
                                          // near );. This value or token is interpreted with the
                                          // adjacent lines.
                                          })) {
                                            // Calls or declares reload with the shown arguments.
                                            // Different inputs can change its result, selection or
                                            // side effects.
                                            reload();
                                          }
                                          // Checks whether the widget/context still exists after
                                          // asynchronous work. Removing the guard risks updating
                                          // a disposed screen.
                                          if (mounted && context.mounted) {
                                            // Runs the named operation before proceeding or
                                            // schedules a widget update. Removing the await or
                                            // notification can leave the UI out of sync.
                                            setState(() => _busy = false);
                                          }
                                        },
                                  // Passes or defines child with const Text('Tolak'). The
                                  // receiving widget, build tool or configuration reader uses
                                  // that setting.
                                  child: const Text('Tolak'),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
            // Runs the following branch when own is satisfied. Changing the test changes when
            // this path runs.
            if (own) ...[
              // Continues the surrounding declaration or expression near if (own) ...[. This
              // value or token is interpreted with the adjacent lines.
              const Divider(height: 40),
              // Calls or declares Text with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Text(
                // Supplies this literal string to the surrounding expression. Changing it can
                // alter displayed text, a URL, or a key read by another component.
                'Ringkasan belanja',
                // Passes or defines style with Theme.of(context).textTheme.titleLarge. The
                // receiving widget, build tool or configuration reader uses that setting.
                style: Theme.of(context).textTheme.titleLarge,
              ),
              // Runs the following branch when trip.rows('summary').isEmpty is satisfied.
              // Changing the test changes when this path runs.
              if (trip.rows('summary').isEmpty)
                // Continues the surrounding declaration or expression near if
                // (trip.rows('summary').isEmpty). This value or token is interpreted with the
                // adjacent lines.
                const Padding(
                  // padding sets space inside the widget boundary; increasing it reduces the room
                  // available for content.
                  padding: EdgeInsets.symmetric(vertical: 16),
                  // Passes or defines child with Text('Belum ada pesanan.'). The receiving
                  // widget, build tool or configuration reader uses that setting.
                  child: Text('Belum ada pesanan.'),
                ),
              // Continues the surrounding expression with this member, branch, condition or
              // spread. Read the line with the preceding expression before changing it.
              ...trip
                  // Calls or declares .rows with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  .rows('summary')
                  // Calls or declares .map with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  .map(
                    // Continues the surrounding declaration or expression near .map(. This value
                    // or token is interpreted with the adjacent lines.
                    (item) => ListTile(
                      // Passes or defines contentPadding with EdgeInsets.zero. The receiving
                      // widget, build tool or configuration reader uses that setting.
                      contentPadding: EdgeInsets.zero,
                      // Passes or defines title with Text(item.string('name')). The receiving
                      // widget, build tool or configuration reader uses that setting.
                      title: Text(item.string('name')),
                      // Passes or defines subtitle with Text('${item.number('quantity')}
                      // barang'). The receiving widget, build tool or configuration reader uses
                      // that setting.
                      subtitle: Text('${item.number('quantity')} barang'),
                      // Passes or defines trailing with Text(money(item.number('total'))). The
                      // receiving widget, build tool or configuration reader uses that setting.
                      trailing: Text(money(item.number('total'))),
                    ),
                  ),
            ],
          ],
        );
      },
    ),
  );
}

// Creates or edits trip dates and destination. Existing values prefill the editor.
class TripEditor extends StatefulWidget {
  // Continues the surrounding declaration or expression near class TripEditor extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const TripEditor({super.key, required this.session, this.trip});
  // Continues the surrounding declaration or expression near const TripEditor({super.key,
  // required this.session, this.trip});. This value or token is interpreted with the adjacent
  // lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final Json? trip;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<TripEditor> createState() => _TripEditorState();
}

// Declares _TripEditorState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _TripEditorState extends State<TripEditor> {
  // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later
  // reads and calculations receive.
  final _form = GlobalKey<FormState>();
  // Initializes final _name from TextEditingController(text: widget.trip?.string('name')).
  // Changing that initial value changes what later reads and calculations receive.
  late final _name = TextEditingController(text: widget.trip?.string('name'));
  // Initializes final _destination from TextEditingController(. Changing that initial value
  // changes what later reads and calculations receive.
  late final _destination = TextEditingController(
    // Passes or defines text with widget.trip?.string('destination'). The receiving widget, build
    // tool or configuration reader uses that setting.
    text: widget.trip?.string('destination'),
  );
  // Initializes final _departure from TextEditingController(. Changing that initial value changes
  // what later reads and calculations receive.
  late final _departure = TextEditingController(
    // Passes or defines text with widget.trip?.string('departure'). The receiving widget, build
    // tool or configuration reader uses that setting.
    text: widget.trip?.string('departure'),
  );
  // Initializes final _return from TextEditingController(. Changing that initial value changes
  // what later reads and calculations receive.
  late final _return = TextEditingController(
    // Passes or defines text with widget.trip?.string('return_date'). The receiving widget, build
    // tool or configuration reader uses that setting.
    text: widget.trip?.string('return_date'),
  );
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  // Opens the date picker for the controller supplied by the caller.
  Future<void> _pick(TextEditingController controller) async {
    // Initializes date from await showDatePicker(. Changing that initial value changes what later
    // reads and calculations receive.
    final date = await showDatePicker(
      // Passes or defines context with context. The receiving widget, build tool or configuration
      // reader uses that setting.
      context: context,
      // Passes or defines initialDate with DateTime.tryParse(controller.text) ?? DateTime.now().
      // The receiving widget, build tool or configuration reader uses that setting.
      initialDate: DateTime.tryParse(controller.text) ?? DateTime.now(),
      // Sets the earliest selectable date. This changes the picker only; the API still validates submitted dates.
      firstDate: DateTime(2020),
      // Sets the latest selectable date. Raising it expands picker choices.
      lastDate: DateTime(2100),
    );
    // Runs the following branch when date != null) controller.text =
    // date.toIso8601String().substring(0, 10 is satisfied. Changing the test changes when this
    // path runs.
    if (date != null) controller.text = date.toIso8601String().substring(0, 10);
  }

  // Provides Future<void> _submit() async { to the enclosing declaration. Its meaning depends on
  // the surrounding block and file format.
  Future<void> _submit() async {
    // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the
    // test changes when this path runs.
    if (!_form.currentState!.validate()) return;
    // Runs the following branch when _return.text.compareTo(_departure.text) < 0 is satisfied.
    // Changing the test changes when this path runs.
    if (_return.text.compareTo(_departure.text) < 0) {
      // Calls or declares showMessage with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      showMessage(context, 'Tanggal kembali harus setelah tanggal berangkat.');
      // Exits this function or callback with no value. Its caller uses this return value or
      // depends on the early exit.
      return;
    }
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    setState(() => _busy = true);
    // Initializes ok from await perform(context, () async {. Changing that initial value changes
    // what later reads and calculations receive.
    final ok = await perform(context, () async {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      await widget.session.request('save_trip', {
        // Runs the following branch when widget.trip != null) 'id': widget.trip!.number('id' is
        // satisfied. Changing the test changes when this path runs.
        if (widget.trip != null) 'id': widget.trip!.number('id'),
        // Sets the name object or request field to _name.text. A renamed wire key must match the
        // code that reads it.
        'name': _name.text,
        // Sets the destination object or request field to _destination.text. A renamed wire key
        // must match the code that reads it.
        'destination': _destination.text,
        // Sets the departure object or request field to _departure.text. A renamed wire key must
        // match the code that reads it.
        'departure': _departure.text,
        // Sets the return_date object or request field to _return.text. A renamed wire key must
        // match the code that reads it.
        'return_date': _return.text,
      });
    });
    // Checks whether the widget/context still exists after asynchronous work. Removing the guard
    // risks updating a disposed screen.
    if (mounted && context.mounted) {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      setState(() => _busy = false);
      // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the
      // test changes when this path runs.
      if (ok) Navigator.pop(context, true);
    }
  }

  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Iterates according to final controller in [_name, _destination, _departure, _return].
    // Changing bounds or the source changes which entries are visited.
    for (final controller in [_name, _destination, _departure, _return]) {
      // Releases the named controller, timer or parent resources. Removing cleanup may keep
      // callbacks or resources alive after leaving a screen.
      controller.dispose();
    }
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration
    // reader uses that setting.
    appBar: AppBar(
      // Passes or defines title with Text(widget.trip == null ? 'Buka trip' : 'Edit trip'). The
      // receiving widget, build tool or configuration reader uses that setting.
      title: Text(widget.trip == null ? 'Buka trip' : 'Edit trip'),
    ),
    // Passes or defines body with Form(. The receiving widget, build tool or configuration reader
    // uses that setting.
    body: Form(
      // key identifies the widget or operation for its caller; changing it can reset widget state
      // or break a retry.
      key: _form,
      // Passes or defines child with PageBody(. The receiving widget, build tool or configuration
      // reader uses that setting.
      child: PageBody(
        // Passes or defines children with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        children: [
          // Calls or declares Input with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Input(_name, 'Nama trip'),
          // Calls or declares Input with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Input(_destination, 'Destinasi'),
          // Iterates according to final entry in {. Changing bounds or the source changes which
          // entries are visited.
          for (final entry in {
            // Passes or defines _departure with 'Tanggal berangkat'. The receiving widget, build
            // tool or configuration reader uses that setting.
            _departure: 'Tanggal berangkat',
            // Passes or defines _return with 'Tanggal kembali'. The receiving widget, build tool
            // or configuration reader uses that setting.
            _return: 'Tanggal kembali',
          // Continues the surrounding declaration or expression near _return: 'Tanggal kembali',.
          // This value or token is interpreted with the adjacent lines.
          }.entries)
            // Calls or declares Padding with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Padding(
              // padding sets space inside the widget boundary; increasing it reduces the room
              // available for content.
              padding: const EdgeInsets.only(bottom: 16),
              // Passes or defines child with TextFormField(. The receiving widget, build tool or
              // configuration reader uses that setting.
              child: TextFormField(
                // controller connects the field to its saved input; using another controller
                // reads or edits a different value.
                controller: entry.key,
                // Passes or defines readOnly with true. The receiving widget, build tool or
                // configuration reader uses that setting.
                readOnly: true,
                // validator decides which input is rejected in the form; PHP still validates the
                // submitted value.
                validator: requiredText,
                // Passes or defines onTap with () => _pick(entry.key). The receiving widget,
                // build tool or configuration reader uses that setting.
                onTap: () => _pick(entry.key),
                // Passes or defines decoration with InputDecoration(. The receiving widget, build
                // tool or configuration reader uses that setting.
                decoration: InputDecoration(
                  // Passes or defines labelText with entry.value. The receiving widget, build
                  // tool or configuration reader uses that setting.
                  labelText: entry.value,
                  // Passes or defines suffixIcon with const Icon(Icons.calendar_today_outlined).
                  // The receiving widget, build tool or configuration reader uses that setting.
                  suffixIcon: const Icon(Icons.calendar_today_outlined),
                ),
              ),
            ),
          // Calls or declares SubmitButton with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          SubmitButton(busy: _busy, onPressed: _submit, label: 'Simpan trip'),
        ],
      ),
    ),
  );
}

// Lets the user pick a photo and uploads it to the PHP endpoint. Cancellation returns no path.
Future<String?> pickAndUpload(
  // Continues the surrounding declaration or expression near Future<String?> pickAndUpload(. This
  // value or token is interpreted with the adjacent lines.
  BuildContext context,
  // Continues the surrounding declaration or expression near BuildContext context,. This value or
  // token is interpreted with the adjacent lines.
  Session session, {
  // Initializes selfie from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool selfie = false,
// Continues the surrounding declaration or expression near bool selfie = false,. This value or
// token is interpreted with the adjacent lines.
}) async {
  // Continues the surrounding declaration or expression near }) async {. This value or token is
  // interpreted with the adjacent lines.
  ImageSource? source;
  // Runs the following branch when selfie is satisfied. Changing the test changes when this path
  // runs.
  if (selfie) {
    // Updates source using ImageSource.camera. Later reads see this changed value.
    source = ImageSource.camera;
  // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
  // what happens after a failed or skipped operation.
  } else {
    // Updates source using await showModalBottomSheet<ImageSource>(. Later reads see this changed
    // value.
    source = await showModalBottomSheet<ImageSource>(
      // Passes or defines context with context. The receiving widget, build tool or configuration
      // reader uses that setting.
      context: context,
      // Passes or defines builder with (context) => SafeArea(. The receiving widget, build tool
      // or configuration reader uses that setting.
      builder: (context) => SafeArea(
        // Passes or defines child with Wrap(. The receiving widget, build tool or configuration
        // reader uses that setting.
        child: Wrap(
          // Passes or defines children with [. The receiving widget, build tool or configuration
          // reader uses that setting.
          children: [
            // Calls or declares ListTile with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            ListTile(
              // Passes or defines leading with const Icon(Icons.camera_alt_outlined). The
              // receiving widget, build tool or configuration reader uses that setting.
              leading: const Icon(Icons.camera_alt_outlined),
              // Passes or defines title with const Text('Kamera'). The receiving widget, build
              // tool or configuration reader uses that setting.
              title: const Text('Kamera'),
              // Passes or defines onTap with () => Navigator.pop(context, ImageSource.camera).
              // The receiving widget, build tool or configuration reader uses that setting.
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            // Calls or declares ListTile with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            ListTile(
              // Passes or defines leading with const Icon(Icons.photo_library_outlined). The
              // receiving widget, build tool or configuration reader uses that setting.
              leading: const Icon(Icons.photo_library_outlined),
              // Passes or defines title with const Text('Galeri'). The receiving widget, build
              // tool or configuration reader uses that setting.
              title: const Text('Galeri'),
              // Passes or defines onTap with () => Navigator.pop(context, ImageSource.gallery).
              // The receiving widget, build tool or configuration reader uses that setting.
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }
  // Runs the following branch when source == null is satisfied. Changing the test changes when
  // this path runs.
  if (source == null) return null;
  // Runs the following branch when selfie && is satisfied. Changing the test changes when this
  // path runs.
  if (selfie &&
      // Continues the surrounding declaration or expression near if (selfie &&. This value or
      // token is interpreted with the adjacent lines.
      !kIsWeb &&
      [
        // Continues the surrounding declaration or expression near [. This value or token is
        // interpreted with the adjacent lines.
        TargetPlatform.windows,
        // Continues the surrounding declaration or expression near TargetPlatform.windows,. This
        // value or token is interpreted with the adjacent lines.
        TargetPlatform.linux,
        // Continues the surrounding declaration or expression near TargetPlatform.linux,. This
        // value or token is interpreted with the adjacent lines.
        TargetPlatform.macOS,
      // Continues the surrounding declaration or expression near TargetPlatform.macOS,. This
      // value or token is interpreted with the adjacent lines.
      ].contains(defaultTargetPlatform)) {
    // Stops the current operation and reports this error to the caller. Changing the condition or
    // status changes which failures the UI sees.
    throw const ApiException(
      // Supplies this literal string to the surrounding expression. Changing it can alter
      // displayed text, a URL, or a key read by another component.
      'Gunakan ponsel atau browser dengan kamera untuk selfie check-in.',
    );
  }
  // Initializes image from await ImagePicker().pickImage(. Changing that initial value changes
  // what later reads and calculations receive.
  final image = await ImagePicker().pickImage(
    // Passes or defines source with source. The receiving widget, build tool or configuration
    // reader uses that setting.
    source: source,
    // Passes or defines preferredCameraDevice with selfie ? CameraDevice.front :
    // CameraDevice.rear. The receiving widget, build tool or configuration reader uses that
    // setting.
    preferredCameraDevice: selfie ? CameraDevice.front : CameraDevice.rear,
    // maxWidth caps image size or layout width depending on the calling widget.
    maxWidth: 1200,
    // Passes or defines maxHeight with 1200. The receiving widget, build tool or configuration
    // reader uses that setting.
    maxHeight: 1200,
    // Sets JPEG quality to 80 where supported. Higher quality generally increases upload size.
    imageQuality: 80,
  );
  // Runs the following branch when image == null is satisfied. Changing the test changes when
  // this path runs.
  if (image == null) return null;
  // Initializes bytes from await image.readAsBytes(). Changing that initial value changes what
  // later reads and calculations receive.
  final bytes = await image.readAsBytes();
  // Runs the following branch when bytes.length > 6000000) throw const ApiException('Foto
  // maksimal 6 MB.' is satisfied. Changing the test changes when this path runs.
  if (bytes.length > 6000000) throw const ApiException('Foto maksimal 6 MB.');
  // Initializes result from the expression below. Changing that initial value changes what later
  // reads and calculations receive.
  final result =
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      await session.request('upload', {'image': base64Encode(bytes)}) as Map;
  // Exits this function or callback with result['path'] as String. Its caller uses this return
  // value or depends on the early exit.
  return result['path'] as String;
}

// Edits price, inventory, category IDs and product photo for a trip.
class ProductEditor extends StatefulWidget {
  // Continues the surrounding declaration or expression near class ProductEditor extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const ProductEditor({
    // Continues the surrounding declaration or expression near const ProductEditor({. This value
    // or token is interpreted with the adjacent lines.
    super.key,
    // Loads or exposes d this.session, for this file. Moving the dependency requires updating
    // this reference.
    required this.session,
    // Loads or exposes d this.tripId, for this file. Moving the dependency requires updating this
    // reference.
    required this.tripId,
    // Continues the surrounding declaration or expression near required this.tripId,. This value
    // or token is interpreted with the adjacent lines.
    this.product,
    // Continues the surrounding declaration or expression near this.product,. This value or token
    // is interpreted with the adjacent lines.
    this.request,
  });
  // Continues the surrounding declaration or expression near });. This value or token is
  // interpreted with the adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final int tripId;
  // Continues the surrounding declaration or expression near final int tripId;. This value or
  // token is interpreted with the adjacent lines.
  final Json? product;
  // Continues the surrounding declaration or expression near final Json? product;. This value or
  // token is interpreted with the adjacent lines.
  final Json? request;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<ProductEditor> createState() => _ProductEditorState();
}

// Declares _ProductEditorState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _ProductEditorState extends State<ProductEditor> {
  // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later
  // reads and calculations receive.
  final _form = GlobalKey<FormState>();
  // Initializes final _name from TextEditingController(. Changing that initial value changes what
  // later reads and calculations receive.
  late final _name = TextEditingController(
    // Passes or defines text with (widget.product ?? widget.request)?.string('name'). The
    // receiving widget, build tool or configuration reader uses that setting.
    text: (widget.product ?? widget.request)?.string('name'),
  );
  // Initializes final _description from TextEditingController(. Changing that initial value
  // changes what later reads and calculations receive.
  late final _description = TextEditingController(
    // Passes or defines text with (widget.product ?? widget.request)?.string('description'). The
    // receiving widget, build tool or configuration reader uses that setting.
    text: (widget.product ?? widget.request)?.string('description'),
  );
  // Initializes final _price from TextEditingController(. Changing that initial value changes
  // what later reads and calculations receive.
  late final _price = TextEditingController(
    // Passes or defines text with widget.product?.string('price'). The receiving widget, build
    // tool or configuration reader uses that setting.
    text: widget.product?.string('price'),
  );
  // Initializes final _stock from TextEditingController(. Changing that initial value changes
  // what later reads and calculations receive.
  late final _stock = TextEditingController(
    // Passes or defines text with widget.product?.string('stock'). The receiving widget, build
    // tool or configuration reader uses that setting.
    text: widget.product?.string('stock'),
  );
  // Initializes String _photo from widget.product?.string('photo') ?? ''. Changing that initial
  // value changes what later reads and calculations receive.
  late String _photo = widget.product?.string('photo') ?? '';
  // Initializes final Set<int> _categories from the expression below. Changing that initial value
  // changes what later reads and calculations receive.
  late final Set<int> _categories =
      // Continues the surrounding declaration or expression near late final Set<int> _categories
      // =. This value or token is interpreted with the adjacent lines.
      widget.product?.rows('categories').map((c) => c.number('id')).toSet() ??
      {};
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  // Uploads a product photo and updates the editor only after the API returns its path.
  Future<void> _upload() async {
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    setState(() => _busy = true);
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    await perform(context, () async {
      // Initializes path from await pickAndUpload(context, widget.session). Changing that initial
      // value changes what later reads and calculations receive.
      final path = await pickAndUpload(context, widget.session);
      // Checks whether the widget/context still exists after asynchronous work. Removing the
      // guard risks updating a disposed screen.
      if (path != null && mounted) setState(() => _photo = path);
    });
    // Checks whether the widget/context still exists after asynchronous work. Removing the guard
    // risks updating a disposed screen.
    if (mounted) setState(() => _busy = false);
  }

  // Provides Future<void> _submit() async { to the enclosing declaration. Its meaning depends on
  // the surrounding block and file format.
  Future<void> _submit() async {
    // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the
    // test changes when this path runs.
    if (!_form.currentState!.validate()) return;
    // Runs the following branch when _photo.isEmpty || _categories.isEmpty is satisfied. Changing
    // the test changes when this path runs.
    if (_photo.isEmpty || _categories.isEmpty) {
      // Calls or declares showMessage with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      showMessage(context, 'Unggah foto dan pilih minimal satu kategori.');
      // Exits this function or callback with no value. Its caller uses this return value or
      // depends on the early exit.
      return;
    }
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    setState(() => _busy = true);
    // Initializes ok from await perform(context, () async {. Changing that initial value changes
    // what later reads and calculations receive.
    final ok = await perform(context, () async {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      await widget.session.request(
        // Updates widget.request using = null ? 'save_product' : 'review_request'. Later reads
        // see this changed value.
        widget.request == null ? 'save_product' : 'review_request',
        {
          // Sets the trip_id object or request field to widget.tripId. A renamed wire key must
          // match the code that reads it.
          'trip_id': widget.tripId,
          // Runs the following branch when widget.product != null) 'id':
          // widget.product!.number('id' is satisfied. Changing the test changes when this path
          // runs.
          if (widget.product != null) 'id': widget.product!.number('id'),
          // Runs the following branch when widget.request != null is satisfied. Changing the test
          // changes when this path runs.
          if (widget.request != null) ...{
            // Sets the id object or request field to widget.request!.number('id'). A renamed wire
            // key must match the code that reads it.
            'id': widget.request!.number('id'),
            // Sets the approve object or request field to true. A renamed wire key must match the
            // code that reads it.
            'approve': true,
          },
          // Sets the name object or request field to _name.text. A renamed wire key must match
          // the code that reads it.
          'name': _name.text,
          // Sets the description object or request field to _description.text. A renamed wire key
          // must match the code that reads it.
          'description': _description.text,
          // price represents the price in whole rupiah; checkout uses current server prices and
          // saves an order snapshot.
          'price': int.parse(_price.text),
          // stock sets the available unit count; checkout holds row locks before decreasing it.
          'stock': int.parse(_stock.text),
          // Sets the photo object or request field to _photo. A renamed wire key must match the
          // code that reads it.
          'photo': _photo,
          // Sets the category_ids object or request field to _categories.toList(). A renamed wire
          // key must match the code that reads it.
          'category_ids': _categories.toList(),
        },
      );
    });
    // Checks whether the widget/context still exists after asynchronous work. Removing the guard
    // risks updating a disposed screen.
    if (mounted && context.mounted) {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      setState(() => _busy = false);
      // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the
      // test changes when this path runs.
      if (ok) Navigator.pop(context, true);
    }
  }

  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Iterates according to final controller in [_name, _description, _price, _stock]. Changing
    // bounds or the source changes which entries are visited.
    for (final controller in [_name, _description, _price, _stock]) {
      // Releases the named controller, timer or parent resources. Removing cleanup may keep
      // callbacks or resources alive after leaving a screen.
      controller.dispose();
    }
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration
    // reader uses that setting.
    appBar: AppBar(
      // Passes or defines title with Text(. The receiving widget, build tool or configuration
      // reader uses that setting.
      title: Text(
        // Continues the surrounding declaration or expression near title: Text(. This value or
        // token is interpreted with the adjacent lines.
        widget.request != null
            // Continues the surrounding expression with this member, branch, condition or spread.
            // Read the line with the preceding expression before changing it.
            ? 'Setujui request'
            // Continues the surrounding expression with this member, branch, condition or spread.
            // Read the line with the preceding expression before changing it.
            : widget.product != null
            // Continues the surrounding expression with this member, branch, condition or spread.
            // Read the line with the preceding expression before changing it.
            ? 'Edit barang'
            // Continues the surrounding expression with this member, branch, condition or spread.
            // Read the line with the preceding expression before changing it.
            : 'Tambah barang',
      ),
    ),
    // Passes or defines body with DataView(. The receiving widget, build tool or configuration
    // reader uses that setting.
    body: DataView(
      // Passes or defines load with () => widget.session.request('categories'). The receiving
      // widget, build tool or configuration reader uses that setting.
      load: () => widget.session.request('categories'),
      // Passes or defines builder with (data, reload) => Form(. The receiving widget, build tool
      // or configuration reader uses that setting.
      builder: (data, reload) => Form(
        // key identifies the widget or operation for its caller; changing it can reset widget
        // state or break a retry.
        key: _form,
        // Passes or defines child with PageBody(. The receiving widget, build tool or
        // configuration reader uses that setting.
        child: PageBody(
          // Passes or defines children with [. The receiving widget, build tool or configuration
          // reader uses that setting.
          children: [
            // Runs the following branch when _photo.isNotEmpty is satisfied. Changing the test
            // changes when this path runs.
            if (_photo.isNotEmpty)
              // Calls or declares Padding with the shown arguments. Different inputs can change
              // its result, selection or side effects.
              Padding(
                // padding sets space inside the widget boundary; increasing it reduces the room
                // available for content.
                padding: const EdgeInsets.only(bottom: 16),
                // Passes or defines child with Photo(widget.session.photo(_photo), height: 220).
                // The receiving widget, build tool or configuration reader uses that setting.
                child: Photo(widget.session.photo(_photo), height: 220),
              ),
            // Calls or declares OutlinedButton.icon with the shown arguments. Different inputs
            // can change its result, selection or side effects.
            OutlinedButton.icon(
              // onPressed runs when the button is pressed; null disables the button where the
              // widget supports that.
              onPressed: _busy ? null : _upload,
              // Passes or defines icon with const Icon(Icons.add_a_photo_outlined). The receiving
              // widget, build tool or configuration reader uses that setting.
              icon: const Icon(Icons.add_a_photo_outlined),
              // Passes or defines label with const Text('Pilih foto barang'). The receiving
              // widget, build tool or configuration reader uses that setting.
              label: const Text('Pilih foto barang'),
            ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const SizedBox(height: 20),
            // Runs the following branch when widget.request == null is satisfied. Changing the
            // test changes when this path runs.
            if (widget.request == null) ...[
              // Calls or declares Input with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Input(_name, 'Nama barang'),
              // Calls or declares Input with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Input(_description, 'Deskripsi', lines: 4),
            // Continues the surrounding declaration or expression near Input(_description,
            // 'Deskripsi', lines: 4),. This value or token is interpreted with the adjacent
            // lines.
            ] else ...[
              // Calls or declares Text with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Text(_name.text, style: Theme.of(context).textTheme.titleLarge),
              // Calls or declares Text with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Text(_description.text),
              // Continues the surrounding declaration or expression near
              // Text(_description.text),. This value or token is interpreted with the adjacent
              // lines.
              const SizedBox(height: 20),
            ],
            // Calls or declares Input with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Input(
              // Continues the surrounding declaration or expression near Input(. This value or
              // token is interpreted with the adjacent lines.
              _price,
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Harga (Rp)',
              // Passes or defines number with true. The receiving widget, build tool or
              // configuration reader uses that setting.
              number: true,
              // validator decides which input is rejected in the form; PHP still validates the
              // submitted value.
              validator: positiveNumber,
            ),
            // Calls or declares Input with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Input(
              // Continues the surrounding declaration or expression near Input(. This value or
              // token is interpreted with the adjacent lines.
              _stock,
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Stok tersedia',
              // Passes or defines number with true. The receiving widget, build tool or
              // configuration reader uses that setting.
              number: true,
              // validator decides which input is rejected in the form; PHP still validates the
              // submitted value.
              validator: (value) {
                // Initializes stock from int.tryParse(value ?? ''). Changing that initial value
                // changes what later reads and calculations receive.
                final stock = int.tryParse(value ?? '');
                // Exits this function or callback with stock == null || stock < (widget.request
                // == null ? 0 : 1). Its caller uses this return value or depends on the early
                // exit.
                return stock == null || stock < (widget.request == null ? 0 : 1)
                    // Continues the surrounding expression with this member, branch, condition or
                    // spread. Read the line with the preceding expression before changing it.
                    ? 'Masukkan stok yang valid'
                    // Continues the surrounding expression with this member, branch, condition or
                    // spread. Read the line with the preceding expression before changing it.
                    : null;
              },
            ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const Text('Kategori (boleh lebih dari satu)'),
            // Continues the surrounding declaration or expression near const Text('Kategori
            // (boleh lebih dari satu)'),. This value or token is interpreted with the adjacent
            // lines.
            const SizedBox(height: 12),
            // Calls or declares Wrap with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Wrap(
              // spacing sets the gap between items; increasing it fits fewer items in a row.
              spacing: 8,
              // Passes or defines runSpacing with 8. The receiving widget, build tool or
              // configuration reader uses that setting.
              runSpacing: 8,
              // Passes or defines children with records(data). The receiving widget, build tool
              // or configuration reader uses that setting.
              children: records(data)
                  // Calls or declares .map with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  .map(
                    // Continues the surrounding declaration or expression near .map(. This value
                    // or token is interpreted with the adjacent lines.
                    (category) => FilterChip(
                      // Passes or defines label with Text(category.string('name')). The receiving
                      // widget, build tool or configuration reader uses that setting.
                      label: Text(category.string('name')),
                      // Passes or defines selected with
                      // _categories.contains(category.number('id')). The receiving widget, build
                      // tool or configuration reader uses that setting.
                      selected: _categories.contains(category.number('id')),
                      // Passes or defines onSelected with _busy. The receiving widget, build tool
                      // or configuration reader uses that setting.
                      onSelected: _busy
                          // Continues the surrounding expression with this member, branch,
                          // condition or spread. Read the line with the preceding expression
                          // before changing it.
                          ? null
                          // Continues the surrounding expression with this member, branch,
                          // condition or spread. Read the line with the preceding expression
                          // before changing it.
                          : (selected) => setState(() {
                              // Continues the surrounding declaration or expression near :
                              // (selected) => setState(() {. This value or token is interpreted
                              // with the adjacent lines.
                              selected
                                  // Continues the surrounding expression with this member,
                                  // branch, condition or spread. Read the line with the preceding
                                  // expression before changing it.
                                  ? _categories.add(category.number('id'))
                                  // Continues the surrounding expression with this member,
                                  // branch, condition or spread. Read the line with the preceding
                                  // expression before changing it.
                                  : _categories.remove(category.number('id'));
                            }),
                    ),
                  )
                  // Calls or declares .toList with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  .toList(),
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
              // Passes or defines label with widget.request == null. The receiving widget, build
              // tool or configuration reader uses that setting.
              label: widget.request == null
                  // Continues the surrounding expression with this member, branch, condition or
                  // spread. Read the line with the preceding expression before changing it.
                  ? 'Simpan barang'
                  // Continues the surrounding expression with this member, branch, condition or
                  // spread. Read the line with the preceding expression before changing it.
                  : 'Setujui & tayangkan di katalog',
            ),
          ],
        ),
      ),
    ),
  );
}

// Sends a buyer request associated with the selected trip.
class RequestEditor extends StatefulWidget {
  // Continues the surrounding declaration or expression near class RequestEditor extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const RequestEditor({super.key, required this.session, required this.tripId});
  // Continues the surrounding declaration or expression near const RequestEditor({super.key,
  // required this.session, required this.tripId});. This value or token is interpreted with the
  // adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final int tripId;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<RequestEditor> createState() => _RequestEditorState();
}

// Declares _RequestEditorState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _RequestEditorState extends State<RequestEditor> {
  // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later
  // reads and calculations receive.
  final _form = GlobalKey<FormState>();
  // Initializes _name from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _name = TextEditingController();
  // Initializes _description from TextEditingController(). Changing that initial value changes
  // what later reads and calculations receive.
  final _description = TextEditingController();
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _name.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _description.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(title: const Text('Request barang')). The receiving
    // widget, build tool or configuration reader uses that setting.
    appBar: AppBar(title: const Text('Request barang')),
    // Passes or defines body with Form(. The receiving widget, build tool or configuration reader
    // uses that setting.
    body: Form(
      // key identifies the widget or operation for its caller; changing it can reset widget state
      // or break a retry.
      key: _form,
      // Passes or defines child with PageBody(. The receiving widget, build tool or configuration
      // reader uses that setting.
      child: PageBody(
        // Passes or defines children with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        children: [
          // Calls or declares Input with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Input(_name, 'Nama barang'),
          // Calls or declares Input with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Input(
            // Continues the surrounding declaration or expression near Input(. This value or
            // token is interpreted with the adjacent lines.
            _description,
            // Supplies this literal string to the surrounding expression. Changing it can alter
            // displayed text, a URL, or a key read by another component.
            'Detail barang, varian, dan jumlah yang diinginkan',
            // Passes or defines lines with 5. The receiving widget, build tool or configuration
            // reader uses that setting.
            lines: 5,
          ),
          // Calls or declares SubmitButton with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          SubmitButton(
            // Passes or defines busy with _busy. The receiving widget, build tool or
            // configuration reader uses that setting.
            busy: _busy,
            // Passes or defines label with 'Kirim request'. The receiving widget, build tool or
            // configuration reader uses that setting.
            label: 'Kirim request',
            // onPressed runs when the button is pressed; null disables the button where the
            // widget supports that.
            onPressed: () async {
              // Runs the following branch when !_form.currentState!.validate() is satisfied.
              // Changing the test changes when this path runs.
              if (!_form.currentState!.validate()) return;
              // Runs the named operation before proceeding or schedules a widget update. Removing
              // the await or notification can leave the UI out of sync.
              setState(() => _busy = true);
              // Initializes ok from await perform(context, () async {. Changing that initial
              // value changes what later reads and calculations receive.
              final ok = await perform(context, () async {
                // Runs the named operation before proceeding or schedules a widget update.
                // Removing the await or notification can leave the UI out of sync.
                await widget.session.request('request', {
                  // Sets the trip_id object or request field to widget.tripId. A renamed wire key
                  // must match the code that reads it.
                  'trip_id': widget.tripId,
                  // Sets the name object or request field to _name.text. A renamed wire key must
                  // match the code that reads it.
                  'name': _name.text,
                  // Sets the description object or request field to _description.text. A renamed
                  // wire key must match the code that reads it.
                  'description': _description.text,
                });
              });
              // Checks whether the widget/context still exists after asynchronous work. Removing
              // the guard risks updating a disposed screen.
              if (mounted && context.mounted) {
                // Runs the named operation before proceeding or schedules a widget update.
                // Removing the await or notification can leave the UI out of sync.
                setState(() => _busy = false);
                // Runs the following branch when ok) Navigator.pop(context, true is satisfied.
                // Changing the test changes when this path runs.
                if (ok) Navigator.pop(context, true);
              }
            },
          ),
        ],
      ),
    ),
  );
}

// Collects a selfie and device location for a seller check-in.
class CheckinEditor extends StatefulWidget {
  // Continues the surrounding declaration or expression near class CheckinEditor extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const CheckinEditor({super.key, required this.session, required this.tripId});
  // Continues the surrounding declaration or expression near const CheckinEditor({super.key,
  // required this.session, required this.tripId});. This value or token is interpreted with the
  // adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final int tripId;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<CheckinEditor> createState() => _CheckinEditorState();
}

// Declares _CheckinEditorState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _CheckinEditorState extends State<CheckinEditor> {
  // Initializes _note from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _note = TextEditingController();
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  // Continues the surrounding declaration or expression near bool _busy = false;. This value or
  // token is interpreted with the adjacent lines.
  Future<void> _submit() async {
    // Runs the following branch when _note.text.trim().isEmpty is satisfied. Changing the test
    // changes when this path runs.
    if (_note.text.trim().isEmpty) {
      // Calls or declares showMessage with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      showMessage(context, 'Isi nama toko atau catatan lokasi.');
      // Exits this function or callback with no value. Its caller uses this return value or
      // depends on the early exit.
      return;
    }
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    setState(() => _busy = true);
    // Initializes ok from await perform(context, () async {. Changing that initial value changes
    // what later reads and calculations receive.
    final ok = await perform(context, () async {
      // Runs the following branch when !await Geolocator.isLocationServiceEnabled() is satisfied.
      // Changing the test changes when this path runs.
      if (!await Geolocator.isLocationServiceEnabled()) {
        // Stops the current operation and reports this error to the caller. Changing the
        // condition or status changes which failures the UI sees.
        throw const ApiException('Aktifkan layanan lokasi perangkat.');
      }
      // Checks OS location permission before requesting a position.
      var permission = await Geolocator.checkPermission();
      // Runs the following branch when permission == LocationPermission.denied is satisfied.
      // Changing the test changes when this path runs.
      if (permission == LocationPermission.denied) {
        // Prompts for permission if needed. The user can still refuse.
        permission = await Geolocator.requestPermission();
      }
      // Stop before requesting GPS if access is blocked. Permanently denied permission requires OS settings.
      if (permission == LocationPermission.denied ||
          // Updates permission using = LocationPermission.deniedForever) {. Later reads see this
          // changed value.
          permission == LocationPermission.deniedForever) {
        // Stops the current operation and reports this error to the caller. Changing the
        // condition or status changes which failures the UI sees.
        throw const ApiException(
          // Supplies this literal string to the surrounding expression. Changing it can alter
          // displayed text, a URL, or a key read by another component.
          'Izin lokasi diperlukan. Aktifkan di pengaturan perangkat/browser.',
        );
      }
      // Avoid updating or navigating from a screen that was closed while waiting for an async result.
      if (!mounted || !context.mounted) return;
      // Initializes photo from await pickAndUpload(context, widget.session, selfie: true).
      // Changing that initial value changes what later reads and calculations receive.
      final photo = await pickAndUpload(context, widget.session, selfie: true);
      // Runs the following branch when photo == null is satisfied. Changing the test changes when
      // this path runs.
      if (photo == null) {
        // Stops the current operation and reports this error to the caller. Changing the
        // condition or status changes which failures the UI sees.
        throw const ApiException('Check-in dibatalkan. Selfie diperlukan.');
      }
      // Initializes position from await Geolocator.getCurrentPosition(. Changing that initial
      // value changes what later reads and calculations receive.
      final position = await Geolocator.getCurrentPosition(
        // Passes or defines locationSettings with const LocationSettings(. The receiving widget,
        // build tool or configuration reader uses that setting.
        locationSettings: const LocationSettings(
          // Requests higher precision. Lower precision can be faster but reduces map accuracy.
          accuracy: LocationAccuracy.high,
          // Limits how long to wait for a position. Shorter limits may fail indoors.
          timeLimit: Duration(seconds: 25),
        ),
      );
      // Runs the following branch when position.isMocked is satisfied. Changing the test changes
      // when this path runs.
      if (position.isMocked) {
        // Stops the current operation and reports this error to the caller. Changing the
        // condition or status changes which failures the UI sees.
        throw const ApiException('Gunakan lokasi GPS perangkat yang asli.');
      }
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      await widget.session.request('checkin', {
        // Sets the trip_id object or request field to widget.tripId. A renamed wire key must
        // match the code that reads it.
        'trip_id': widget.tripId,
        // Sets the note object or request field to _note.text. A renamed wire key must match the
        // code that reads it.
        'note': _note.text,
        // Sets the photo object or request field to photo. A renamed wire key must match the code
        // that reads it.
        'photo': photo,
        // latitude sets north/south position in degrees; values outside ±90 are invalid.
        'latitude': position.latitude,
        // longitude sets east/west position in degrees; values outside ±180 are invalid.
        'longitude': position.longitude,
        // Send estimated GPS error alongside the coordinates for the history display.
        'accuracy': position.accuracy,
      });
    });
    // Checks whether the widget/context still exists after asynchronous work. Removing the guard
    // risks updating a disposed screen.
    if (mounted && context.mounted) {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      setState(() => _busy = false);
      // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the
      // test changes when this path runs.
      if (ok) Navigator.pop(context, true);
    }
  }

  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _note.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(title: const Text('Check-in lokasi')). The receiving
    // widget, build tool or configuration reader uses that setting.
    appBar: AppBar(title: const Text('Check-in lokasi')),
    // Passes or defines body with PageBody(. The receiving widget, build tool or configuration
    // reader uses that setting.
    body: PageBody(
      // Passes or defines children with [. The receiving widget, build tool or configuration
      // reader uses that setting.
      children: [
        // Continues the surrounding declaration or expression near children: [. This value or
        // token is interpreted with the adjacent lines.
        const Icon(Icons.my_location, size: 64, color: teal),
        // Continues the surrounding declaration or expression near const Icon(Icons.my_location,
        // size: 64, color: teal),. This value or token is interpreted with the adjacent lines.
        const SizedBox(height: 24),
        // Continues the surrounding declaration or expression near const SizedBox(height: 24),.
        // This value or token is interpreted with the adjacent lines.
        const Text(
          // Supplies this literal string to the surrounding expression. Changing it can alter
          // displayed text, a URL, or a key read by another component.
          'Ambil selfie di lokasi toko. Posisi GPS saat ini akan disimpan bersama foto dan waktu check-in.',
        ),
        // Continues the surrounding declaration or expression near ),. This value or token is
        // interpreted with the adjacent lines.
        const SizedBox(height: 24),
        // Calls or declares Input with the shown arguments. Different inputs can change its
        // result, selection or side effects.
        Input(_note, 'Nama toko / catatan lokasi'),
        // Calls or declares SubmitButton with the shown arguments. Different inputs can change
        // its result, selection or side effects.
        SubmitButton(
          // Passes or defines busy with _busy. The receiving widget, build tool or configuration
          // reader uses that setting.
          busy: _busy,
          // onPressed runs when the button is pressed; null disables the button where the widget
          // supports that.
          onPressed: _submit,
          // Passes or defines label with 'Ambil selfie & check-in'. The receiving widget, build
          // tool or configuration reader uses that setting.
          label: 'Ambil selfie & check-in',
        ),
      ],
    ),
  );
}

// Displays saved trip check-ins on a map and in a list.
class TrackingScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class TrackingScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const TrackingScreen({
    // Continues the surrounding declaration or expression near const TrackingScreen({. This value
    // or token is interpreted with the adjacent lines.
    super.key,
    // Loads or exposes d this.session, for this file. Moving the dependency requires updating
    // this reference.
    required this.session,
    // Loads or exposes d this.tripId, for this file. Moving the dependency requires updating this
    // reference.
    required this.tripId,
  });
  // Continues the surrounding declaration or expression near });. This value or token is
  // interpreted with the adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final int tripId;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<TrackingScreen> createState() => _TrackingScreenState();
}

// Declares _TrackingScreenState and its members. Changing its base type or interface changes
// which members and lifecycle methods its callers can use.
class _TrackingScreenState extends State<TrackingScreen> {
  // Continues the surrounding declaration or expression near class _TrackingScreenState extends
  // State<TrackingScreen> {. This value or token is interpreted with the adjacent lines.
  Timer? _timer;
  // Continues the surrounding declaration or expression near Timer? _timer;. This value or token
  // is interpreted with the adjacent lines.
  Json? _trip;
  // Continues the surrounding declaration or expression near Json? _trip;. This value or token is
  // interpreted with the adjacent lines.
  String? _error;
  // Initializes _loading from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _loading = false;
  // Initializes _map from MapController(). Changing that initial value changes what later reads
  // and calculations receive.
  final _map = MapController();
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  void initState() {
    // Calls or declares super.initState with the shown arguments. Different inputs can change its
    // result, selection or side effects.
    super.initState();
    // Calls or declares _refresh with the shown arguments. Different inputs can change its
    // result, selection or side effects.
    _refresh();
    // Refreshes every 15 seconds. Shorter intervals add API traffic. Disposing the timer stops polling.
    _timer = Timer.periodic(const Duration(seconds: 15), (_) => _refresh());
  }

  // Loads fresh check-ins and updates UI if the screen is still mounted.
  Future<void> _refresh() async {
    // Runs the following branch when _loading is satisfied. Changing the test changes when this
    // path runs.
    if (_loading) return;
    // Updates _loading using true. Later reads see this changed value.
    _loading = true;
    // Continues the surrounding declaration or expression near _loading = true;. This value or
    // token is interpreted with the adjacent lines.
    try {
      // Initializes result from the expression below. Changing that initial value changes what
      // later reads and calculations receive.
      final result =
          // Runs the named operation before proceeding or schedules a widget update. Removing the
          // await or notification can leave the UI out of sync.
          await widget.session.request('trip', {'id': widget.tripId}) as Json;
      // Checks whether the widget/context still exists after asynchronous work. Removing the
      // guard risks updating a disposed screen.
      if (mounted && context.mounted) {
        // Runs the named operation before proceeding or schedules a widget update. Removing the
        // await or notification can leave the UI out of sync.
        setState(() {
          // Updates _trip using result. Later reads see this changed value.
          _trip = result;
          // Updates _error using null. Later reads see this changed value.
          _error = null;
        });
      }
    // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
    // what happens after a failed or skipped operation.
    } catch (error) {
      // Checks whether the widget/context still exists after asynchronous work. Removing the
      // guard risks updating a disposed screen.
      if (mounted) setState(() => _error = '$error');
    // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes
    // what happens after a failed or skipped operation.
    } finally {
      // Updates _loading using false. Later reads see this changed value.
      _loading = false;
    }
  }

  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _timer?.cancel();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _map.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) {
    // Initializes checkins from _trip?.rows('checkins') ?? []. Changing that initial value
    // changes what later reads and calculations receive.
    final checkins = _trip?.rows('checkins') ?? [];
    // Initializes latest from checkins.isEmpty. Changing that initial value changes what later
    // reads and calculations receive.
    final latest = checkins.isEmpty
        // Continues the surrounding expression with this member, branch, condition or spread.
        // Read the line with the preceding expression before changing it.
        ? const LatLng(-7.2575, 112.7521)
        // Continues the surrounding expression with this member, branch, condition or spread.
        // Read the line with the preceding expression before changing it.
        : LatLng(
            // Calls or declares checkins.first.decimal with the shown arguments. Different inputs
            // can change its result, selection or side effects.
            checkins.first.decimal('latitude'),
            // Calls or declares checkins.first.decimal with the shown arguments. Different inputs
            // can change its result, selection or side effects.
            checkins.first.decimal('longitude'),
          );
    // Exits this function or callback with Scaffold(. Its caller uses this return value or
    // depends on the early exit.
    return Scaffold(
      // Passes or defines appBar with AppBar(. The receiving widget, build tool or configuration
      // reader uses that setting.
      appBar: AppBar(
        // Passes or defines title with const Text('Lacak trip'). The receiving widget, build tool
        // or configuration reader uses that setting.
        title: const Text('Lacak trip'),
        // Passes or defines actions with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        actions: [
          // Calls or declares IconButton with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          IconButton(
            // Passes or defines tooltip with 'Perbarui lokasi'. The receiving widget, build tool
            // or configuration reader uses that setting.
            tooltip: 'Perbarui lokasi',
            // onPressed runs when the button is pressed; null disables the button where the
            // widget supports that.
            onPressed: _refresh,
            // Passes or defines icon with const Icon(Icons.refresh). The receiving widget, build
            // tool or configuration reader uses that setting.
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      // Passes or defines body with _trip == null && _error == null. The receiving widget, build
      // tool or configuration reader uses that setting.
      body: _trip == null && _error == null
          // Continues the surrounding expression with this member, branch, condition or spread.
          // Read the line with the preceding expression before changing it.
          ? const Center(child: CircularProgressIndicator())
          // Continues the surrounding expression with this member, branch, condition or spread.
          // Read the line with the preceding expression before changing it.
          : PageBody(
              // Passes or defines children with [. The receiving widget, build tool or
              // configuration reader uses that setting.
              children: [
                // Runs the following branch when _error != null is satisfied. Changing the test
                // changes when this path runs.
                if (_error != null)
                  // Calls or declares Padding with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  Padding(
                    // padding sets space inside the widget boundary; increasing it reduces the
                    // room available for content.
                    padding: const EdgeInsets.only(bottom: 16),
                    // Passes or defines child with Text(. The receiving widget, build tool or
                    // configuration reader uses that setting.
                    child: Text(
                      // Continues the surrounding declaration or expression near child: Text(.
                      // This value or token is interpreted with the adjacent lines.
                      _error!,
                      // Passes or defines style with TextStyle(. The receiving widget, build tool
                      // or configuration reader uses that setting.
                      style: TextStyle(
                        // color sets the foreground or fill color for this element; choose enough
                        // contrast.
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                // Runs the following branch when _trip != null is satisfied. Changing the test
                // changes when this path runs.
                if (_trip != null)
                  // Calls or declares Text with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  Text(
                    // Continues the surrounding declaration or expression near Text(. This value
                    // or token is interpreted with the adjacent lines.
                    _trip!.string('name'),
                    // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The
                    // receiving widget, build tool or configuration reader uses that setting.
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                // Continues the surrounding declaration or expression near ),. This value or
                // token is interpreted with the adjacent lines.
                const SizedBox(height: 12),
                // Continues the surrounding declaration or expression near const SizedBox(height:
                // 12),. This value or token is interpreted with the adjacent lines.
                const Text(
                  // Supplies this literal string to the surrounding expression. Changing it can
                  // alter displayed text, a URL, or a key read by another component.
                  'Riwayat check-in diperbarui otomatis setiap 15 detik.',
                ),
                // Continues the surrounding declaration or expression near ),. This value or
                // token is interpreted with the adjacent lines.
                const SizedBox(height: 16),
                // Calls or declares SizedBox with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                SizedBox(
                  // height sets vertical size in logical pixels; increasing it takes more room.
                  height: 360,
                  // Passes or defines child with ClipRRect(. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  child: ClipRRect(
                    // Passes or defines borderRadius with BorderRadius.circular(20). The
                    // receiving widget, build tool or configuration reader uses that setting.
                    borderRadius: BorderRadius.circular(20),
                    // Passes or defines child with FlutterMap(. The receiving widget, build tool
                    // or configuration reader uses that setting.
                    child: FlutterMap(
                      // Passes or defines mapController with _map. The receiving widget, build
                      // tool or configuration reader uses that setting.
                      mapController: _map,
                      // Passes or defines options with MapOptions(. The receiving widget, build
                      // tool or configuration reader uses that setting.
                      options: MapOptions(
                        // Passes or defines initialCenter with latest. The receiving widget,
                        // build tool or configuration reader uses that setting.
                        initialCenter: latest,
                        // Starts farther out for an empty history and closer to an existing point. Higher numbers zoom farther in.
                        initialZoom: checkins.isEmpty ? 5 : 14,
                      ),
                      // Passes or defines children with [. The receiving widget, build tool or
                      // configuration reader uses that setting.
                      children: [
                        // Calls or declares TileLayer with the shown arguments. Different inputs
                        // can change its result, selection or side effects.
                        TileLayer(
                          // Passes or defines urlTemplate with the nested values below. The
                          // receiving widget, build tool or configuration reader uses that
                          // setting.
                          urlTemplate:
                              // Sets the https object or request field to
                              // //tile.openstreetmap.org/{z}/{x}/{y}.png'. A renamed wire key
                              // must match the code that reads it.
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          // Passes or defines userAgentPackageName with 'id.ac.ubaya.jastipgo'.
                          // The receiving widget, build tool or configuration reader uses that
                          // setting.
                          userAgentPackageName: 'id.ac.ubaya.jastipgo',
                        ),
                        // Calls or declares PolylineLayer with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        PolylineLayer(
                          // Passes or defines polylines with [. The receiving widget, build tool
                          // or configuration reader uses that setting.
                          polylines: [
                            // Calls or declares Polyline with the shown arguments. Different
                            // inputs can change its result, selection or side effects.
                            Polyline(
                              // Passes or defines points with checkins.reversed. The receiving
                              // widget, build tool or configuration reader uses that setting.
                              points: checkins.reversed
                                  // Calls or declares .map with the shown arguments. Different
                                  // inputs can change its result, selection or side effects.
                                  .map(
                                    // Continues the surrounding declaration or expression near
                                    // .map(. This value or token is interpreted with the adjacent
                                    // lines.
                                    (p) => LatLng(
                                      // Calls or declares p.decimal with the shown arguments.
                                      // Different inputs can change its result, selection or side
                                      // effects.
                                      p.decimal('latitude'),
                                      // Calls or declares p.decimal with the shown arguments.
                                      // Different inputs can change its result, selection or side
                                      // effects.
                                      p.decimal('longitude'),
                                    ),
                                  )
                                  // Calls or declares .toList with the shown arguments. Different
                                  // inputs can change its result, selection or side effects.
                                  .toList(),
                              // color sets the foreground or fill color for this element; choose
                              // enough contrast.
                              color: teal,
                              // Passes or defines strokeWidth with 4. The receiving widget, build
                              // tool or configuration reader uses that setting.
                              strokeWidth: 4,
                            ),
                          ],
                        ),
                        // Calls or declares MarkerLayer with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        MarkerLayer(
                          // Passes or defines markers with checkins. The receiving widget, build
                          // tool or configuration reader uses that setting.
                          markers: checkins
                              // Calls or declares .map with the shown arguments. Different inputs
                              // can change its result, selection or side effects.
                              .map(
                                // Continues the surrounding declaration or expression near .map(.
                                // This value or token is interpreted with the adjacent lines.
                                (point) => Marker(
                                  // Passes or defines point with LatLng(. The receiving widget,
                                  // build tool or configuration reader uses that setting.
                                  point: LatLng(
                                    // Calls or declares point.decimal with the shown arguments.
                                    // Different inputs can change its result, selection or side
                                    // effects.
                                    point.decimal('latitude'),
                                    // Calls or declares point.decimal with the shown arguments.
                                    // Different inputs can change its result, selection or side
                                    // effects.
                                    point.decimal('longitude'),
                                  ),
                                  // width sets horizontal size in logical pixels; increasing it
                                  // can cause overflow on narrow screens.
                                  width: 44,
                                  // height sets vertical size in logical pixels; increasing it
                                  // takes more room.
                                  height: 44,
                                  // Passes or defines child with Tooltip(. The receiving widget,
                                  // build tool or configuration reader uses that setting.
                                  child: Tooltip(
                                    // Passes or defines message with the nested values below. The
                                    // receiving widget, build tool or configuration reader uses
                                    // that setting.
                                    message:
                                        // Supplies this literal string to the surrounding
                                        // expression. Changing it can alter displayed text, a
                                        // URL, or a key read by another component.
                                        '${point.string('note')} · ${point.string('created_at')}',
                                    // Passes or defines child with const Icon(. The receiving
                                    // widget, build tool or configuration reader uses that
                                    // setting.
                                    child: const Icon(
                                      // Continues the surrounding declaration or expression near
                                      // child: const Icon(. This value or token is interpreted
                                      // with the adjacent lines.
                                      Icons.location_on,
                                      // color sets the foreground or fill color for this element;
                                      // choose enough contrast.
                                      color: orange,
                                      // Passes or defines size with 42. The receiving widget,
                                      // build tool or configuration reader uses that setting.
                                      size: 42,
                                    ),
                                  ),
                                ),
                              )
                              // Calls or declares .toList with the shown arguments. Different
                              // inputs can change its result, selection or side effects.
                              .toList(),
                        ),
                        // Continues the surrounding declaration or expression near ),. This value
                        // or token is interpreted with the adjacent lines.
                        const SimpleAttributionWidget(
                          // Passes or defines source with Text('OpenStreetMap contributors'). The
                          // receiving widget, build tool or configuration reader uses that
                          // setting.
                          source: Text('OpenStreetMap contributors'),
                        ),
                      ],
                    ),
                  ),
                ),
                // Runs the following branch when checkins.isNotEmpty is satisfied. Changing the
                // test changes when this path runs.
                if (checkins.isNotEmpty)
                  // Calls or declares TextButton.icon with the shown arguments. Different inputs
                  // can change its result, selection or side effects.
                  TextButton.icon(
                    // onPressed runs when the button is pressed; null disables the button where
                    // the widget supports that.
                    onPressed: () => _map.move(latest, 15),
                    // Passes or defines icon with const Icon(Icons.center_focus_strong). The
                    // receiving widget, build tool or configuration reader uses that setting.
                    icon: const Icon(Icons.center_focus_strong),
                    // Passes or defines label with const Text('Ke lokasi terbaru'). The receiving
                    // widget, build tool or configuration reader uses that setting.
                    label: const Text('Ke lokasi terbaru'),
                  ),
                // Runs the following branch when checkins.isEmpty is satisfied. Changing the test
                // changes when this path runs.
                if (checkins.isEmpty)
                  // Continues the surrounding declaration or expression near if
                  // (checkins.isEmpty). This value or token is interpreted with the adjacent
                  // lines.
                  const EmptyState('Belum ada check-in lokasi.'),
                // Calls or declares ...checkins.map with the shown arguments. Different inputs
                // can change its result, selection or side effects.
                ...checkins.map(
                  // Continues the surrounding declaration or expression near ...checkins.map(.
                  // This value or token is interpreted with the adjacent lines.
                  (point) => Card(
                    // Passes or defines child with Padding(. The receiving widget, build tool or
                    // configuration reader uses that setting.
                    child: Padding(
                      // padding sets space inside the widget boundary; increasing it reduces the
                      // room available for content.
                      padding: const EdgeInsets.all(16),
                      // Passes or defines child with Column(. The receiving widget, build tool or
                      // configuration reader uses that setting.
                      child: Column(
                        // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The
                        // receiving widget, build tool or configuration reader uses that setting.
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // Passes or defines children with [. The receiving widget, build tool or
                        // configuration reader uses that setting.
                        children: [
                          // Calls or declares Text with the shown arguments. Different inputs can
                          // change its result, selection or side effects.
                          Text(
                            // Calls or declares point.string with the shown arguments. Different
                            // inputs can change its result, selection or side effects.
                            point.string('note'),
                            // Passes or defines style with const TextStyle(fontWeight:
                            // FontWeight.w700). The receiving widget, build tool or configuration
                            // reader uses that setting.
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          // Calls or declares Text with the shown arguments. Different inputs can
                          // change its result, selection or side effects.
                          Text(point.string('created_at')),
                          // Calls or declares Text with the shown arguments. Different inputs can
                          // change its result, selection or side effects.
                          Text(
                            // Supplies this literal string to the surrounding expression.
                            // Changing it can alter displayed text, a URL, or a key read by
                            // another component.
                            '${point.decimal('latitude').toStringAsFixed(5)}, ${point.decimal('longitude').toStringAsFixed(5)} · ±${point.decimal('accuracy').round()} m',
                          ),
                          // Continues the surrounding declaration or expression near ),. This
                          // value or token is interpreted with the adjacent lines.
                          const SizedBox(height: 12),
                          // Calls or declares Photo with the shown arguments. Different inputs
                          // can change its result, selection or side effects.
                          Photo(
                            // Calls or declares widget.session.photo with the shown arguments.
                            // Different inputs can change its result, selection or side effects.
                            widget.session.photo(point.string('photo')),
                            // height sets vertical size in logical pixels; increasing it takes
                            // more room.
                            height: 200,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
