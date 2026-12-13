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

// Shows the buyer catalog; filter values determine the criteria sent to PHP.
class CatalogScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class CatalogScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const CatalogScreen({super.key, required this.session});
  // Continues the surrounding declaration or expression near const CatalogScreen({super.key,
  // required this.session});. This value or token is interpreted with the adjacent lines.
  final Session session;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<CatalogScreen> createState() => _CatalogScreenState();
}

// Declares _CatalogScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _CatalogScreenState extends State<CatalogScreen> {
  // Initializes _name from TextEditingController(). Changing that initial value changes what
  // later reads and calculations receive.
  final _name = TextEditingController();
  // Initializes _destination from TextEditingController(). Changing that initial value changes
  // what later reads and calculations receive.
  final _destination = TextEditingController();
  // Initializes _view from GlobalKey<DataViewState>(). Changing that initial value changes what
  // later reads and calculations receive.
  final _view = GlobalKey<DataViewState>();
  // Continues the surrounding declaration or expression near final _view =
  // GlobalKey<DataViewState>();. This value or token is interpreted with the adjacent lines.
  int? _category;
  // Initializes _favorites from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _favorites = false;
  // Fetches catalog data and category choices for the current filters.
  Future<Json> _load() async {
    // Waits for the listed futures together; their input order determines the result indexes.
    final result = await Future.wait([
      // Calls or declares widget.session.request with the shown arguments. Different inputs can
      // change its result, selection or side effects.
      widget.session.request('categories'),
      // Calls or declares widget.session.request with the shown arguments. Different inputs can
      // change its result, selection or side effects.
      widget.session.request('catalog', {
        // Sets the name object or request field to _name.text. A renamed wire key must match the
        // code that reads it.
        'name': _name.text,
        // Sets the destination object or request field to _destination.text. A renamed wire key
        // must match the code that reads it.
        'destination': _destination.text,
        // Sets the category_id object or request field to _category. A renamed wire key must
        // match the code that reads it.
        'category_id': _category,
        // Sets the favorites object or request field to _favorites. A renamed wire key must match
        // the code that reads it.
        'favorites': _favorites,
      }),
    ]);
    // Exits this function or callback with {'categories': result[0], 'products': result[1]}. Its
    // caller uses this return value or depends on the early exit.
    return {'categories': result[0], 'products': result[1]};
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
    _destination.dispose();
    // Releases the named controller, timer or parent resources. Removing cleanup may keep
    // callbacks or resources alive after leaving a screen.
    super.dispose();
  }

  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => DataView(
    // key identifies the widget or operation for its caller; changing it can reset widget state
    // or break a retry.
    key: _view,
    // Passes or defines load with _load. The receiving widget, build tool or configuration reader
    // uses that setting.
    load: _load,
    // Passes or defines builder with (value, reload) {. The receiving widget, build tool or
    // configuration reader uses that setting.
    builder: (value, reload) {
      // Initializes data from value as Json. Changing that initial value changes what later reads
      // and calculations receive.
      final data = value as Json;
      // Initializes products from data.rows('products'). Changing that initial value changes what
      // later reads and calculations receive.
      final products = data.rows('products');
      // Exits this function or callback with PageBody(. Its caller uses this return value or
      // depends on the early exit.
      return PageBody(
        // Passes or defines children with [. The receiving widget, build tool or configuration
        // reader uses that setting.
        children: [
          // Continues the surrounding declaration or expression near children: [. This value or
          // token is interpreted with the adjacent lines.
          const SizedBox(height: 8),
          // Calls or declares Text with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Text(
            // Supplies this literal string to the surrounding expression. Changing it can alter
            // displayed text, a URL, or a key read by another component.
            'Mau titip apa\nhari ini?',
            // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The
            // receiving widget, build tool or configuration reader uses that setting.
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 12),
          // Continues the surrounding declaration or expression near const SizedBox(height: 12),.
          // This value or token is interpreted with the adjacent lines.
          const Text(
            // Supplies this literal string to the surrounding expression. Changing it can alter
            // displayed text, a URL, or a key read by another component.
            'Temukan barang dari trip yang sedang aktif.',
            // Passes or defines style with TextStyle(color: teal, fontSize: 16). The receiving
            // widget, build tool or configuration reader uses that setting.
            style: TextStyle(color: teal, fontSize: 16),
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 24),
          // Calls or declares TextField with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          TextField(
            // controller connects the field to its saved input; using another controller reads or
            // edits a different value.
            controller: _name,
            // onSubmitted runs when the keyboard submits the input; changing it changes that
            // keyboard action.
            onSubmitted: (_) => reload(),
            // Passes or defines decoration with const InputDecoration(. The receiving widget,
            // build tool or configuration reader uses that setting.
            decoration: const InputDecoration(
              // Passes or defines labelText with 'Nama barang'. The receiving widget, build tool
              // or configuration reader uses that setting.
              labelText: 'Nama barang',
              // Passes or defines prefixIcon with Icon(Icons.search). The receiving widget, build
              // tool or configuration reader uses that setting.
              prefixIcon: Icon(Icons.search),
            ),
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 12),
          // Calls or declares TextField with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          TextField(
            // controller connects the field to its saved input; using another controller reads or
            // edits a different value.
            controller: _destination,
            // onSubmitted runs when the keyboard submits the input; changing it changes that
            // keyboard action.
            onSubmitted: (_) => reload(),
            // Passes or defines decoration with const InputDecoration(. The receiving widget,
            // build tool or configuration reader uses that setting.
            decoration: const InputDecoration(
              // Passes or defines labelText with 'Nama trip atau destinasi'. The receiving
              // widget, build tool or configuration reader uses that setting.
              labelText: 'Nama trip atau destinasi',
              // Passes or defines prefixIcon with Icon(Icons.place_outlined). The receiving
              // widget, build tool or configuration reader uses that setting.
              prefixIcon: Icon(Icons.place_outlined),
            ),
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 12),
          // Calls or declares Wrap with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Wrap(
            // spacing sets the gap between items; increasing it fits fewer items in a row.
            spacing: 8,
            // Passes or defines runSpacing with 8. The receiving widget, build tool or
            // configuration reader uses that setting.
            runSpacing: 8,
            // Passes or defines children with [. The receiving widget, build tool or
            // configuration reader uses that setting.
            children: [
              // Calls or declares ChoiceChip with the shown arguments. Different inputs can
              // change its result, selection or side effects.
              ChoiceChip(
                // Passes or defines label with const Text('Semua'). The receiving widget, build
                // tool or configuration reader uses that setting.
                label: const Text('Semua'),
                // Passes or defines selected with _category == null. The receiving widget, build
                // tool or configuration reader uses that setting.
                selected: _category == null,
                // Passes or defines onSelected with (_) {. The receiving widget, build tool or
                // configuration reader uses that setting.
                onSelected: (_) {
                  // Updates _category using null. Later reads see this changed value.
                  _category = null;
                  // Calls or declares reload with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  reload();
                },
              ),
              // Continues the surrounding expression with this member, branch, condition or
              // spread. Read the line with the preceding expression before changing it.
              ...data
                  // Calls or declares .rows with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  .rows('categories')
                  // Calls or declares .map with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  .map(
                    // Continues the surrounding declaration or expression near .map(. This value
                    // or token is interpreted with the adjacent lines.
                    (category) => ChoiceChip(
                      // Passes or defines label with Text(category.string('name')). The receiving
                      // widget, build tool or configuration reader uses that setting.
                      label: Text(category.string('name')),
                      // Passes or defines selected with _category == category.number('id'). The
                      // receiving widget, build tool or configuration reader uses that setting.
                      selected: _category == category.number('id'),
                      // Passes or defines onSelected with (_) {. The receiving widget, build tool
                      // or configuration reader uses that setting.
                      onSelected: (_) {
                        // Updates _category using category.number('id'). Later reads see this
                        // changed value.
                        _category = category.number('id');
                        // Calls or declares reload with the shown arguments. Different inputs can
                        // change its result, selection or side effects.
                        reload();
                      },
                    ),
                  ),
            ],
          ),
          // Calls or declares Row with the shown arguments. Different inputs can change its
          // result, selection or side effects.
          Row(
            // Passes or defines children with [. The receiving widget, build tool or
            // configuration reader uses that setting.
            children: [
              // Calls or declares TextButton.icon with the shown arguments. Different inputs can
              // change its result, selection or side effects.
              TextButton.icon(
                // onPressed runs when the button is pressed; null disables the button where the
                // widget supports that.
                onPressed: () {
                  // Updates _favorites using !_favorites. Later reads see this changed value.
                  _favorites = !_favorites;
                  // Calls or declares reload with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  reload();
                },
                // Passes or defines icon with Icon(_favorites ? Icons.favorite :
                // Icons.favorite_border). The receiving widget, build tool or configuration
                // reader uses that setting.
                icon: Icon(_favorites ? Icons.favorite : Icons.favorite_border),
                // Passes or defines label with const Text('Favorit saya'). The receiving widget,
                // build tool or configuration reader uses that setting.
                label: const Text('Favorit saya'),
              ),
              // Continues the surrounding declaration or expression near ),. This value or token
              // is interpreted with the adjacent lines.
              const Spacer(),
              // Calls or declares FilledButton.tonal with the shown arguments. Different inputs
              // can change its result, selection or side effects.
              FilledButton.tonal(onPressed: reload, child: const Text('Cari')),
            ],
          ),
          // Continues the surrounding declaration or expression near ),. This value or token is
          // interpreted with the adjacent lines.
          const SizedBox(height: 12),
          // Runs the following branch when products.isEmpty is satisfied. Changing the test
          // changes when this path runs.
          if (products.isEmpty)
            // Continues the surrounding declaration or expression near if (products.isEmpty).
            // This value or token is interpreted with the adjacent lines.
            const EmptyState(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Belum ada barang yang cocok.\nCoba filter lain atau jelajahi trip.',
            ),
          // Calls or declares ProductGrid with the shown arguments. Different inputs can change
          // its result, selection or side effects.
          ProductGrid(
            // session provides the shared sign-in, role and API connection for this screen.
            session: widget.session,
            // Passes or defines products with products. The receiving widget, build tool or
            // configuration reader uses that setting.
            products: products,
            // Passes or defines onReturn with reload. The receiving widget, build tool or
            // configuration reader uses that setting.
            onReturn: reload,
          ),
        ],
      );
    },
  );
}

// Lays product cards out according to the available width.
class ProductGrid extends StatelessWidget {
  // Continues the surrounding declaration or expression near class ProductGrid extends
  // StatelessWidget {. This value or token is interpreted with the adjacent lines.
  const ProductGrid({
    // Continues the surrounding declaration or expression near const ProductGrid({. This value or
    // token is interpreted with the adjacent lines.
    super.key,
    // Loads or exposes d this.session, for this file. Moving the dependency requires updating
    // this reference.
    required this.session,
    // Loads or exposes d this.products, for this file. Moving the dependency requires updating
    // this reference.
    required this.products,
    // Loads or exposes d this.onReturn, for this file. Moving the dependency requires updating
    // this reference.
    required this.onReturn,
  });
  // Continues the surrounding declaration or expression near });. This value or token is
  // interpreted with the adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final List<Json> products;
  // Continues the surrounding declaration or expression near final List<Json> products;. This
  // value or token is interpreted with the adjacent lines.
  final VoidCallback onReturn;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => LayoutBuilder(
    // Passes or defines builder with (context, constraints) => GridView.builder(. The receiving
    // widget, build tool or configuration reader uses that setting.
    builder: (context, constraints) => GridView.builder(
      // Passes or defines shrinkWrap with true. The receiving widget, build tool or configuration
      // reader uses that setting.
      shrinkWrap: true,
      // Passes or defines physics with const NeverScrollableScrollPhysics(). The receiving
      // widget, build tool or configuration reader uses that setting.
      physics: const NeverScrollableScrollPhysics(),
      // Passes or defines itemCount with products.length. The receiving widget, build tool or
      // configuration reader uses that setting.
      itemCount: products.length,
      // Passes or defines gridDelegate with SliverGridDelegateWithFixedCrossAxisCount(. The
      // receiving widget, build tool or configuration reader uses that setting.
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        // Uses two columns below 600 logical pixels and three otherwise. More columns make each card narrower.
        crossAxisCount: constraints.maxWidth < 600 ? 2 : 3,
        // Passes or defines mainAxisExtent with 174 +
        // MediaQuery.textScalerOf(context).scale(142). The receiving widget, build tool or
        // configuration reader uses that setting.
        mainAxisExtent: 174 + MediaQuery.textScalerOf(context).scale(142),
        // Passes or defines mainAxisSpacing with 12. The receiving widget, build tool or
        // configuration reader uses that setting.
        mainAxisSpacing: 12,
        // Passes or defines crossAxisSpacing with 12. The receiving widget, build tool or
        // configuration reader uses that setting.
        crossAxisSpacing: 12,
      ),
      // Passes or defines itemBuilder with (context, index) {. The receiving widget, build tool
      // or configuration reader uses that setting.
      itemBuilder: (context, index) {
        // Initializes product from products[index]. Changing that initial value changes what
        // later reads and calculations receive.
        final product = products[index];
        // Exits this function or callback with Card(. Its caller uses this return value or
        // depends on the early exit.
        return Card(
          // Passes or defines margin with EdgeInsets.zero. The receiving widget, build tool or
          // configuration reader uses that setting.
          margin: EdgeInsets.zero,
          // Passes or defines clipBehavior with Clip.antiAlias. The receiving widget, build tool
          // or configuration reader uses that setting.
          clipBehavior: Clip.antiAlias,
          // Passes or defines child with InkWell(. The receiving widget, build tool or
          // configuration reader uses that setting.
          child: InkWell(
            // Passes or defines onTap with () async {. The receiving widget, build tool or
            // configuration reader uses that setting.
            onTap: () async {
              // Runs the named operation before proceeding or schedules a widget update. Removing
              // the await or notification can leave the UI out of sync.
              await openPage(
                // Continues the surrounding declaration or expression near await openPage(. This
                // value or token is interpreted with the adjacent lines.
                context,
                // Calls or declares ProductScreen with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                ProductScreen(session: session, id: product.number('id')),
              );
              // Calls or declares onReturn with the shown arguments. Different inputs can change
              // its result, selection or side effects.
              onReturn();
            },
            // Passes or defines child with Column(. The receiving widget, build tool or
            // configuration reader uses that setting.
            child: Column(
              // Passes or defines crossAxisAlignment with CrossAxisAlignment.stretch. The
              // receiving widget, build tool or configuration reader uses that setting.
              crossAxisAlignment: CrossAxisAlignment.stretch,
              // Passes or defines children with [. The receiving widget, build tool or
              // configuration reader uses that setting.
              children: [
                // Calls or declares Photo with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Photo(session.photo(product.string('photo')), height: 150),
                // Calls or declares Padding with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                Padding(
                  // padding sets space inside the widget boundary; increasing it reduces the room
                  // available for content.
                  padding: const EdgeInsets.all(12),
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
                        // Calls or declares product.string with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        product.string('trip_name'),
                        // Passes or defines maxLines with 1. The receiving widget, build tool or
                        // configuration reader uses that setting.
                        maxLines: 1,
                        // Passes or defines overflow with TextOverflow.ellipsis. The receiving
                        // widget, build tool or configuration reader uses that setting.
                        overflow: TextOverflow.ellipsis,
                        // Passes or defines style with const TextStyle(color: teal, fontSize:
                        // 12). The receiving widget, build tool or configuration reader uses that
                        // setting.
                        style: const TextStyle(color: teal, fontSize: 12),
                      ),
                      // Continues the surrounding declaration or expression near ),. This value
                      // or token is interpreted with the adjacent lines.
                      const SizedBox(height: 6),
                      // Calls or declares Text with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      Text(
                        // Calls or declares product.string with the shown arguments. Different
                        // inputs can change its result, selection or side effects.
                        product.string('name'),
                        // Passes or defines maxLines with 2. The receiving widget, build tool or
                        // configuration reader uses that setting.
                        maxLines: 2,
                        // Passes or defines overflow with TextOverflow.ellipsis. The receiving
                        // widget, build tool or configuration reader uses that setting.
                        overflow: TextOverflow.ellipsis,
                        // Passes or defines style with const TextStyle(. The receiving widget,
                        // build tool or configuration reader uses that setting.
                        style: const TextStyle(
                          // Passes or defines fontWeight with FontWeight.w700. The receiving
                          // widget, build tool or configuration reader uses that setting.
                          fontWeight: FontWeight.w700,
                          // fontSize sets text size in logical pixels; larger type needs more
                          // space.
                          fontSize: 16,
                        ),
                      ),
                      // Continues the surrounding declaration or expression near ),. This value
                      // or token is interpreted with the adjacent lines.
                      const SizedBox(height: 8),
                      // Calls or declares Text with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      Text(
                        // Calls or declares money with the shown arguments. Different inputs can
                        // change its result, selection or side effects.
                        money(product.number('price')),
                        // Passes or defines style with const TextStyle(. The receiving widget,
                        // build tool or configuration reader uses that setting.
                        style: const TextStyle(
                          // Passes or defines fontWeight with FontWeight.w800. The receiving
                          // widget, build tool or configuration reader uses that setting.
                          fontWeight: FontWeight.w800,
                          // color sets the foreground or fill color for this element; choose
                          // enough contrast.
                          color: ink,
                        ),
                      ),
                      // Continues the surrounding declaration or expression near ),. This value
                      // or token is interpreted with the adjacent lines.
                      const SizedBox(height: 5),
                      // Calls or declares Text with the shown arguments. Different inputs can
                      // change its result, selection or side effects.
                      Text(
                        // Supplies this literal string to the surrounding expression. Changing it
                        // can alter displayed text, a URL, or a key read by another component.
                        'Stok ${product.number('stock')}',
                        // Passes or defines style with const TextStyle(fontSize: 12). The
                        // receiving widget, build tool or configuration reader uses that setting.
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

// Shows one product by ID and allows favorites and cart changes.
class ProductScreen extends StatefulWidget {
  // Continues the surrounding declaration or expression near class ProductScreen extends
  // StatefulWidget {. This value or token is interpreted with the adjacent lines.
  const ProductScreen({super.key, required this.session, required this.id});
  // Continues the surrounding declaration or expression near const ProductScreen({super.key,
  // required this.session, required this.id});. This value or token is interpreted with the
  // adjacent lines.
  final Session session;
  // Continues the surrounding declaration or expression near final Session session;. This value
  // or token is interpreted with the adjacent lines.
  final int id;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  State<ProductScreen> createState() => _ProductScreenState();
}

// Declares _ProductScreenState and its members. Changing its base type or interface changes which
// members and lifecycle methods its callers can use.
class _ProductScreenState extends State<ProductScreen> {
  // Initializes _quantity from 1. Changing that initial value changes what later reads and
  // calculations receive.
  int _quantity = 1;
  // Initializes _busy from false. Changing that initial value changes what later reads and
  // calculations receive.
  bool _busy = false;
  @override
  // Continues the surrounding declaration or expression near @override. This value or token is
  // interpreted with the adjacent lines.
  Widget build(BuildContext context) => Scaffold(
    // Passes or defines appBar with AppBar(title: const Text('Detail barang')). The receiving
    // widget, build tool or configuration reader uses that setting.
    appBar: AppBar(title: const Text('Detail barang')),
    // Passes or defines body with DataView(. The receiving widget, build tool or configuration
    // reader uses that setting.
    body: DataView(
      // Passes or defines load with () => widget.session.request('product', {'id': widget.id}).
      // The receiving widget, build tool or configuration reader uses that setting.
      load: () => widget.session.request('product', {'id': widget.id}),
      // Passes or defines builder with (value, reload) {. The receiving widget, build tool or
      // configuration reader uses that setting.
      builder: (value, reload) {
        // Initializes product from value as Json. Changing that initial value changes what later
        // reads and calculations receive.
        final product = value as Json;
        // Initializes own from product.number('owner_id') == widget.session.userId. Changing that
        // initial value changes what later reads and calculations receive.
        final own = product.number('owner_id') == widget.session.userId;
        // Initializes active from the expression below. Changing that initial value changes what
        // later reads and calculations receive.
        final active =
            // Continues the surrounding declaration or expression near final active =. This value
            // or token is interpreted with the adjacent lines.
            ['open', 'live'].contains(product.string('trip_status')) &&
            // Continues the surrounding declaration or expression near ['open',
            // 'live'].contains(product.string('trip_status')) &&. This value or token is
            // interpreted with the adjacent lines.
            product
                    // Calls or declares .string with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    .string('return_date')
                    // Calls or declares .compareTo with the shown arguments. Different inputs can
                    // change its result, selection or side effects.
                    .compareTo(
                      // Calls or declares DateTime.now with the shown arguments. Different inputs
                      // can change its result, selection or side effects.
                      DateTime.now().toIso8601String().substring(0, 10),
                    // Continues the surrounding declaration or expression near
                    // DateTime.now().toIso8601String().substring(0, 10),. This value or token is
                    // interpreted with the adjacent lines.
                    ) >=
                // Continues the surrounding declaration or expression near ) >=. This value or
                // token is interpreted with the adjacent lines.
                0;
        // Exits this function or callback with PageBody(. Its caller uses this return value or
        // depends on the early exit.
        return PageBody(
          // Passes or defines children with [. The receiving widget, build tool or configuration
          // reader uses that setting.
          children: [
            // Calls or declares ClipRRect with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            ClipRRect(
              // Passes or defines borderRadius with BorderRadius.circular(24). The receiving
              // widget, build tool or configuration reader uses that setting.
              borderRadius: BorderRadius.circular(24),
              // Passes or defines child with Photo(. The receiving widget, build tool or
              // configuration reader uses that setting.
              child: Photo(
                // Calls or declares widget.session.photo with the shown arguments. Different
                // inputs can change its result, selection or side effects.
                widget.session.photo(product.string('photo')),
                // height sets vertical size in logical pixels; increasing it takes more room.
                height: 320,
              ),
            ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const SizedBox(height: 24),
            // Calls or declares Row with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Row(
              // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving
              // widget, build tool or configuration reader uses that setting.
              crossAxisAlignment: CrossAxisAlignment.start,
              // Passes or defines children with [. The receiving widget, build tool or
              // configuration reader uses that setting.
              children: [
                // Calls or declares Expanded with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                Expanded(
                  // Passes or defines child with Text(. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  child: Text(
                    // Calls or declares product.string with the shown arguments. Different inputs
                    // can change its result, selection or side effects.
                    product.string('name'),
                    // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The
                    // receiving widget, build tool or configuration reader uses that setting.
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                // Calls or declares IconButton with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                IconButton(
                  // Passes or defines tooltip with 'Simpan favorit'. The receiving widget, build
                  // tool or configuration reader uses that setting.
                  tooltip: 'Simpan favorit',
                  // Passes or defines icon with Icon(. The receiving widget, build tool or
                  // configuration reader uses that setting.
                  icon: Icon(
                    // Calls or declares product.number with the shown arguments. Different inputs
                    // can change its result, selection or side effects.
                    product.number('favorite') == 1
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? Icons.favorite
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : Icons.favorite_border,
                    // color sets the foreground or fill color for this element; choose enough
                    // contrast.
                    color: orange,
                  ),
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
                      : () async {
                          // Runs the named operation before proceeding or schedules a widget
                          // update. Removing the await or notification can leave the UI out of
                          // sync.
                          setState(() => _busy = true);
                          // Runs the following branch when await perform(context, ( is satisfied.
                          // Changing the test changes when this path runs.
                          if (await perform(context, () async {
                            // Runs the named operation before proceeding or schedules a widget
                            // update. Removing the await or notification can leave the UI out of
                            // sync.
                            await widget.session.request('favorite', {
                              // Sets the product_id object or request field to widget.id. A
                              // renamed wire key must match the code that reads it.
                              'product_id': widget.id,
                              // Sets the enabled object or request field to
                              // product.number('favorite') != 1. A renamed wire key must match
                              // the code that reads it.
                              'enabled': product.number('favorite') != 1,
                            });
                          // Continues the surrounding declaration or expression near });. This
                          // value or token is interpreted with the adjacent lines.
                          })) {
                            // Calls or declares reload with the shown arguments. Different inputs
                            // can change its result, selection or side effects.
                            reload();
                          }
                          // Checks whether the widget/context still exists after asynchronous
                          // work. Removing the guard risks updating a disposed screen.
                          if (mounted) setState(() => _busy = false);
                        },
                ),
              ],
            ),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text(
              // Calls or declares money with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              money(product.number('price')),
              // Passes or defines style with const TextStyle(. The receiving widget, build tool
              // or configuration reader uses that setting.
              style: const TextStyle(
                // fontSize sets text size in logical pixels; larger type needs more space.
                fontSize: 24,
                // Passes or defines fontWeight with FontWeight.w800. The receiving widget, build
                // tool or configuration reader uses that setting.
                fontWeight: FontWeight.w800,
                // color sets the foreground or fill color for this element; choose enough
                // contrast.
                color: teal,
              ),
            ),
            // Continues the surrounding declaration or expression near ),. This value or token is
            // interpreted with the adjacent lines.
            const SizedBox(height: 16),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text(product.string('description')),
            // Continues the surrounding declaration or expression near
            // Text(product.string('description')),. This value or token is interpreted with the
            // adjacent lines.
            const SizedBox(height: 16),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Kategori · ${product.rows('categories').map((c) => c.string('name')).join(', ')}',
            ),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text('Stok tersedia · ${product.number('stock')}'),
            // Calls or declares ListTile with the shown arguments. Different inputs can change
            // its result, selection or side effects.
            ListTile(
              // Passes or defines contentPadding with EdgeInsets.zero. The receiving widget,
              // build tool or configuration reader uses that setting.
              contentPadding: EdgeInsets.zero,
              // Passes or defines leading with const Icon(Icons.flight_takeoff). The receiving
              // widget, build tool or configuration reader uses that setting.
              leading: const Icon(Icons.flight_takeoff),
              // Passes or defines title with Text(product.string('trip_name')). The receiving
              // widget, build tool or configuration reader uses that setting.
              title: Text(product.string('trip_name')),
              // Passes or defines subtitle with Text(. The receiving widget, build tool or
              // configuration reader uses that setting.
              subtitle: Text(
                // Supplies this literal string to the surrounding expression. Changing it can
                // alter displayed text, a URL, or a key read by another component.
                '${product.string('destination')} · ${product.string('owner_name')}',
              ),
              // Passes or defines trailing with const Icon(Icons.chevron_right). The receiving
              // widget, build tool or configuration reader uses that setting.
              trailing: const Icon(Icons.chevron_right),
              // Passes or defines onTap with () => openPage(. The receiving widget, build tool or
              // configuration reader uses that setting.
              onTap: () => openPage(
                // Continues the surrounding declaration or expression near onTap: () =>
                // openPage(. This value or token is interpreted with the adjacent lines.
                context,
                // Calls or declares TripScreen with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                TripScreen(
                  // session provides the shared sign-in, role and API connection for this screen.
                  session: widget.session,
                  // Passes or defines id with product.number('trip_id'). The receiving widget,
                  // build tool or configuration reader uses that setting.
                  id: product.number('trip_id'),
                ),
              ),
            ),
            // Runs the following branch when !widget.session.isSeller && is satisfied. Changing
            // the test changes when this path runs.
            if (!widget.session.isSeller &&
                // Continues the surrounding declaration or expression near if
                // (!widget.session.isSeller &&. This value or token is interpreted with the
                // adjacent lines.
                !own &&
                // Continues the surrounding declaration or expression near !own &&. This value or
                // token is interpreted with the adjacent lines.
                active &&
                // Calls or declares product.number with the shown arguments. Different inputs can
                // change its result, selection or side effects.
                product.number('stock') > 0) ...[
              // Calls or declares Row with the shown arguments. Different inputs can change its
              // result, selection or side effects.
              Row(
                // Passes or defines children with [. The receiving widget, build tool or
                // configuration reader uses that setting.
                children: [
                  // Calls or declares IconButton with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  IconButton(
                    // Passes or defines tooltip with 'Kurangi'. The receiving widget, build tool
                    // or configuration reader uses that setting.
                    tooltip: 'Kurangi',
                    // onPressed runs when the button is pressed; null disables the button where
                    // the widget supports that.
                    onPressed: _quantity > 1 && !_busy
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? () => setState(() => _quantity--)
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : null,
                    // Passes or defines icon with const Icon(Icons.remove). The receiving widget,
                    // build tool or configuration reader uses that setting.
                    icon: const Icon(Icons.remove),
                  ),
                  // Calls or declares Text with the shown arguments. Different inputs can change
                  // its result, selection or side effects.
                  Text('$_quantity'),
                  // Calls or declares IconButton with the shown arguments. Different inputs can
                  // change its result, selection or side effects.
                  IconButton(
                    // Passes or defines tooltip with 'Tambah'. The receiving widget, build tool
                    // or configuration reader uses that setting.
                    tooltip: 'Tambah',
                    // onPressed runs when the button is pressed; null disables the button where
                    // the widget supports that.
                    onPressed: _quantity < product.number('stock') && !_busy
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        ? () => setState(() => _quantity++)
                        // Continues the surrounding expression with this member, branch,
                        // condition or spread. Read the line with the preceding expression before
                        // changing it.
                        : null,
                    // Passes or defines icon with const Icon(Icons.add). The receiving widget,
                    // build tool or configuration reader uses that setting.
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              // Calls or declares SubmitButton with the shown arguments. Different inputs can
              // change its result, selection or side effects.
              SubmitButton(
                // Passes or defines busy with _busy. The receiving widget, build tool or
                // configuration reader uses that setting.
                busy: _busy,
                // Passes or defines label with 'Masukkan keranjang'. The receiving widget, build
                // tool or configuration reader uses that setting.
                label: 'Masukkan keranjang',
                // onPressed runs when the button is pressed; null disables the button where the
                // widget supports that.
                onPressed: () async {
                  // Runs the named operation before proceeding or schedules a widget update.
                  // Removing the await or notification can leave the UI out of sync.
                  setState(() => _busy = true);
                  // Initializes ok from await perform(context, () async {. Changing that initial
                  // value changes what later reads and calculations receive.
                  final ok = await perform(context, () async {
                    // Initializes cart from records(await widget.session.request('cart')).
                    // Changing that initial value changes what later reads and calculations
                    // receive.
                    final cart = records(await widget.session.request('cart'));
                    // Initializes existing from cart.where(. Changing that initial value changes
                    // what later reads and calculations receive.
                    final existing = cart.where(
                      // Continues the surrounding declaration or expression near final existing =
                      // cart.where(. This value or token is interpreted with the adjacent lines.
                      (p) => p.number('id') == widget.id,
                    );
                    // Runs the named operation before proceeding or schedules a widget update.
                    // Removing the await or notification can leave the UI out of sync.
                    await widget.session.request('cart_set', {
                      // Sets the product_id object or request field to widget.id. A renamed wire
                      // key must match the code that reads it.
                      'product_id': widget.id,
                      // quantity sets the number of units; zero removes a cart item and checkout
                      // rejects shortages.
                      'quantity':
                          // Continues the surrounding declaration or expression near 'quantity':.
                          // This value or token is interpreted with the adjacent lines.
                          _quantity +
                          // Continues the surrounding declaration or expression near _quantity +.
                          // This value or token is interpreted with the adjacent lines.
                          (existing.isEmpty
                              // Continues the surrounding expression with this member, branch,
                              // condition or spread. Read the line with the preceding expression
                              // before changing it.
                              ? 0
                              // Continues the surrounding expression with this member, branch,
                              // condition or spread. Read the line with the preceding expression
                              // before changing it.
                              : existing.first.number('quantity')),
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
                      // Calls or declares showMessage with the shown arguments. Different inputs
                      // can change its result, selection or side effects.
                      showMessage(context, 'Barang ditambahkan ke keranjang.');
                    }
                  }
                },
              ),
            ],
            // Continues the surrounding declaration or expression near ],. This value or token is
            // interpreted with the adjacent lines.
            const Divider(height: 40),
            // Calls or declares Text with the shown arguments. Different inputs can change its
            // result, selection or side effects.
            Text(
              // Supplies this literal string to the surrounding expression. Changing it can alter
              // displayed text, a URL, or a key read by another component.
              'Ulasan pembeli',
              // Passes or defines style with Theme.of(context).textTheme.titleLarge. The
              // receiving widget, build tool or configuration reader uses that setting.
              style: Theme.of(context).textTheme.titleLarge,
            ),
            // Runs the following branch when product.rows('reviews').isEmpty is satisfied.
            // Changing the test changes when this path runs.
            if (product.rows('reviews').isEmpty)
              // Continues the surrounding declaration or expression near if
              // (product.rows('reviews').isEmpty). This value or token is interpreted with the
              // adjacent lines.
              const Padding(
                // padding sets space inside the widget boundary; increasing it reduces the room
                // available for content.
                padding: EdgeInsets.symmetric(vertical: 16),
                // Passes or defines child with Text('Belum ada ulasan.'). The receiving widget,
                // build tool or configuration reader uses that setting.
                child: Text('Belum ada ulasan.'),
              ),
            // Continues the surrounding expression with this member, branch, condition or spread.
            // Read the line with the preceding expression before changing it.
            ...product
                // Calls or declares .rows with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                .rows('reviews')
                // Calls or declares .map with the shown arguments. Different inputs can change
                // its result, selection or side effects.
                .map(
                  // Continues the surrounding declaration or expression near .map(. This value or
                  // token is interpreted with the adjacent lines.
                  (review) => ListTile(
                    // Passes or defines contentPadding with EdgeInsets.zero. The receiving
                    // widget, build tool or configuration reader uses that setting.
                    contentPadding: EdgeInsets.zero,
                    // Passes or defines title with Text(. The receiving widget, build tool or
                    // configuration reader uses that setting.
                    title: Text(
                      // Supplies this literal string to the surrounding expression. Changing it
                      // can alter displayed text, a URL, or a key read by another component.
                      '${review.string('buyer_name')} · ${review.number('rating')}/5 ★',
                    ),
                    // Passes or defines subtitle with Text(review.string('comment')). The
                    // receiving widget, build tool or configuration reader uses that setting.
                    subtitle: Text(review.string('comment')),
                  ),
                ),
          ],
        );
      },
    ),
  );
}
