// Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires
// updating this reference.
import 'package:flutter/material.dart';

// Loads or exposes data.dart for this file. Moving the dependency requires updating this
// reference.
import 'data.dart';
// Loads or exposes widgets.dart for this file. Moving the dependency requires updating this
// reference.
import 'widgets.dart';
// Loads or exposes trips.dart for this file. Moving the dependency requires updating this
// reference.
import 'trips.dart';

// Shows the buyer cart and starts checkout.
class CartScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class CartScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const CartScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const CartScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<CartScreen> createState() => _CartScreenState();
}

// Declares _CartScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _CartScreenState extends State<CartScreen> {
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  // Keeps one retry key for checkout; changing it on every tap can turn a retry into a new operation.
  String _checkoutKey = operationKey();
  // Sends a new quantity to the backend. Zero removes the item; stock checks still run server-side.
  Future<void> _quantity(Json item, int quantity, VoidCallback reload) async {
    // Runs the named operation before proceeding or schedules a widget update. Removing the await
    // or notification can leave the UI out of sync.
    setState(() => _busy = true);
    // Runs the following branch when await perform(context, ( is satisfied. Changing the test
    // changes when this path runs.
    if (await perform(context, () async {
      // Runs the named operation before proceeding or schedules a widget update. Removing the
      // await or notification can leave the UI out of sync.
      await widget.session.request('cart_set', {
        // Sets the product_id object or request field to item.number('id'). A renamed wire key
        // must match the code that reads it.
        'product_id': item.number('id'),
        // quantity sets the number of units; zero removes a cart item and checkout rejects
        // shortages.
        'quantity': quantity,
      });
    // Continues the surrounding declaration or expression near });. This value or token is
    // interpreted with the adjacent lines.
    })) {
      // Updates _checkoutKey using operationKey(). Later reads see this changed value.
      _checkoutKey = operationKey();
      // Calls or declares reload with the shown arguments. Different inputs can change its
      // result, selection or side effects.
      reload();
    }
    // Checks whether the widget/context still exists after asynchronous work. Removing the guard
    // risks updating a disposed screen.
    if (mounted) setState(() => _busy = false);
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(title: const Text('Keranjang')). The receiving widget,
    // build tool or configuration reader uses that setting.
    appBar: AppBar(title: const Text('Keranjang')),
    // Passes or defines body with DataView(. The receiving widget, build tool or configuration
    // reader uses that setting.
    body: DataView(
      // Passes or defines load with () => widget.session.request('cart'). The receiving widget,
      // build tool or configuration reader uses that setting.
      load: () => widget.session.request('cart'),
      // Passes or defines builder with (data, reload) {. The receiving widget, build tool or
      // configuration reader uses that setting.
      builder: (data, reload) {
        // Initializes items from records(data). Changing that initial value changes what later
        // reads and calculations receive.
        final items = records(data);
        // Initializes total from items.fold<int>(. Changing that initial value changes what later
        // reads and calculations receive.
        final total = items.fold<int>(
          // Continues the surrounding declaration or expression near final total =
          // items.fold<int>(. This value or token is interpreted with the adjacent lines.
          0,
          // Continues the surrounding declaration or expression near 0,. This value or token is
          // interpreted with the adjacent lines.
          (sum, item) => sum + item.number('price') * item.number('quantity'),
        );
        // Exits this function or callback with PageBody(. Its caller uses this return value or
        // depends on the early exit.
        return PageBody(
          // Passes or defines children with [. The receiving widget, build tool or configuration
          // reader uses that setting.
          children: [
            // Runs the following branch when items.isEmpty is satisfied. Changing the test
            // changes when this path runs.
            if (items.isEmpty)
              // Continues the surrounding declaration or expression near if (items.isEmpty). This
              // value or token is interpreted with the adjacent lines.
              const EmptyState(
                // Supplies this literal string to the surrounding expression. Changing it can
                // alter displayed text, a URL, or a key read by another component.
                'Keranjang masih kosong.',
                // Passes or defines icon with Icons.shopping_bag_outlined. The receiving widget,
                // build tool or configuration reader uses that setting.
                icon: Icons.shopping_bag_outlined,
              ),
            // Calls or declares ...items.map with the shown arguments. Different inputs can
            // change its result, selection or side effects.
            ...items.map(
              // Continues the surrounding declaration or expression near ...items.map(. This
              // value or token is interpreted with the adjacent lines.
              (item) => Card(
                // Passes or defines child with Padding(. The receiving widget, build tool or
                // configuration reader uses that setting.
                child: Padding(
                  // padding sets space inside the widget boundary; increasing it reduces the room
                  // available for content.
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
                        // Calls or declares item.string with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        item.string('trip_name'),
                        // Passes or defines style with const TextStyle(color: teal). The
                        // receiving widget, build tool or configuration reader uses that setting.
                        style: const TextStyle(color: teal),
                      ),
                      // Continues the surrounding declaration or expression near ),. This value
                      // or token is interpreted with the adjacent lines.
                      const SizedBox(height: 8),
                      // Calls or declares Text with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      Text(
                        // Calls or declares item.string with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        item.string('name'),
                        // Passes or defines style with Theme.of(context).textTheme.titleLarge.
                        // The receiving widget, build tool or configuration reader uses that
                        // setting.
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      // Calls or declares Text with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      Text(
                        // Supplies this literal string to the surrounding expression. Changing it
                        // can alter displayed text, a URL, or a key read by another component.
                        '${money(item.number('price'))} · Stok ${item.number('stock')}',
                      ),
                      // Calls or declares Row with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      Row(
                        // Passes or defines children with [. The receiving widget, build tool or
                        // configuration reader uses that setting.
                        children: [
                          // Calls or declares IconButton with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          IconButton(
                            // Passes or defines tooltip with 'Kurangi jumlah'. The receiving
                            // widget, build tool or configuration reader uses that setting.
                            tooltip: 'Kurangi jumlah',
                            // onPressed runs when the button is pressed; null disables the button
                            // where the widget supports that.
                            onPressed: _busy
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                ? null
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                : () => _quantity(
                                    // Continues the surrounding declaration or expression near :
                                    // () => _quantity(. This value or token is interpreted with
                                    // the adjacent lines.
                                    item,
                                    // Calls or declares item.number with the shown arguments.
                                    // Different inputs can change its result, selection or side
                                    // effects.
                                    item.number('quantity') - 1,
                                    // Continues the surrounding declaration or expression near
                                    // item.number('quantity') - 1,. This value or token is
                                    // interpreted with the adjacent lines.
                                    reload,
                                  ),
                            // Passes or defines icon with const
                            // Icon(Icons.remove_circle_outline). The receiving widget, build tool
                            // or configuration reader uses that setting.
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          // Calls or declares Text with the shown arguments. Different inputs can
                          // change its result, selection or side effects.
                          Text('${item.number('quantity')}'),
                          // Calls or declares IconButton with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          IconButton(
                            // Passes or defines tooltip with 'Tambah jumlah'. The receiving
                            // widget, build tool or configuration reader uses that setting.
                            tooltip: 'Tambah jumlah',
                            // onPressed runs when the button is pressed; null disables the button
                            // where the widget supports that.
                            onPressed: _busy
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                ? null
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                : () => _quantity(
                                    // Continues the surrounding declaration or expression near :
                                    // () => _quantity(. This value or token is interpreted with
                                    // the adjacent lines.
                                    item,
                                    // Calls or declares item.number with the shown arguments.
                                    // Different inputs can change its result, selection or side
                                    // effects.
                                    item.number('quantity') + 1,
                                    // Continues the surrounding declaration or expression near
                                    // item.number('quantity') + 1,. This value or token is
                                    // interpreted with the adjacent lines.
                                    reload,
                                  ),
                            // Passes or defines icon with const Icon(Icons.add_circle_outline).
                            // The receiving widget, build tool or configuration reader uses that
                            // setting.
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                          // Continues the surrounding declaration or expression near ),. This
                          // value or token is interpreted with the adjacent lines.
                          const Spacer(),
                          // Calls or declares IconButton with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          IconButton(
                            // Passes or defines tooltip with 'Hapus barang'. The receiving
                            // widget, build tool or configuration reader uses that setting.
                            tooltip: 'Hapus barang',
                            // onPressed runs when the button is pressed; null disables the button
                            // where the widget supports that.
                            onPressed: _busy
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                ? null
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                : () => _quantity(item, 0, reload),
                            // Passes or defines icon with const Icon(Icons.delete_outline). The
                            // receiving widget, build tool or configuration reader uses that
                            // setting.
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Runs the following branch when items.isNotEmpty is satisfied. Changing the test
            // changes when this path runs.
            if (items.isNotEmpty) ...[
              // Continues the surrounding declaration or expression near if (items.isNotEmpty)
              // ...[. This value or token is interpreted with the adjacent lines.
              const SizedBox(height: 24),
              // Calls or declares Text with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Text(
                // Supplies this literal string to the surrounding expression. Changing it can
                // alter displayed text, a URL, or a key read by another component.
                'Total ${money(total)}',
                // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The
                // receiving widget, build tool or configuration reader uses that setting.
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              // Continues the surrounding declaration or expression near ),. This value or token
              // is interpreted with the adjacent lines.
              const SizedBox(height: 8),
              // Continues the surrounding declaration or expression near const SizedBox(height:
              // 8),. This value or token is interpreted with the adjacent lines.
              const Text(
                // Supplies this literal string to the surrounding expression. Changing it can
                // alter displayed text, a URL, or a key read by another component.
                'Pembayaran memakai saldo. Dana diterima jastiper setelah kamu mengonfirmasi pesanan selesai.',
              ),
              // Calls or declares SubmitButton with the shown arguments. Different inputs can
              // change its result, selection or side effects.
              SubmitButton(
                // Passes or defines busy with _busy. The receiving widget, build tool or
                // configuration reader uses that setting.
                busy: _busy,
                // Passes or defines label with 'Bayar & checkout'. The receiving widget, build
                // tool or configuration reader uses that setting.
                label: 'Bayar & checkout',
                // onPressed runs when the button is pressed; null disables the button where the
                // widget supports that.
                onPressed: () async {
                  // Runs the following branch when !await confirm( is satisfied. Changing the
                  // test changes when this path runs.
                  if (!await confirm(
                    // Continues the surrounding declaration or expression near if (!await
                    // confirm(. This value or token is interpreted with the adjacent lines.
                    context,
                    // Supplies this literal string to the surrounding expression. Changing it can
                    // alter displayed text, a URL, or a key read by another component.
                    'Bayar pesanan?',
                    // Supplies this literal string to the surrounding expression. Changing it can
                    // alter displayed text, a URL, or a key read by another component.
                    '${money(total)} akan dipotong dari saldo. Harga dan stok diperiksa kembali oleh server.',
                  // Continues the surrounding declaration or expression near '${money(total)}
                  // akan dipotong dari saldo. Harga dan stok diperiksa kembali oleh serv. This
                  // value or token is interpreted with the adjacent lines.
                  )) {
                    // Exits this function or callback with no value. Its caller uses this return
                    // value or depends on the early exit.
                    return;
                  }
                  // Checks whether the widget/context still exists after asynchronous work.
                  // Removing the guard risks updating a disposed screen.
                  if (!mounted || !context.mounted) return;
                  // Runs the named operation before proceeding or schedules a widget update.
                  // Removing the await or notification can leave the UI out of sync.
                  setState(() => _busy = true);
                  // Initializes ok from await perform(context, () async {. Changing that initial
                  // value changes what later reads and calculations receive.
                  final ok = await perform(context, () async {
                    // Runs the named operation before proceeding or schedules a widget update.
                    // Removing the await or notification can leave the UI out of sync.
                    await widget.session.request('checkout', {
                      // operation_key deduplicates retries of the same operation for this
                      // account.
                      'operation_key': _checkoutKey,
                    });
                  });
                  // Checks whether the widget/context still exists after asynchronous work.
                  // Removing the guard risks updating a disposed screen.
                  if (mounted && context.mounted) {
                    // Runs the named operation before proceeding or schedules a widget update.
                    // Removing the await or notification can leave the UI out of sync.
                    setState(() => _busy = false);
                    // Runs the following branch when ok is satisfied. Changing the test changes
                    // when this path runs.
                    if (ok) {
                      // Updates _checkoutKey using operationKey(). Later reads see this changed
                      // value.
                      _checkoutKey = operationKey();
                      // Calls or declares reload with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      reload();
                      // Calls or declares showMessage with the shown arguments. Different inputs
                      // can change its result, selection or side effects.
                      showMessage(
                        // Continues the surrounding declaration or expression near showMessage(.
                        // This value or token is interpreted with the adjacent lines.
                        context,
                        // Supplies this literal string to the surrounding expression. Changing it
                        // can alter displayed text, a URL, or a key read by another component.
                        'Checkout berhasil. Lihat perkembangan di Pesanan.',
                      );
                    }
                  }
                },
              ),
            ],
          ],
        );
      },
    ),
  );
}

// Shows balance and ledger entries and accepts simulated top-ups.
class WalletScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class WalletScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const WalletScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const WalletScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<WalletScreen> createState() => _WalletScreenState();
}

// Declares _WalletScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _WalletScreenState extends State<WalletScreen> {
  // Initializes _amount from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _amount = TextEditingController();
  // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later
  // reads and calculations receive.
  final _form = GlobalKey<FormState>();
  // Keeps the same top-up key during retries so the backend can avoid duplicate credits.
  String _key = operationKey();
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _amount.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => DataView(
    // Passes or defines load with () => widget.session.request('wallet'). The receiving widget,
    // build tool or configuration reader uses that setting.
    load: () => widget.session.request('wallet'),
    // Passes or defines builder with (value, reload) {. The receiving widget, build tool or
    // configuration reader uses that setting.
    builder: (value, reload) {
      // Initializes wallet from value as Json. Changing that initial value changes what later
      // reads and calculations receive.
      final wallet = value as Json;
      // Exits this function or callback with PageBody(. Its caller uses this return value or
      // depends on the early exit.
      return PageBody(
        // Passes or defines children with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        children: [
          // Continues the surrounding declaration or expression near children: [. This value or
          // token is interpreted with the adjacent lines.
          const SizedBox(height: 12),
          // Continues the surrounding declaration or expression near const SizedBox(height: 12),.
          // This value or token is interpreted with the adjacent lines.
          const Text(
            // Supplies this literal string to the surrounding expression. Changing it can alter
            // displayed text, a URL, or a key read by another component.
            'Saldo tersedia',
            // Passes or defines style with TextStyle(fontSize: 16, color: teal). The receiving
            // widget, build tool or configuration reader uses that setting.
            style: TextStyle(fontSize: 16, color: teal),
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 8),
          // Calls or declares Text with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Text(
            // Calls or declares money with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            money(wallet.number('balance')),
            // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The
            // receiving widget, build tool or configuration reader uses that setting.
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 28),
          // Calls or declares Form with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Form(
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
                // Calls or declares Input with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Input(
                  // Continues the surrounding declaration or expression near Input(. This value
                  // or token is interpreted with the adjacent lines.
                  _amount,
                  // Supplies this literal string to the surrounding expression. Changing it can
                  // alter displayed text, a URL, or a key read by another component.
                  'Nominal top-up (Rp1.000–Rp10.000.000)',
                  // Passes or defines number with true. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  number: true,
                  // validator decides which input is rejected in the form; PHP still validates
                  // the submitted value.
                  validator: (value) {
                    // Initializes amount from int.tryParse(value ?? '') ?? 0. Changing that
                    // initial value changes what later reads and calculations receive.
                    final amount = int.tryParse(value ?? '') ?? 0;
                    // Exits this function or callback with amount < 1000 || amount > 10000000.
                    // Its caller uses this return value or depends on the early exit.
                    return amount < 1000 || amount > 10000000
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? 'Nominal Rp1.000 sampai Rp10.000.000'
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : null;
                  },
                ),
                // Calls or declares SubmitButton with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                SubmitButton(
                  // Passes or defines busy with _busy. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  busy: _busy,
                  // Passes or defines label with 'Top-up saldo'. The receiving widget, build tool
                  // or configuration reader uses that setting.
                  label: 'Top-up saldo',
                  // onPressed runs when the button is pressed; null disables the button where the
                  // widget supports that.
                  onPressed: () async {
                    // Runs the following branch when !_form.currentState!.validate() is
                    // satisfied. Changing the test changes when this path runs.
                    if (!_form.currentState!.validate()) return;
                    // Runs the named operation before proceeding or schedules a widget update.
                    // Removing the await or notification can leave the UI out of sync.
                    setState(() => _busy = true);
                    // Initializes ok from await perform(context, () async {. Changing that
                    // initial value changes what later reads and calculations receive.
                    final ok = await perform(context, () async {
                      // Runs the named operation before proceeding or schedules a widget update.
                      // Removing the await or notification can leave the UI out of sync.
                      await widget.session.request('topup', {
                        // Sets the amount object or request field to int.parse(_amount.text). A
                        // renamed wire key must match the code that reads it.
                        'amount': int.parse(_amount.text),
                        // operation_key deduplicates retries of the same operation for this
                        // account.
                        'operation_key': _key,
                      });
                    });
                    // Checks whether the widget/context still exists after asynchronous work.
                    // Removing the guard risks updating a disposed screen.
                    if (mounted && context.mounted) {
                      // Runs the named operation before proceeding or schedules a widget update.
                      // Removing the await or notification can leave the UI out of sync.
                      setState(() => _busy = false);
                      // Runs the following branch when ok is satisfied. Changing the test changes
                      // when this path runs.
                      if (ok) {
                        // Updates _key using operationKey(). Later reads see this changed value.
                        _key = operationKey();
                        // Calls or declares _amount.clear with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        _amount.clear();
                        // Calls or declares reload with the shown arguments. Different inputs can
                        // change its result, selection or side effects.
                        reload();
                        // Calls or declares showMessage with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        showMessage(context, 'Saldo berhasil ditambahkan.');
                      }
                    }
                  },
                ),
              ],
            ),
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const Divider(height: 40),
          // Calls or declares Text with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Text('Riwayat saldo', style: Theme.of(context).textTheme.titleLarge),
          // Runs the following branch when wallet.rows('ledger').isEmpty is satisfied. Changing
          // the test changes when this path runs.
          if (wallet.rows('ledger').isEmpty)
            // Continues the surrounding declaration or expression near if
            // (wallet.rows('ledger').isEmpty). This value or token is interpreted with the
            // adjacent lines.
            const EmptyState(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Belum ada transaksi saldo.',
              // Passes or defines icon with Icons.account_balance_wallet_outlined. The receiving
              // widget, build tool or configuration reader uses that setting.
              icon: Icons.account_balance_wallet_outlined,
            ),
          // Continues the surrounding expression with this member, branch, condition or spread.
          // Read the line with the preceding expression before changing it.
          ...wallet
              // Calls or declares .rows with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              .rows('ledger')
              // Calls or declares .map with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              .map(
                // Continues the surrounding declaration or expression near .map(. This value or
                // token is interpreted with the adjacent lines.
                (entry) => ListTile(
                  // Passes or defines contentPadding with EdgeInsets.zero. The receiving widget,
                  // build tool or configuration reader uses that setting.
                  contentPadding: EdgeInsets.zero,
                  // Passes or defines leading with Icon(. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  leading: Icon(
                    // Calls or declares entry.number with the shown arguments. Different inputs
                    // can change its result, selection or side effects.
                    entry.number('amount') > 0
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? Icons.south_west
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : Icons.north_east,
                    // color sets the foreground or fill color for this element; choose enough
                    // contrast.
                    color: teal,
                  ),
                  // Passes or defines title with Text(entry.string('description')). The receiving
                  // widget, build tool or configuration reader uses that setting.
                  title: Text(entry.string('description')),
                  // Passes or defines subtitle with Text(entry.string('created_at')). The
                  // receiving widget, build tool or configuration reader uses that setting.
                  subtitle: Text(entry.string('created_at')),
                  // Passes or defines trailing with Text(. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  trailing: Text(
                    // Supplies this literal string to the surrounding expression. Changing it can
                    // alter displayed text, a URL, or a key read by another component.
                    '${entry.number('amount') > 0 ? '+' : ''}${money(entry.number('amount'))}',
                    // Passes or defines style with const TextStyle(fontWeight: FontWeight.w700).
                    // The receiving widget, build tool or configuration reader uses that setting.
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
        ],
      );
    },
  );
}

// Shows orders for the current role and exposes the next allowed action.
class OrdersScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class OrdersScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const OrdersScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const OrdersScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<OrdersScreen> createState() => _OrdersScreenState();
}

// Declares _OrdersScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _OrdersScreenState extends State<OrdersScreen> {
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => DataView(
    // Passes or defines load with () => widget.session.request('orders'). The receiving widget,
    // build tool or configuration reader uses that setting.
    load: () => widget.session.request('orders'),
    // Passes or defines builder with (data, reload) {. The receiving widget, build tool or
    // configuration reader uses that setting.
    builder: (data, reload) {
      // Initializes orders from records(data). Changing that initial value changes what later
      // reads and calculations receive.
      final orders = records(data);
      // Exits this function or callback with PageBody(. Its caller uses this return value or
      // depends on the early exit.
      return PageBody(
        // Passes or defines children with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        children: [
          // Calls or declares Text with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Text(
            // Continues the surrounding declaration or expression near Text(. This value or token
            // is interpreted with the adjacent lines.
            widget.session.isSeller ? 'Pesanan masuk' : 'Pesanan saya',
            // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The
            // receiving widget, build tool or configuration reader uses that setting.
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 20),
          // Runs the following branch when orders.isEmpty is satisfied. Changing the test changes
          // when this path runs.
          if (orders.isEmpty)
            // Continues the surrounding declaration or expression near if (orders.isEmpty). This
            // value or token is interpreted with the adjacent lines.
            const EmptyState(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Belum ada pesanan.',
              // Passes or defines icon with Icons.receipt_long_outlined. The receiving widget,
              // build tool or configuration reader uses that setting.
              icon: Icons.receipt_long_outlined,
            ),
          // Calls or declares ...orders.map with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          ...orders.map((order) {
            // Initializes status from order.string('status'). Changing that initial value changes
            // what later reads and calculations receive.
            final status = order.string('status');
            // Initializes next from widget.session.isSeller. Changing that initial value changes
            // what later reads and calculations receive.
            final next = widget.session.isSeller
                // Continues the surrounding expression with this member, branch, condition or
                // spread. Read the line with the preceding expression before changing it.
                ? {'paid': 'purchased', 'purchased': 'delivered'}[status]
                // Continues the surrounding expression with this member, branch, condition or
                // spread. Read the line with the preceding expression before changing it.
                : status == 'delivered'
                // Continues the surrounding expression with this member, branch, condition or
                // spread. Read the line with the preceding expression before changing it.
                ? 'completed'
                // Continues the surrounding expression with this member, branch, condition or
                // spread. Read the line with the preceding expression before changing it.
                : null;
            // Initializes actionLabel from {. Changing that initial value changes what later
            // reads and calculations receive.
            final actionLabel = {
              // Sets the purchased object or request field to 'Tandai sudah dibeli'. A renamed
              // wire key must match the code that reads it.
              'purchased': 'Tandai sudah dibeli',
              // Sets the delivered object or request field to 'Tandai dikirim / diserahkan'. A
              // renamed wire key must match the code that reads it.
              'delivered': 'Tandai dikirim / diserahkan',
              // Sets the completed object or request field to 'Konfirmasi diterima & selesai'. A
              // renamed wire key must match the code that reads it.
              'completed': 'Konfirmasi diterima & selesai',
            // Continues the surrounding declaration or expression near 'completed': 'Konfirmasi
            // diterima & selesai',. This value or token is interpreted with the adjacent lines.
            }[next];
            // Exits this function or callback with Card(. Its caller uses this return value or
            // depends on the early exit.
            return Card(
              // Passes or defines child with Padding(. The receiving widget, build tool or
              // configuration reader uses that setting.
              child: Padding(
                // padding sets space inside the widget boundary; increasing it reduces the room
                // available for content.
                padding: const EdgeInsets.all(20),
                // Passes or defines child with Column(. The receiving widget, build tool or
                // configuration reader uses that setting.
                child: Column(
                  // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The
                  // receiving widget, build tool or configuration reader uses that setting.
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // Passes or defines children with [. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  children: [
                    // Calls or declares Row with the shown arguments. Different inputs can change
                    // its result, selection or side effects.
                    Row(
                      // Passes or defines children with [. The receiving widget, build tool or
                      // configuration reader uses that setting.
                      children: [
                        // Calls or declares Expanded with the shown arguments. Different inputs
                        // can change its result, selection or side effects.
                        Expanded(
                          // Passes or defines child with Text(. The receiving widget, build tool
                          // or configuration reader uses that setting.
                          child: Text(
                            // Supplies this literal string to the surrounding expression.
                            // Changing it can alter displayed text, a URL, or a key read by
                            // another component.
                            'Pesanan #${order.number('id')}',
                            // Passes or defines style with
                            // Theme.of(context).textTheme.titleLarge. The receiving widget, build
                            // tool or configuration reader uses that setting.
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        // Calls or declares StatusLabel with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        StatusLabel(status),
                      ],
                    ),
                    // Continues the surrounding declaration or expression near ),. This value or
                    // token is interpreted with the adjacent lines.
                    const SizedBox(height: 8),
                    // Calls or declares Text with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    Text(order.string('trip_name')),
                    // Calls or declares Text with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    Text(
                      // Continues the surrounding declaration or expression near Text(. This
                      // value or token is interpreted with the adjacent lines.
                      widget.session.isSeller
                          // Continues the surrounding expression with this member, branch,
                          // condition or spread. Read the line with the preceding expression
                          // before changing it.
                          ? 'Penitip · ${order.string('buyer_name')}'
                          // Continues the surrounding expression with this member, branch,
                          // condition or spread. Read the line with the preceding expression
                          // before changing it.
                          : 'Jastiper · ${order.string('seller_name')}',
                    ),
                    // Continues the surrounding declaration or expression near ),. This value or
                    // token is interpreted with the adjacent lines.
                    const Divider(height: 28),
                    // Continues the surrounding expression with this member, branch, condition or
                    // spread. Read the line with the preceding expression before changing it.
                    ...order
                        // Calls or declares .rows with the shown arguments. Different inputs can
                        // change its result, selection or side effects.
                        .rows('items')
                        // Calls or declares .map with the shown arguments. Different inputs can
                        // change its result, selection or side effects.
                        .map(
                          // Continues the surrounding declaration or expression near .map(. This
                          // value or token is interpreted with the adjacent lines.
                          (item) => Padding(
                            // padding sets space inside the widget boundary; increasing it
                            // reduces the room available for content.
                            padding: const EdgeInsets.only(bottom: 8),
                            // Passes or defines child with Row(. The receiving widget, build tool
                            // or configuration reader uses that setting.
                            child: Row(
                              // Passes or defines children with [. The receiving widget, build
                              // tool or configuration reader uses that setting.
                              children: [
                                // Calls or declares Expanded with the shown arguments. Different
                                // inputs can change its result, selection or side effects.
                                Expanded(
                                  // Passes or defines child with Text(. The receiving widget,
                                  // build tool or configuration reader uses that setting.
                                  child: Text(
                                    // Supplies this literal string to the surrounding expression.
                                    // Changing it can alter displayed text, a URL, or a key read
                                    // by another component.
                                    '${item.number('quantity')} × ${item.string('name')}',
                                  ),
                                ),
                                // Calls or declares Text with the shown arguments. Different
                                // inputs can change its result, selection or side effects.
                                Text(
                                  // Calls or declares money with the shown arguments. Different
                                  // inputs can change its result, selection or side effects.
                                  money(
                                    // Calls or declares item.number with the shown arguments.
                                    // Different inputs can change its result, selection or side
                                    // effects.
                                    item.number('price') *
                                        // Calls or declares item.number with the shown arguments.
                                        // Different inputs can change its result, selection or
                                        // side effects.
                                        item.number('quantity'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    // Continues the surrounding declaration or expression near ),. This value or
                    // token is interpreted with the adjacent lines.
                    const SizedBox(height: 8),
                    // Calls or declares Text with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    Text(
                      // Supplies this literal string to the surrounding expression. Changing it
                      // can alter displayed text, a URL, or a key read by another component.
                      'Total ${money(order.number('total'))}',
                      // Passes or defines style with const TextStyle(fontWeight:
                      // FontWeight.w800). The receiving widget, build tool or configuration
                      // reader uses that setting.
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    // Continues the surrounding declaration or expression near ),. This value or
                    // token is interpreted with the adjacent lines.
                    const SizedBox(height: 12),
                    // Calls or declares Wrap with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    Wrap(
                      // spacing sets the gap between items; increasing it fits fewer items in a
                      // row.
                      spacing: 10,
                      // Passes or defines runSpacing with 10. The receiving widget, build tool or
                      // configuration reader uses that setting.
                      runSpacing: 10,
                      // Passes or defines children with [. The receiving widget, build tool or
                      // configuration reader uses that setting.
                      children: [
                        // Calls or declares TextButton.icon with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        TextButton.icon(
                          // onPressed runs when the button is pressed; null disables the button
                          // where the widget supports that.
                          onPressed: () => openPage(
                            // Continues the surrounding declaration or expression near onPressed:
                            // () => openPage(. This value or token is interpreted with the
                            // adjacent lines.
                            context,
                            // Calls or declares TrackingScreen with the shown arguments.
                            // Different inputs can change its result, selection or side effects.
                            TrackingScreen(
                              // session provides the shared sign-in, role and API connection for
                              // this screen.
                              session: widget.session,
                              // Passes or defines tripId with order.number('trip_id'). The
                              // receiving widget, build tool or configuration reader uses that
                              // setting.
                              tripId: order.number('trip_id'),
                            ),
                          ),
                          // Passes or defines icon with const Icon(Icons.map_outlined). The
                          // receiving widget, build tool or configuration reader uses that
                          // setting.
                          icon: const Icon(Icons.map_outlined),
                          // Passes or defines label with const Text('Lacak trip'). The receiving
                          // widget, build tool or configuration reader uses that setting.
                          label: const Text('Lacak trip'),
                        ),
                        // Runs the following branch when next != null is satisfied. Changing the
                        // test changes when this path runs.
                        if (next != null)
                          // Calls or declares FilledButton with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          FilledButton(
                            // onPressed runs when the button is pressed; null disables the button
                            // where the widget supports that.
                            onPressed: _busy
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                ? null
                                // Continues the surrounding expression with this member, branch,
                                // condition or spread. Read the line with the preceding
                                // expression before changing it.
                                : () async {
                                    // Runs the following branch when !await confirm( is
                                    // satisfied. Changing the test changes when this path runs.
                                    if (!await confirm(
                                      // Continues the surrounding declaration or expression near
                                      // if (!await confirm(. This value or token is interpreted
                                      // with the adjacent lines.
                                      context,
                                      // Continues the surrounding declaration or expression near
                                      // context,. This value or token is interpreted with the
                                      // adjacent lines.
                                      actionLabel!,
                                      // Updates next using = 'completed'. Later reads see this
                                      // changed value.
                                      next == 'completed'
                                          // Continues the surrounding expression with this
                                          // member, branch, condition or spread. Read the line
                                          // with the preceding expression before changing it.
                                          ? 'Pastikan barang sudah diterima. Saldo pesanan akan diteruskan ke jastiper.'
                                          // Continues the surrounding expression with this
                                          // member, branch, condition or spread. Read the line
                                          // with the preceding expression before changing it.
                                          : 'Perbarui status pesanan ini?',
                                    // Continues the surrounding declaration or expression near :
                                    // 'Perbarui status pesanan ini?',. This value or token is
                                    // interpreted with the adjacent lines.
                                    )) {
                                      // Exits this function or callback with no value. Its caller
                                      // uses this return value or depends on the early exit.
                                      return;
                                    }
                                    // Checks whether the widget/context still exists after
                                    // asynchronous work. Removing the guard risks updating a
                                    // disposed screen.
                                    if (!mounted || !context.mounted) return;
                                    // Runs the named operation before proceeding or schedules a
                                    // widget update. Removing the await or notification can leave
                                    // the UI out of sync.
                                    setState(() => _busy = true);
                                    // Runs the following branch when await perform(context, ( is
                                    // satisfied. Changing the test changes when this path runs.
                                    if (await perform(context, () async {
                                      // Runs the named operation before proceeding or schedules a
                                      // widget update. Removing the await or notification can
                                      // leave the UI out of sync.
                                      await widget.session.request(
                                        // Supplies this literal string to the surrounding
                                        // expression. Changing it can alter displayed text, a
                                        // URL, or a key read by another component.
                                        'order_status',
                                        {
                                          // Sets the id object or request field to
                                          // order.number('id'). A renamed wire key must match the
                                          // code that reads it.
                                          'id': order.number('id'),
                                          // Sets the status object or request field to next. A
                                          // renamed wire key must match the code that reads it.
                                          'status': next,
                                        },
                                      );
                                    // Continues the surrounding declaration or expression near
                                    // );. This value or token is interpreted with the adjacent
                                    // lines.
                                    })) {
                                      // Calls or declares reload with the shown arguments.
                                      // Different inputs can change its result, selection or side
                                      // effects.
                                      reload();
                                    }
                                    // Checks whether the widget/context still exists after
                                    // asynchronous work. Removing the guard risks updating a
                                    // disposed screen.
                                    if (mounted) setState(() => _busy = false);
                                  },
                            // Passes or defines child with Text(actionLabel!). The receiving
                            // widget, build tool or configuration reader uses that setting.
                            child: Text(actionLabel!),
                          ),
                        // Runs the following branch when !widget.session.isSeller && is
                        // satisfied. Changing the test changes when this path runs.
                        if (!widget.session.isSeller &&
                            // Updates status using = 'completed' &&. Later reads see this changed
                            // value.
                            status == 'completed' &&
                            // Continues the surrounding declaration or expression near status ==
                            // 'completed' &&. This value or token is interpreted with the
                            // adjacent lines.
                            order['rating'] == null)
                          // Calls or declares OutlinedButton with the shown arguments. Different
                          // inputs can change its result, selection or side effects.
                          OutlinedButton(
                            // onPressed runs when the button is pressed; null disables the button
                            // where the widget supports that.
                            onPressed: () async {
                              // Runs the named operation before proceeding or schedules a widget
                              // update. Removing the await or notification can leave the UI out
                              // of sync.
                              await openPage(
                                // Continues the surrounding declaration or expression near await
                                // openPage(. This value or token is interpreted with the adjacent
                                // lines.
                                context,
                                // Calls or declares ReviewEditor with the shown arguments.
                                // Different inputs can change its result, selection or side
                                // effects.
                                ReviewEditor(
                                  // session provides the shared sign-in, role and API connection
                                  // for this screen.
                                  session: widget.session,
                                  // Passes or defines orderId with order.number('id'). The
                                  // receiving widget, build tool or configuration reader uses
                                  // that setting.
                                  orderId: order.number('id'),
                                ),
                              );
                              // Calls or declares reload with the shown arguments. Different
                              // inputs can change its result, selection or side effects.
                              reload();
                            },
                            // Passes or defines child with const Text('Tulis ulasan'). The
                            // receiving widget, build tool or configuration reader uses that
                            // setting.
                            child: const Text('Tulis ulasan'),
                          ),
                      ],
                    ),
                    // Runs the following branch when order['rating'] != null is satisfied.
                    // Changing the test changes when this path runs.
                    if (order['rating'] != null) ...[
                      // Continues the surrounding declaration or expression near if
                      // (order['rating'] != null) ...[. This value or token is interpreted with
                      // the adjacent lines.
                      const SizedBox(height: 12),
                      // Calls or declares Text with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      Text(
                        // Supplies this literal string to the surrounding expression. Changing it
                        // can alter displayed text, a URL, or a key read by another component.
                        '★ ${order.number('rating')}/5 · ${order.string('comment')}',
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      );
    },
  );
}

// Sends a rating and comment for a completed purchase. The server validates order and product eligibility.
class ReviewEditor extends StatefulWidget {
  // Continues the surrounding declaration or expression near class ReviewEditor extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const ReviewEditor({super.key, required this.session, required this.orderId});
  // Continues the surrounding declaration or expression near const ReviewEditor({super.key,
  // required this.session, required this.orderId});. This value or token is interpreted with the
  // adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final int orderId;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<ReviewEditor> createState() => _ReviewEditorState();
}

// Declares _ReviewEditorState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _ReviewEditorState extends State<ReviewEditor> {
  // Initializes _comment from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _comment = TextEditingController();
  // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later
  // reads and calculations receive.
  final _form = GlobalKey<FormState>();
  // Initializes _rating from 5. Changing that initial value changes what later reads and
  // calculations receive.
  int _rating = 5;
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  @override
  // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks
  // or resources alive after leaving a screen.
  void dispose() {
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    _comment.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(title: const Text('Ulasan pesanan')). The receiving
    // widget, build tool or configuration reader uses that setting.
    appBar: AppBar(title: const Text('Ulasan pesanan')),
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
          // Calls or declares Wrap with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Wrap(
            // Passes or defines children with List.generate(. The receiving widget, build tool or
            // configuration reader uses that setting.
            children: List.generate(
              // Continues the surrounding declaration or expression near children:
              // List.generate(. This value or token is interpreted with the adjacent lines.
              5,
              // Continues the surrounding declaration or expression near 5,. This value or token
              // is interpreted with the adjacent lines.
              (index) => IconButton(
                // Passes or defines tooltip with '${index + 1} bintang'. The receiving widget,
                // build tool or configuration reader uses that setting.
                tooltip: '${index + 1} bintang',
                // onPressed runs when the button is pressed; null disables the button where the
                // widget supports that.
                onPressed: _busy
                    // Continues the surrounding expression with this member, branch, condition or
                    // spread. Read the line with the preceding expression before changing it.
                    ? null
                    // Continues the surrounding expression with this member, branch, condition or
                    // spread. Read the line with the preceding expression before changing it.
                    : () => setState(() => _rating = index + 1),
                // Passes or defines icon with Icon(. The receiving widget, build tool or
                // configuration reader uses that setting.
                icon: Icon(
                  // Continues the surrounding declaration or expression near icon: Icon(. This
                  // value or token is interpreted with the adjacent lines.
                  index < _rating ? Icons.star : Icons.star_border,
                  // color sets the foreground or fill color for this element; choose enough
                  // contrast.
                  color: orange,
                  // Passes or defines size with 32. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  size: 32,
                ),
              ),
            ),
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 16),
          // Calls or declares Input with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Input(_comment, 'Bagaimana pengalaman titipmu?', lines: 5),
          // Calls or declares SubmitButton with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          SubmitButton(
            // Passes or defines busy with _busy. The receiving widget, build tool or
            // configuration reader uses that setting.
            busy: _busy,
            // Passes or defines label with 'Kirim ulasan'. The receiving widget, build tool or
            // configuration reader uses that setting.
            label: 'Kirim ulasan',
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
                await widget.session.request('review', {
                  // Sets the order_id object or request field to widget.orderId. A renamed wire
                  // key must match the code that reads it.
                  'order_id': widget.orderId,
                  // Sets the rating object or request field to _rating. A renamed wire key must
                  // match the code that reads it.
                  'rating': _rating,
                  // Sets the comment object or request field to _comment.text. A renamed wire key
                  // must match the code that reads it.
                  'comment': _comment.text,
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
