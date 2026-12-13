# lib/commerce.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/lib/commerce.dart)

513 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | import 'package:flutter/material.dart';
     | // Loads or exposes package:flutter/material.dart for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | import 'data.dart';
     | // Loads or exposes data.dart for this file. Moving the dependency requires updating this reference.
   4 | import 'widgets.dart';
     | // Loads or exposes widgets.dart for this file. Moving the dependency requires updating this reference.
   5 | import 'trips.dart';
     | // Loads or exposes trips.dart for this file. Moving the dependency requires updating this reference.
   6 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   7 | // Shows the buyer cart and starts checkout.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   8 | class CartScreen extends StatefulWidget {
     | // Declares CartScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
   9 |   const CartScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class CartScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
  10 |   final Session session;
     | // Continues the surrounding declaration or expression near const CartScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
  11 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  12 |   State<CartScreen> createState() => _CartScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  13 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | class _CartScreenState extends State<CartScreen> {
     | // Declares _CartScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  16 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
  17 |   // Keeps one retry key for checkout; changing it on every tap can turn a retry into a new operation.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  18 |   String _checkoutKey = operationKey();
     | // Initializes _checkoutKey from operationKey(). Changing that initial value changes what later reads and calculations receive.
  19 |   // Sends a new quantity to the backend. Zero removes the item; stock checks still run server-side.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 |   Future<void> _quantity(Json item, int quantity, VoidCallback reload) async {
     | // Continues the surrounding declaration or expression near // Sends a new quantity to the backend. Zero removes the item; stock checks still run. This value or token is interpreted with the adjacent lines.
  21 |     setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  22 |     if (await perform(context, () async {
     | // Runs the following branch when await perform(context, ( is satisfied. Changing the test changes when this path runs.
  23 |       await widget.session.request('cart_set', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
  24 |         'product_id': item.number('id'),
     | // Sets the product_id object or request field to item.number('id'). A renamed wire key must match the code that reads it.
  25 |         'quantity': quantity,
     | // quantity sets the number of units; zero removes a cart item and checkout rejects shortages.
  26 |       });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  27 |     })) {
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
  28 |       _checkoutKey = operationKey();
     | // Updates _checkoutKey using operationKey(). Later reads see this changed value.
  29 |       reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
  30 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  31 |     if (mounted) setState(() => _busy = false);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
  32 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  33 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  34 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  35 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  36 |     appBar: AppBar(title: const Text('Keranjang')),
     | // Passes or defines appBar with AppBar(title: const Text('Keranjang')). The receiving widget, build tool or configuration reader uses that setting.
  37 |     body: DataView(
     | // Passes or defines body with DataView(. The receiving widget, build tool or configuration reader uses that setting.
  38 |       load: () => widget.session.request('cart'),
     | // Passes or defines load with () => widget.session.request('cart'). The receiving widget, build tool or configuration reader uses that setting.
  39 |       builder: (data, reload) {
     | // Passes or defines builder with (data, reload) {. The receiving widget, build tool or configuration reader uses that setting.
  40 |         final items = records(data);
     | // Initializes items from records(data). Changing that initial value changes what later reads and calculations receive.
  41 |         final total = items.fold<int>(
     | // Initializes total from items.fold<int>(. Changing that initial value changes what later reads and calculations receive.
  42 |           0,
     | // Continues the surrounding declaration or expression near final total = items.fold<int>(. This value or token is interpreted with the adjacent lines.
  43 |           (sum, item) => sum + item.number('price') * item.number('quantity'),
     | // Continues the surrounding declaration or expression near 0,. This value or token is interpreted with the adjacent lines.
  44 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  45 |         return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
  46 |           children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  47 |             if (items.isEmpty)
     | // Runs the following branch when items.isEmpty is satisfied. Changing the test changes when this path runs.
  48 |               const EmptyState(
     | // Continues the surrounding declaration or expression near if (items.isEmpty). This value or token is interpreted with the adjacent lines.
  49 |                 'Keranjang masih kosong.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  50 |                 icon: Icons.shopping_bag_outlined,
     | // Passes or defines icon with Icons.shopping_bag_outlined. The receiving widget, build tool or configuration reader uses that setting.
  51 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  52 |             ...items.map(
     | // Calls or declares ...items.map with the shown arguments. Different inputs can change its result, selection or side effects.
  53 |               (item) => Card(
     | // Continues the surrounding declaration or expression near ...items.map(. This value or token is interpreted with the adjacent lines.
  54 |                 child: Padding(
     | // Passes or defines child with Padding(. The receiving widget, build tool or configuration reader uses that setting.
  55 |                   padding: const EdgeInsets.all(16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
  56 |                   child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
  57 |                     crossAxisAlignment: CrossAxisAlignment.start,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving widget, build tool or configuration reader uses that setting.
  58 |                     children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  59 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
  60 |                         item.string('trip_name'),
     | // Calls or declares item.string with the shown arguments. Different inputs can change its result, selection or side effects.
  61 |                         style: const TextStyle(color: teal),
     | // Passes or defines style with const TextStyle(color: teal). The receiving widget, build tool or configuration reader uses that setting.
  62 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  63 |                       const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  64 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |                         item.string('name'),
     | // Calls or declares item.string with the shown arguments. Different inputs can change its result, selection or side effects.
  66 |                         style: Theme.of(context).textTheme.titleLarge,
     | // Passes or defines style with Theme.of(context).textTheme.titleLarge. The receiving widget, build tool or configuration reader uses that setting.
  67 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  68 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
  69 |                         '${money(item.number('price'))} · Stok ${item.number('stock')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  70 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  71 |                       Row(
     | // Calls or declares Row with the shown arguments. Different inputs can change its result, selection or side effects.
  72 |                         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  73 |                           IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
  74 |                             tooltip: 'Kurangi jumlah',
     | // Passes or defines tooltip with 'Kurangi jumlah'. The receiving widget, build tool or configuration reader uses that setting.
  75 |                             onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
  76 |                                 ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  77 |                                 : () => _quantity(
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  78 |                                     item,
     | // Continues the surrounding declaration or expression near : () => _quantity(. This value or token is interpreted with the adjacent lines.
  79 |                                     item.number('quantity') - 1,
     | // Calls or declares item.number with the shown arguments. Different inputs can change its result, selection or side effects.
  80 |                                     reload,
     | // Continues the surrounding declaration or expression near item.number('quantity') - 1,. This value or token is interpreted with the adjacent lines.
  81 |                                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  82 |                             icon: const Icon(Icons.remove_circle_outline),
     | // Passes or defines icon with const Icon(Icons.remove_circle_outline). The receiving widget, build tool or configuration reader uses that setting.
  83 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  84 |                           Text('${item.number('quantity')}'),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
  85 |                           IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
  86 |                             tooltip: 'Tambah jumlah',
     | // Passes or defines tooltip with 'Tambah jumlah'. The receiving widget, build tool or configuration reader uses that setting.
  87 |                             onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
  88 |                                 ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  89 |                                 : () => _quantity(
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  90 |                                     item,
     | // Continues the surrounding declaration or expression near : () => _quantity(. This value or token is interpreted with the adjacent lines.
  91 |                                     item.number('quantity') + 1,
     | // Calls or declares item.number with the shown arguments. Different inputs can change its result, selection or side effects.
  92 |                                     reload,
     | // Continues the surrounding declaration or expression near item.number('quantity') + 1,. This value or token is interpreted with the adjacent lines.
  93 |                                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  94 |                             icon: const Icon(Icons.add_circle_outline),
     | // Passes or defines icon with const Icon(Icons.add_circle_outline). The receiving widget, build tool or configuration reader uses that setting.
  95 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  96 |                           const Spacer(),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  97 |                           IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
  98 |                             tooltip: 'Hapus barang',
     | // Passes or defines tooltip with 'Hapus barang'. The receiving widget, build tool or configuration reader uses that setting.
  99 |                             onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 100 |                                 ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 101 |                                 : () => _quantity(item, 0, reload),
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 102 |                             icon: const Icon(Icons.delete_outline),
     | // Passes or defines icon with const Icon(Icons.delete_outline). The receiving widget, build tool or configuration reader uses that setting.
 103 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 104 |                         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 105 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 106 |                     ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 107 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 108 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 109 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 110 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 111 |             if (items.isNotEmpty) ...[
     | // Runs the following branch when items.isNotEmpty is satisfied. Changing the test changes when this path runs.
 112 |               const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near if (items.isNotEmpty) ...[. This value or token is interpreted with the adjacent lines.
 113 |               Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 114 |                 'Total ${money(total)}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 115 |                 style: Theme.of(context).textTheme.headlineSmall,
     | // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The receiving widget, build tool or configuration reader uses that setting.
 116 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 117 |               const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 118 |               const Text(
     | // Continues the surrounding declaration or expression near const SizedBox(height: 8),. This value or token is interpreted with the adjacent lines.
 119 |                 'Pembayaran memakai saldo. Dana diterima jastiper setelah kamu mengonfirmasi pesanan selesai.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 120 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 121 |               SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 122 |                 busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 123 |                 label: 'Bayar & checkout',
     | // Passes or defines label with 'Bayar & checkout'. The receiving widget, build tool or configuration reader uses that setting.
 124 |                 onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 125 |                   if (!await confirm(
     | // Runs the following branch when !await confirm( is satisfied. Changing the test changes when this path runs.
 126 |                     context,
     | // Continues the surrounding declaration or expression near if (!await confirm(. This value or token is interpreted with the adjacent lines.
 127 |                     'Bayar pesanan?',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 128 |                     '${money(total)} akan dipotong dari saldo. Harga dan stok diperiksa kembali oleh server.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 129 |                   )) {
     | // Continues the surrounding declaration or expression near '${money(total)} akan dipotong dari saldo. Harga dan stok diperiksa kembali oleh serv. This value or token is interpreted with the adjacent lines.
 130 |                     return;
     | // Exits this function or callback with no value. Its caller uses this return value or depends on the early exit.
 131 |                   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 132 |                   if (!mounted || !context.mounted) return;
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 133 |                   setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 134 |                   final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 135 |                     await widget.session.request('checkout', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 136 |                       'operation_key': _checkoutKey,
     | // operation_key deduplicates retries of the same operation for this account.
 137 |                     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 138 |                   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 139 |                   if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 140 |                     setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 141 |                     if (ok) {
     | // Runs the following branch when ok is satisfied. Changing the test changes when this path runs.
 142 |                       _checkoutKey = operationKey();
     | // Updates _checkoutKey using operationKey(). Later reads see this changed value.
 143 |                       reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 144 |                       showMessage(
     | // Calls or declares showMessage with the shown arguments. Different inputs can change its result, selection or side effects.
 145 |                         context,
     | // Continues the surrounding declaration or expression near showMessage(. This value or token is interpreted with the adjacent lines.
 146 |                         'Checkout berhasil. Lihat perkembangan di Pesanan.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 147 |                       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 148 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 149 |                   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 150 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 151 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 152 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 153 |           ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 154 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 155 |       },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 156 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 157 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 158 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 159 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 160 | // Shows balance and ledger entries and accepts simulated top-ups.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 161 | class WalletScreen extends StatefulWidget {
     | // Declares WalletScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 162 |   const WalletScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class WalletScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 163 |   final Session session;
     | // Continues the surrounding declaration or expression near const WalletScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
 164 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 165 |   State<WalletScreen> createState() => _WalletScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 166 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 167 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 168 | class _WalletScreenState extends State<WalletScreen> {
     | // Declares _WalletScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 169 |   final _amount = TextEditingController();
     | // Initializes _amount from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
 170 |   final _form = GlobalKey<FormState>();
     | // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later reads and calculations receive.
 171 |   // Keeps the same top-up key during retries so the backend can avoid duplicate credits.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 172 |   String _key = operationKey();
     | // Initializes _key from operationKey(). Changing that initial value changes what later reads and calculations receive.
 173 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 174 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 175 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 176 |     _amount.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 177 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 178 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 179 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 180 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 181 |   Widget build(BuildContext context) => DataView(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 182 |     load: () => widget.session.request('wallet'),
     | // Passes or defines load with () => widget.session.request('wallet'). The receiving widget, build tool or configuration reader uses that setting.
 183 |     builder: (value, reload) {
     | // Passes or defines builder with (value, reload) {. The receiving widget, build tool or configuration reader uses that setting.
 184 |       final wallet = value as Json;
     | // Initializes wallet from value as Json. Changing that initial value changes what later reads and calculations receive.
 185 |       return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
 186 |         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 187 |           const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near children: [. This value or token is interpreted with the adjacent lines.
 188 |           const Text(
     | // Continues the surrounding declaration or expression near const SizedBox(height: 12),. This value or token is interpreted with the adjacent lines.
 189 |             'Saldo tersedia',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 190 |             style: TextStyle(fontSize: 16, color: teal),
     | // Passes or defines style with TextStyle(fontSize: 16, color: teal). The receiving widget, build tool or configuration reader uses that setting.
 191 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 192 |           const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 193 |           Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 194 |             money(wallet.number('balance')),
     | // Calls or declares money with the shown arguments. Different inputs can change its result, selection or side effects.
 195 |             style: Theme.of(context).textTheme.headlineLarge,
     | // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The receiving widget, build tool or configuration reader uses that setting.
 196 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 197 |           const SizedBox(height: 28),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 198 |           Form(
     | // Calls or declares Form with the shown arguments. Different inputs can change its result, selection or side effects.
 199 |             key: _form,
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
 200 |             child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 201 |               crossAxisAlignment: CrossAxisAlignment.stretch,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.stretch. The receiving widget, build tool or configuration reader uses that setting.
 202 |               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 203 |                 Input(
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 204 |                   _amount,
     | // Continues the surrounding declaration or expression near Input(. This value or token is interpreted with the adjacent lines.
 205 |                   'Nominal top-up (Rp1.000–Rp10.000.000)',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 206 |                   number: true,
     | // Passes or defines number with true. The receiving widget, build tool or configuration reader uses that setting.
 207 |                   validator: (value) {
     | // validator decides which input is rejected in the form; PHP still validates the submitted value.
 208 |                     final amount = int.tryParse(value ?? '') ?? 0;
     | // Initializes amount from int.tryParse(value ?? '') ?? 0. Changing that initial value changes what later reads and calculations receive.
 209 |                     return amount < 1000 || amount > 10000000
     | // Exits this function or callback with amount < 1000 || amount > 10000000. Its caller uses this return value or depends on the early exit.
 210 |                         ? 'Nominal Rp1.000 sampai Rp10.000.000'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 211 |                         : null;
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 212 |                   },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 213 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 214 |                 SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 215 |                   busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 216 |                   label: 'Top-up saldo',
     | // Passes or defines label with 'Top-up saldo'. The receiving widget, build tool or configuration reader uses that setting.
 217 |                   onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 218 |                     if (!_form.currentState!.validate()) return;
     | // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the test changes when this path runs.
 219 |                     setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 220 |                     final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 221 |                       await widget.session.request('topup', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 222 |                         'amount': int.parse(_amount.text),
     | // Sets the amount object or request field to int.parse(_amount.text). A renamed wire key must match the code that reads it.
 223 |                         'operation_key': _key,
     | // operation_key deduplicates retries of the same operation for this account.
 224 |                       });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 225 |                     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 226 |                     if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 227 |                       setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 228 |                       if (ok) {
     | // Runs the following branch when ok is satisfied. Changing the test changes when this path runs.
 229 |                         _key = operationKey();
     | // Updates _key using operationKey(). Later reads see this changed value.
 230 |                         _amount.clear();
     | // Calls or declares _amount.clear with the shown arguments. Different inputs can change its result, selection or side effects.
 231 |                         reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 232 |                         showMessage(context, 'Saldo berhasil ditambahkan.');
     | // Calls or declares showMessage with the shown arguments. Different inputs can change its result, selection or side effects.
 233 |                       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 234 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 235 |                   },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 236 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 237 |               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 238 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 239 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 240 |           const Divider(height: 40),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 241 |           Text('Riwayat saldo', style: Theme.of(context).textTheme.titleLarge),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 242 |           if (wallet.rows('ledger').isEmpty)
     | // Runs the following branch when wallet.rows('ledger').isEmpty is satisfied. Changing the test changes when this path runs.
 243 |             const EmptyState(
     | // Continues the surrounding declaration or expression near if (wallet.rows('ledger').isEmpty). This value or token is interpreted with the adjacent lines.
 244 |               'Belum ada transaksi saldo.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 245 |               icon: Icons.account_balance_wallet_outlined,
     | // Passes or defines icon with Icons.account_balance_wallet_outlined. The receiving widget, build tool or configuration reader uses that setting.
 246 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 247 |           ...wallet
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 248 |               .rows('ledger')
     | // Calls or declares .rows with the shown arguments. Different inputs can change its result, selection or side effects.
 249 |               .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 250 |                 (entry) => ListTile(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 251 |                   contentPadding: EdgeInsets.zero,
     | // Passes or defines contentPadding with EdgeInsets.zero. The receiving widget, build tool or configuration reader uses that setting.
 252 |                   leading: Icon(
     | // Passes or defines leading with Icon(. The receiving widget, build tool or configuration reader uses that setting.
 253 |                     entry.number('amount') > 0
     | // Calls or declares entry.number with the shown arguments. Different inputs can change its result, selection or side effects.
 254 |                         ? Icons.south_west
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 255 |                         : Icons.north_east,
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 256 |                     color: teal,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 257 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 258 |                   title: Text(entry.string('description')),
     | // Passes or defines title with Text(entry.string('description')). The receiving widget, build tool or configuration reader uses that setting.
 259 |                   subtitle: Text(entry.string('created_at')),
     | // Passes or defines subtitle with Text(entry.string('created_at')). The receiving widget, build tool or configuration reader uses that setting.
 260 |                   trailing: Text(
     | // Passes or defines trailing with Text(. The receiving widget, build tool or configuration reader uses that setting.
 261 |                     '${entry.number('amount') > 0 ? '+' : ''}${money(entry.number('amount'))}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 262 |                     style: const TextStyle(fontWeight: FontWeight.w700),
     | // Passes or defines style with const TextStyle(fontWeight: FontWeight.w700). The receiving widget, build tool or configuration reader uses that setting.
 263 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 264 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 265 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 266 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 267 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 268 |     },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 269 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 270 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 271 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 272 | // Shows orders for the current role and exposes the next allowed action.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 273 | class OrdersScreen extends StatefulWidget {
     | // Declares OrdersScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 274 |   const OrdersScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class OrdersScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 275 |   final Session session;
     | // Continues the surrounding declaration or expression near const OrdersScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
 276 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 277 |   State<OrdersScreen> createState() => _OrdersScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 278 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 279 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 280 | class _OrdersScreenState extends State<OrdersScreen> {
     | // Declares _OrdersScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 281 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 282 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 283 |   Widget build(BuildContext context) => DataView(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 284 |     load: () => widget.session.request('orders'),
     | // Passes or defines load with () => widget.session.request('orders'). The receiving widget, build tool or configuration reader uses that setting.
 285 |     builder: (data, reload) {
     | // Passes or defines builder with (data, reload) {. The receiving widget, build tool or configuration reader uses that setting.
 286 |       final orders = records(data);
     | // Initializes orders from records(data). Changing that initial value changes what later reads and calculations receive.
 287 |       return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
 288 |         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 289 |           Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 290 |             widget.session.isSeller ? 'Pesanan masuk' : 'Pesanan saya',
     | // Continues the surrounding declaration or expression near Text(. This value or token is interpreted with the adjacent lines.
 291 |             style: Theme.of(context).textTheme.headlineSmall,
     | // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The receiving widget, build tool or configuration reader uses that setting.
 292 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 293 |           const SizedBox(height: 20),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 294 |           if (orders.isEmpty)
     | // Runs the following branch when orders.isEmpty is satisfied. Changing the test changes when this path runs.
 295 |             const EmptyState(
     | // Continues the surrounding declaration or expression near if (orders.isEmpty). This value or token is interpreted with the adjacent lines.
 296 |               'Belum ada pesanan.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 297 |               icon: Icons.receipt_long_outlined,
     | // Passes or defines icon with Icons.receipt_long_outlined. The receiving widget, build tool or configuration reader uses that setting.
 298 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 299 |           ...orders.map((order) {
     | // Calls or declares ...orders.map with the shown arguments. Different inputs can change its result, selection or side effects.
 300 |             final status = order.string('status');
     | // Initializes status from order.string('status'). Changing that initial value changes what later reads and calculations receive.
 301 |             final next = widget.session.isSeller
     | // Initializes next from widget.session.isSeller. Changing that initial value changes what later reads and calculations receive.
 302 |                 ? {'paid': 'purchased', 'purchased': 'delivered'}[status]
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 303 |                 : status == 'delivered'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 304 |                 ? 'completed'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 305 |                 : null;
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 306 |             final actionLabel = {
     | // Initializes actionLabel from {. Changing that initial value changes what later reads and calculations receive.
 307 |               'purchased': 'Tandai sudah dibeli',
     | // Sets the purchased object or request field to 'Tandai sudah dibeli'. A renamed wire key must match the code that reads it.
 308 |               'delivered': 'Tandai dikirim / diserahkan',
     | // Sets the delivered object or request field to 'Tandai dikirim / diserahkan'. A renamed wire key must match the code that reads it.
 309 |               'completed': 'Konfirmasi diterima & selesai',
     | // Sets the completed object or request field to 'Konfirmasi diterima & selesai'. A renamed wire key must match the code that reads it.
 310 |             }[next];
     | // Continues the surrounding declaration or expression near 'completed': 'Konfirmasi diterima & selesai',. This value or token is interpreted with the adjacent lines.
 311 |             return Card(
     | // Exits this function or callback with Card(. Its caller uses this return value or depends on the early exit.
 312 |               child: Padding(
     | // Passes or defines child with Padding(. The receiving widget, build tool or configuration reader uses that setting.
 313 |                 padding: const EdgeInsets.all(20),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 314 |                 child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 315 |                   crossAxisAlignment: CrossAxisAlignment.start,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving widget, build tool or configuration reader uses that setting.
 316 |                   children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 317 |                     Row(
     | // Calls or declares Row with the shown arguments. Different inputs can change its result, selection or side effects.
 318 |                       children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 319 |                         Expanded(
     | // Calls or declares Expanded with the shown arguments. Different inputs can change its result, selection or side effects.
 320 |                           child: Text(
     | // Passes or defines child with Text(. The receiving widget, build tool or configuration reader uses that setting.
 321 |                             'Pesanan #${order.number('id')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 322 |                             style: Theme.of(context).textTheme.titleLarge,
     | // Passes or defines style with Theme.of(context).textTheme.titleLarge. The receiving widget, build tool or configuration reader uses that setting.
 323 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 324 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 325 |                         StatusLabel(status),
     | // Calls or declares StatusLabel with the shown arguments. Different inputs can change its result, selection or side effects.
 326 |                       ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 327 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 328 |                     const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 329 |                     Text(order.string('trip_name')),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 330 |                     Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 331 |                       widget.session.isSeller
     | // Continues the surrounding declaration or expression near Text(. This value or token is interpreted with the adjacent lines.
 332 |                           ? 'Penitip · ${order.string('buyer_name')}'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 333 |                           : 'Jastiper · ${order.string('seller_name')}',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 334 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 335 |                     const Divider(height: 28),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 336 |                     ...order
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 337 |                         .rows('items')
     | // Calls or declares .rows with the shown arguments. Different inputs can change its result, selection or side effects.
 338 |                         .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 339 |                           (item) => Padding(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 340 |                             padding: const EdgeInsets.only(bottom: 8),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 341 |                             child: Row(
     | // Passes or defines child with Row(. The receiving widget, build tool or configuration reader uses that setting.
 342 |                               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 343 |                                 Expanded(
     | // Calls or declares Expanded with the shown arguments. Different inputs can change its result, selection or side effects.
 344 |                                   child: Text(
     | // Passes or defines child with Text(. The receiving widget, build tool or configuration reader uses that setting.
 345 |                                     '${item.number('quantity')} × ${item.string('name')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 346 |                                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 347 |                                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 348 |                                 Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 349 |                                   money(
     | // Calls or declares money with the shown arguments. Different inputs can change its result, selection or side effects.
 350 |                                     item.number('price') *
     | // Calls or declares item.number with the shown arguments. Different inputs can change its result, selection or side effects.
 351 |                                         item.number('quantity'),
     | // Calls or declares item.number with the shown arguments. Different inputs can change its result, selection or side effects.
 352 |                                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 353 |                                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 354 |                               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 355 |                             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 356 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 357 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 358 |                     const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 359 |                     Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 360 |                       'Total ${money(order.number('total'))}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 361 |                       style: const TextStyle(fontWeight: FontWeight.w800),
     | // Passes or defines style with const TextStyle(fontWeight: FontWeight.w800). The receiving widget, build tool or configuration reader uses that setting.
 362 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 363 |                     const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 364 |                     Wrap(
     | // Calls or declares Wrap with the shown arguments. Different inputs can change its result, selection or side effects.
 365 |                       spacing: 10,
     | // spacing sets the gap between items; increasing it fits fewer items in a row.
 366 |                       runSpacing: 10,
     | // Passes or defines runSpacing with 10. The receiving widget, build tool or configuration reader uses that setting.
 367 |                       children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 368 |                         TextButton.icon(
     | // Calls or declares TextButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 369 |                           onPressed: () => openPage(
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 370 |                             context,
     | // Continues the surrounding declaration or expression near onPressed: () => openPage(. This value or token is interpreted with the adjacent lines.
 371 |                             TrackingScreen(
     | // Calls or declares TrackingScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 372 |                               session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 373 |                               tripId: order.number('trip_id'),
     | // Passes or defines tripId with order.number('trip_id'). The receiving widget, build tool or configuration reader uses that setting.
 374 |                             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 375 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 376 |                           icon: const Icon(Icons.map_outlined),
     | // Passes or defines icon with const Icon(Icons.map_outlined). The receiving widget, build tool or configuration reader uses that setting.
 377 |                           label: const Text('Lacak trip'),
     | // Passes or defines label with const Text('Lacak trip'). The receiving widget, build tool or configuration reader uses that setting.
 378 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 379 |                         if (next != null)
     | // Runs the following branch when next != null is satisfied. Changing the test changes when this path runs.
 380 |                           FilledButton(
     | // Calls or declares FilledButton with the shown arguments. Different inputs can change its result, selection or side effects.
 381 |                             onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 382 |                                 ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 383 |                                 : () async {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 384 |                                     if (!await confirm(
     | // Runs the following branch when !await confirm( is satisfied. Changing the test changes when this path runs.
 385 |                                       context,
     | // Continues the surrounding declaration or expression near if (!await confirm(. This value or token is interpreted with the adjacent lines.
 386 |                                       actionLabel!,
     | // Continues the surrounding declaration or expression near context,. This value or token is interpreted with the adjacent lines.
 387 |                                       next == 'completed'
     | // Updates next using = 'completed'. Later reads see this changed value.
 388 |                                           ? 'Pastikan barang sudah diterima. Saldo pesanan akan diteruskan ke jastiper.'
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 389 |                                           : 'Perbarui status pesanan ini?',
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 390 |                                     )) {
     | // Continues the surrounding declaration or expression near : 'Perbarui status pesanan ini?',. This value or token is interpreted with the adjacent lines.
 391 |                                       return;
     | // Exits this function or callback with no value. Its caller uses this return value or depends on the early exit.
 392 |                                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 393 |                                     if (!mounted || !context.mounted) return;
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 394 |                                     setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 395 |                                     if (await perform(context, () async {
     | // Runs the following branch when await perform(context, ( is satisfied. Changing the test changes when this path runs.
 396 |                                       await widget.session.request(
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 397 |                                         'order_status',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 398 |                                         {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 399 |                                           'id': order.number('id'),
     | // Sets the id object or request field to order.number('id'). A renamed wire key must match the code that reads it.
 400 |                                           'status': next,
     | // Sets the status object or request field to next. A renamed wire key must match the code that reads it.
 401 |                                         },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 402 |                                       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 403 |                                     })) {
     | // Continues the surrounding declaration or expression near );. This value or token is interpreted with the adjacent lines.
 404 |                                       reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 405 |                                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 406 |                                     if (mounted) setState(() => _busy = false);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 407 |                                   },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 408 |                             child: Text(actionLabel!),
     | // Passes or defines child with Text(actionLabel!). The receiving widget, build tool or configuration reader uses that setting.
 409 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 410 |                         if (!widget.session.isSeller &&
     | // Runs the following branch when !widget.session.isSeller && is satisfied. Changing the test changes when this path runs.
 411 |                             status == 'completed' &&
     | // Updates status using = 'completed' &&. Later reads see this changed value.
 412 |                             order['rating'] == null)
     | // Continues the surrounding declaration or expression near status == 'completed' &&. This value or token is interpreted with the adjacent lines.
 413 |                           OutlinedButton(
     | // Calls or declares OutlinedButton with the shown arguments. Different inputs can change its result, selection or side effects.
 414 |                             onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 415 |                               await openPage(
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 416 |                                 context,
     | // Continues the surrounding declaration or expression near await openPage(. This value or token is interpreted with the adjacent lines.
 417 |                                 ReviewEditor(
     | // Calls or declares ReviewEditor with the shown arguments. Different inputs can change its result, selection or side effects.
 418 |                                   session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 419 |                                   orderId: order.number('id'),
     | // Passes or defines orderId with order.number('id'). The receiving widget, build tool or configuration reader uses that setting.
 420 |                                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 421 |                               );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 422 |                               reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 423 |                             },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 424 |                             child: const Text('Tulis ulasan'),
     | // Passes or defines child with const Text('Tulis ulasan'). The receiving widget, build tool or configuration reader uses that setting.
 425 |                           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 426 |                       ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 427 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 428 |                     if (order['rating'] != null) ...[
     | // Runs the following branch when order['rating'] != null is satisfied. Changing the test changes when this path runs.
 429 |                       const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near if (order['rating'] != null) ...[. This value or token is interpreted with the adjacent lines.
 430 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 431 |                         '★ ${order.number('rating')}/5 · ${order.string('comment')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 432 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 433 |                     ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 434 |                   ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 435 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 436 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 437 |             );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 438 |           }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 439 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 440 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 441 |     },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 442 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 443 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 444 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 445 | // Sends a rating and comment for a completed purchase. The server validates order and product eligibility.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 446 | class ReviewEditor extends StatefulWidget {
     | // Declares ReviewEditor and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 447 |   const ReviewEditor({super.key, required this.session, required this.orderId});
     | // Continues the surrounding declaration or expression near class ReviewEditor extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 448 |   final Session session;
     | // Continues the surrounding declaration or expression near const ReviewEditor({super.key, required this.session, required this.orderId});. This value or token is interpreted with the adjacent lines.
 449 |   final int orderId;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 450 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 451 |   State<ReviewEditor> createState() => _ReviewEditorState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 452 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 453 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 454 | class _ReviewEditorState extends State<ReviewEditor> {
     | // Declares _ReviewEditorState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 455 |   final _comment = TextEditingController();
     | // Initializes _comment from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
 456 |   final _form = GlobalKey<FormState>();
     | // Initializes _form from GlobalKey<FormState>(). Changing that initial value changes what later reads and calculations receive.
 457 |   int _rating = 5;
     | // Initializes _rating from 5. Changing that initial value changes what later reads and calculations receive.
 458 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 459 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 460 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 461 |     _comment.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 462 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
 463 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 464 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 465 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 466 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 467 |     appBar: AppBar(title: const Text('Ulasan pesanan')),
     | // Passes or defines appBar with AppBar(title: const Text('Ulasan pesanan')). The receiving widget, build tool or configuration reader uses that setting.
 468 |     body: Form(
     | // Passes or defines body with Form(. The receiving widget, build tool or configuration reader uses that setting.
 469 |       key: _form,
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
 470 |       child: PageBody(
     | // Passes or defines child with PageBody(. The receiving widget, build tool or configuration reader uses that setting.
 471 |         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 472 |           Wrap(
     | // Calls or declares Wrap with the shown arguments. Different inputs can change its result, selection or side effects.
 473 |             children: List.generate(
     | // Passes or defines children with List.generate(. The receiving widget, build tool or configuration reader uses that setting.
 474 |               5,
     | // Continues the surrounding declaration or expression near children: List.generate(. This value or token is interpreted with the adjacent lines.
 475 |               (index) => IconButton(
     | // Continues the surrounding declaration or expression near 5,. This value or token is interpreted with the adjacent lines.
 476 |                 tooltip: '${index + 1} bintang',
     | // Passes or defines tooltip with '${index + 1} bintang'. The receiving widget, build tool or configuration reader uses that setting.
 477 |                 onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 478 |                     ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 479 |                     : () => setState(() => _rating = index + 1),
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 480 |                 icon: Icon(
     | // Passes or defines icon with Icon(. The receiving widget, build tool or configuration reader uses that setting.
 481 |                   index < _rating ? Icons.star : Icons.star_border,
     | // Continues the surrounding declaration or expression near icon: Icon(. This value or token is interpreted with the adjacent lines.
 482 |                   color: orange,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 483 |                   size: 32,
     | // Passes or defines size with 32. The receiving widget, build tool or configuration reader uses that setting.
 484 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 485 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 486 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 487 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 488 |           const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 489 |           Input(_comment, 'Bagaimana pengalaman titipmu?', lines: 5),
     | // Calls or declares Input with the shown arguments. Different inputs can change its result, selection or side effects.
 490 |           SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 491 |             busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 492 |             label: 'Kirim ulasan',
     | // Passes or defines label with 'Kirim ulasan'. The receiving widget, build tool or configuration reader uses that setting.
 493 |             onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 494 |               if (!_form.currentState!.validate()) return;
     | // Runs the following branch when !_form.currentState!.validate() is satisfied. Changing the test changes when this path runs.
 495 |               setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 496 |               final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 497 |                 await widget.session.request('review', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 498 |                   'order_id': widget.orderId,
     | // Sets the order_id object or request field to widget.orderId. A renamed wire key must match the code that reads it.
 499 |                   'rating': _rating,
     | // Sets the rating object or request field to _rating. A renamed wire key must match the code that reads it.
 500 |                   'comment': _comment.text,
     | // Sets the comment object or request field to _comment.text. A renamed wire key must match the code that reads it.
 501 |                 });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 502 |               });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 503 |               if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 504 |                 setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 505 |                 if (ok) Navigator.pop(context, true);
     | // Runs the following branch when ok) Navigator.pop(context, true is satisfied. Changing the test changes when this path runs.
 506 |               }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 507 |             },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 508 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 509 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 510 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 511 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 512 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 513 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
