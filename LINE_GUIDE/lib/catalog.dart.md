# lib/catalog.dart

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/lib/catalog.dart)

403 original lines, including separators. Line numbers refer to the linked revision.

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
   7 | // Shows the buyer catalog; filter values determine the criteria sent to PHP.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   8 | class CatalogScreen extends StatefulWidget {
     | // Declares CatalogScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
   9 |   const CatalogScreen({super.key, required this.session});
     | // Continues the surrounding declaration or expression near class CatalogScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
  10 |   final Session session;
     | // Continues the surrounding declaration or expression near const CatalogScreen({super.key, required this.session});. This value or token is interpreted with the adjacent lines.
  11 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  12 |   State<CatalogScreen> createState() => _CatalogScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  13 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | class _CatalogScreenState extends State<CatalogScreen> {
     | // Declares _CatalogScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  16 |   final _name = TextEditingController();
     | // Initializes _name from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
  17 |   final _destination = TextEditingController();
     | // Initializes _destination from TextEditingController(). Changing that initial value changes what later reads and calculations receive.
  18 |   final _view = GlobalKey<DataViewState>();
     | // Initializes _view from GlobalKey<DataViewState>(). Changing that initial value changes what later reads and calculations receive.
  19 |   int? _category;
     | // Continues the surrounding declaration or expression near final _view = GlobalKey<DataViewState>();. This value or token is interpreted with the adjacent lines.
  20 |   bool _favorites = false;
     | // Initializes _favorites from false. Changing that initial value changes what later reads and calculations receive.
  21 |   // Fetches catalog data and category choices for the current filters.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  22 |   Future<Json> _load() async {
     | // Continues the surrounding declaration or expression near // Fetches catalog data and category choices for the current filters.. This value or token is interpreted with the adjacent lines.
  23 |     final result = await Future.wait([
     | // Waits for the listed futures together; their input order determines the result indexes.
  24 |       widget.session.request('categories'),
     | // Calls or declares widget.session.request with the shown arguments. Different inputs can change its result, selection or side effects.
  25 |       widget.session.request('catalog', {
     | // Calls or declares widget.session.request with the shown arguments. Different inputs can change its result, selection or side effects.
  26 |         'name': _name.text,
     | // Sets the name object or request field to _name.text. A renamed wire key must match the code that reads it.
  27 |         'destination': _destination.text,
     | // Sets the destination object or request field to _destination.text. A renamed wire key must match the code that reads it.
  28 |         'category_id': _category,
     | // Sets the category_id object or request field to _category. A renamed wire key must match the code that reads it.
  29 |         'favorites': _favorites,
     | // Sets the favorites object or request field to _favorites. A renamed wire key must match the code that reads it.
  30 |       }),
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  31 |     ]);
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  32 |     return {'categories': result[0], 'products': result[1]};
     | // Exits this function or callback with {'categories': result[0], 'products': result[1]}. Its caller uses this return value or depends on the early exit.
  33 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  34 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  35 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  36 |   void dispose() {
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
  37 |     _name.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
  38 |     _destination.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
  39 |     super.dispose();
     | // Releases the named controller, timer or parent resources. Removing cleanup may keep callbacks or resources alive after leaving a screen.
  40 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  41 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  42 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
  43 |   Widget build(BuildContext context) => DataView(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
  44 |     key: _view,
     | // key identifies the widget or operation for its caller; changing it can reset widget state or break a retry.
  45 |     load: _load,
     | // Passes or defines load with _load. The receiving widget, build tool or configuration reader uses that setting.
  46 |     builder: (value, reload) {
     | // Passes or defines builder with (value, reload) {. The receiving widget, build tool or configuration reader uses that setting.
  47 |       final data = value as Json;
     | // Initializes data from value as Json. Changing that initial value changes what later reads and calculations receive.
  48 |       final products = data.rows('products');
     | // Initializes products from data.rows('products'). Changing that initial value changes what later reads and calculations receive.
  49 |       return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
  50 |         children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  51 |           const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near children: [. This value or token is interpreted with the adjacent lines.
  52 |           Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
  53 |             'Mau titip apa\nhari ini?',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  54 |             style: Theme.of(context).textTheme.headlineLarge,
     | // Passes or defines style with Theme.of(context).textTheme.headlineLarge. The receiving widget, build tool or configuration reader uses that setting.
  55 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  56 |           const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  57 |           const Text(
     | // Continues the surrounding declaration or expression near const SizedBox(height: 12),. This value or token is interpreted with the adjacent lines.
  58 |             'Temukan barang dari trip yang sedang aktif.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  59 |             style: TextStyle(color: teal, fontSize: 16),
     | // Passes or defines style with TextStyle(color: teal, fontSize: 16). The receiving widget, build tool or configuration reader uses that setting.
  60 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  61 |           const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  62 |           TextField(
     | // Calls or declares TextField with the shown arguments. Different inputs can change its result, selection or side effects.
  63 |             controller: _name,
     | // controller connects the field to its saved input; using another controller reads or edits a different value.
  64 |             onSubmitted: (_) => reload(),
     | // onSubmitted runs when the keyboard submits the input; changing it changes that keyboard action.
  65 |             decoration: const InputDecoration(
     | // Passes or defines decoration with const InputDecoration(. The receiving widget, build tool or configuration reader uses that setting.
  66 |               labelText: 'Nama barang',
     | // Passes or defines labelText with 'Nama barang'. The receiving widget, build tool or configuration reader uses that setting.
  67 |               prefixIcon: Icon(Icons.search),
     | // Passes or defines prefixIcon with Icon(Icons.search). The receiving widget, build tool or configuration reader uses that setting.
  68 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  69 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  70 |           const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  71 |           TextField(
     | // Calls or declares TextField with the shown arguments. Different inputs can change its result, selection or side effects.
  72 |             controller: _destination,
     | // controller connects the field to its saved input; using another controller reads or edits a different value.
  73 |             onSubmitted: (_) => reload(),
     | // onSubmitted runs when the keyboard submits the input; changing it changes that keyboard action.
  74 |             decoration: const InputDecoration(
     | // Passes or defines decoration with const InputDecoration(. The receiving widget, build tool or configuration reader uses that setting.
  75 |               labelText: 'Nama trip atau destinasi',
     | // Passes or defines labelText with 'Nama trip atau destinasi'. The receiving widget, build tool or configuration reader uses that setting.
  76 |               prefixIcon: Icon(Icons.place_outlined),
     | // Passes or defines prefixIcon with Icon(Icons.place_outlined). The receiving widget, build tool or configuration reader uses that setting.
  77 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  78 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  79 |           const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
  80 |           Wrap(
     | // Calls or declares Wrap with the shown arguments. Different inputs can change its result, selection or side effects.
  81 |             spacing: 8,
     | // spacing sets the gap between items; increasing it fits fewer items in a row.
  82 |             runSpacing: 8,
     | // Passes or defines runSpacing with 8. The receiving widget, build tool or configuration reader uses that setting.
  83 |             children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
  84 |               ChoiceChip(
     | // Calls or declares ChoiceChip with the shown arguments. Different inputs can change its result, selection or side effects.
  85 |                 label: const Text('Semua'),
     | // Passes or defines label with const Text('Semua'). The receiving widget, build tool or configuration reader uses that setting.
  86 |                 selected: _category == null,
     | // Passes or defines selected with _category == null. The receiving widget, build tool or configuration reader uses that setting.
  87 |                 onSelected: (_) {
     | // Passes or defines onSelected with (_) {. The receiving widget, build tool or configuration reader uses that setting.
  88 |                   _category = null;
     | // Updates _category using null. Later reads see this changed value.
  89 |                   reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
  90 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  91 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  92 |               ...data
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  93 |                   .rows('categories')
     | // Calls or declares .rows with the shown arguments. Different inputs can change its result, selection or side effects.
  94 |                   .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
  95 |                     (category) => ChoiceChip(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
  96 |                       label: Text(category.string('name')),
     | // Passes or defines label with Text(category.string('name')). The receiving widget, build tool or configuration reader uses that setting.
  97 |                       selected: _category == category.number('id'),
     | // Passes or defines selected with _category == category.number('id'). The receiving widget, build tool or configuration reader uses that setting.
  98 |                       onSelected: (_) {
     | // Passes or defines onSelected with (_) {. The receiving widget, build tool or configuration reader uses that setting.
  99 |                         _category = category.number('id');
     | // Updates _category using category.number('id'). Later reads see this changed value.
 100 |                         reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 101 |                       },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 102 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 103 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 104 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 105 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 106 |           Row(
     | // Calls or declares Row with the shown arguments. Different inputs can change its result, selection or side effects.
 107 |             children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 108 |               TextButton.icon(
     | // Calls or declares TextButton.icon with the shown arguments. Different inputs can change its result, selection or side effects.
 109 |                 onPressed: () {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 110 |                   _favorites = !_favorites;
     | // Updates _favorites using !_favorites. Later reads see this changed value.
 111 |                   reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 112 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 113 |                 icon: Icon(_favorites ? Icons.favorite : Icons.favorite_border),
     | // Passes or defines icon with Icon(_favorites ? Icons.favorite : Icons.favorite_border). The receiving widget, build tool or configuration reader uses that setting.
 114 |                 label: const Text('Favorit saya'),
     | // Passes or defines label with const Text('Favorit saya'). The receiving widget, build tool or configuration reader uses that setting.
 115 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 116 |               const Spacer(),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 117 |               FilledButton.tonal(onPressed: reload, child: const Text('Cari')),
     | // Calls or declares FilledButton.tonal with the shown arguments. Different inputs can change its result, selection or side effects.
 118 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 119 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 120 |           const SizedBox(height: 12),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 121 |           if (products.isEmpty)
     | // Runs the following branch when products.isEmpty is satisfied. Changing the test changes when this path runs.
 122 |             const EmptyState(
     | // Continues the surrounding declaration or expression near if (products.isEmpty). This value or token is interpreted with the adjacent lines.
 123 |               'Belum ada barang yang cocok.\nCoba filter lain atau jelajahi trip.',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 124 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 125 |           ProductGrid(
     | // Calls or declares ProductGrid with the shown arguments. Different inputs can change its result, selection or side effects.
 126 |             session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 127 |             products: products,
     | // Passes or defines products with products. The receiving widget, build tool or configuration reader uses that setting.
 128 |             onReturn: reload,
     | // Passes or defines onReturn with reload. The receiving widget, build tool or configuration reader uses that setting.
 129 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 130 |         ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 131 |       );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 132 |     },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 133 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 134 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 135 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 136 | // Lays product cards out according to the available width.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 137 | class ProductGrid extends StatelessWidget {
     | // Declares ProductGrid and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 138 |   const ProductGrid({
     | // Continues the surrounding declaration or expression near class ProductGrid extends StatelessWidget {. This value or token is interpreted with the adjacent lines.
 139 |     super.key,
     | // Continues the surrounding declaration or expression near const ProductGrid({. This value or token is interpreted with the adjacent lines.
 140 |     required this.session,
     | // Loads or exposes d this.session, for this file. Moving the dependency requires updating this reference.
 141 |     required this.products,
     | // Loads or exposes d this.products, for this file. Moving the dependency requires updating this reference.
 142 |     required this.onReturn,
     | // Loads or exposes d this.onReturn, for this file. Moving the dependency requires updating this reference.
 143 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 144 |   final Session session;
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 145 |   final List<Json> products;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 146 |   final VoidCallback onReturn;
     | // Continues the surrounding declaration or expression near final List<Json> products;. This value or token is interpreted with the adjacent lines.
 147 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 148 |   Widget build(BuildContext context) => LayoutBuilder(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 149 |     builder: (context, constraints) => GridView.builder(
     | // Passes or defines builder with (context, constraints) => GridView.builder(. The receiving widget, build tool or configuration reader uses that setting.
 150 |       shrinkWrap: true,
     | // Passes or defines shrinkWrap with true. The receiving widget, build tool or configuration reader uses that setting.
 151 |       physics: const NeverScrollableScrollPhysics(),
     | // Passes or defines physics with const NeverScrollableScrollPhysics(). The receiving widget, build tool or configuration reader uses that setting.
 152 |       itemCount: products.length,
     | // Passes or defines itemCount with products.length. The receiving widget, build tool or configuration reader uses that setting.
 153 |       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
     | // Passes or defines gridDelegate with SliverGridDelegateWithFixedCrossAxisCount(. The receiving widget, build tool or configuration reader uses that setting.
 154 |         // Uses two columns below 600 logical pixels and three otherwise. More columns make each card narrower.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 155 |         crossAxisCount: constraints.maxWidth < 600 ? 2 : 3,
     | // crossAxisCount selects the number of columns. Extra columns reduce the width available to each card.
 156 |         mainAxisExtent: 174 + MediaQuery.textScalerOf(context).scale(142),
     | // Passes or defines mainAxisExtent with 174 + MediaQuery.textScalerOf(context).scale(142). The receiving widget, build tool or configuration reader uses that setting.
 157 |         mainAxisSpacing: 12,
     | // Passes or defines mainAxisSpacing with 12. The receiving widget, build tool or configuration reader uses that setting.
 158 |         crossAxisSpacing: 12,
     | // Passes or defines crossAxisSpacing with 12. The receiving widget, build tool or configuration reader uses that setting.
 159 |       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 160 |       itemBuilder: (context, index) {
     | // Passes or defines itemBuilder with (context, index) {. The receiving widget, build tool or configuration reader uses that setting.
 161 |         final product = products[index];
     | // Initializes product from products[index]. Changing that initial value changes what later reads and calculations receive.
 162 |         return Card(
     | // Exits this function or callback with Card(. Its caller uses this return value or depends on the early exit.
 163 |           margin: EdgeInsets.zero,
     | // Passes or defines margin with EdgeInsets.zero. The receiving widget, build tool or configuration reader uses that setting.
 164 |           clipBehavior: Clip.antiAlias,
     | // Passes or defines clipBehavior with Clip.antiAlias. The receiving widget, build tool or configuration reader uses that setting.
 165 |           child: InkWell(
     | // Passes or defines child with InkWell(. The receiving widget, build tool or configuration reader uses that setting.
 166 |             onTap: () async {
     | // Passes or defines onTap with () async {. The receiving widget, build tool or configuration reader uses that setting.
 167 |               await openPage(
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 168 |                 context,
     | // Continues the surrounding declaration or expression near await openPage(. This value or token is interpreted with the adjacent lines.
 169 |                 ProductScreen(session: session, id: product.number('id')),
     | // Calls or declares ProductScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 170 |               );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 171 |               onReturn();
     | // Calls or declares onReturn with the shown arguments. Different inputs can change its result, selection or side effects.
 172 |             },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 173 |             child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 174 |               crossAxisAlignment: CrossAxisAlignment.stretch,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.stretch. The receiving widget, build tool or configuration reader uses that setting.
 175 |               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 176 |                 Photo(session.photo(product.string('photo')), height: 150),
     | // Calls or declares Photo with the shown arguments. Different inputs can change its result, selection or side effects.
 177 |                 Padding(
     | // Calls or declares Padding with the shown arguments. Different inputs can change its result, selection or side effects.
 178 |                   padding: const EdgeInsets.all(12),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 179 |                   child: Column(
     | // Passes or defines child with Column(. The receiving widget, build tool or configuration reader uses that setting.
 180 |                     crossAxisAlignment: CrossAxisAlignment.start,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving widget, build tool or configuration reader uses that setting.
 181 |                     children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 182 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 183 |                         product.string('trip_name'),
     | // Calls or declares product.string with the shown arguments. Different inputs can change its result, selection or side effects.
 184 |                         maxLines: 1,
     | // Passes or defines maxLines with 1. The receiving widget, build tool or configuration reader uses that setting.
 185 |                         overflow: TextOverflow.ellipsis,
     | // Passes or defines overflow with TextOverflow.ellipsis. The receiving widget, build tool or configuration reader uses that setting.
 186 |                         style: const TextStyle(color: teal, fontSize: 12),
     | // Passes or defines style with const TextStyle(color: teal, fontSize: 12). The receiving widget, build tool or configuration reader uses that setting.
 187 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 188 |                       const SizedBox(height: 6),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 189 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 190 |                         product.string('name'),
     | // Calls or declares product.string with the shown arguments. Different inputs can change its result, selection or side effects.
 191 |                         maxLines: 2,
     | // Passes or defines maxLines with 2. The receiving widget, build tool or configuration reader uses that setting.
 192 |                         overflow: TextOverflow.ellipsis,
     | // Passes or defines overflow with TextOverflow.ellipsis. The receiving widget, build tool or configuration reader uses that setting.
 193 |                         style: const TextStyle(
     | // Passes or defines style with const TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
 194 |                           fontWeight: FontWeight.w700,
     | // Passes or defines fontWeight with FontWeight.w700. The receiving widget, build tool or configuration reader uses that setting.
 195 |                           fontSize: 16,
     | // fontSize sets text size in logical pixels; larger type needs more space.
 196 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 197 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 198 |                       const SizedBox(height: 8),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 199 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 200 |                         money(product.number('price')),
     | // Calls or declares money with the shown arguments. Different inputs can change its result, selection or side effects.
 201 |                         style: const TextStyle(
     | // Passes or defines style with const TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
 202 |                           fontWeight: FontWeight.w800,
     | // Passes or defines fontWeight with FontWeight.w800. The receiving widget, build tool or configuration reader uses that setting.
 203 |                           color: ink,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 204 |                         ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 205 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 206 |                       const SizedBox(height: 5),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 207 |                       Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 208 |                         'Stok ${product.number('stock')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 209 |                         style: const TextStyle(fontSize: 12),
     | // Passes or defines style with const TextStyle(fontSize: 12). The receiving widget, build tool or configuration reader uses that setting.
 210 |                       ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 211 |                     ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 212 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 213 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 214 |               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 215 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 216 |           ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 217 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 218 |       },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 219 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 220 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 221 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 222 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 223 | // Shows one product by ID and allows favorites and cart changes.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 224 | class ProductScreen extends StatefulWidget {
     | // Declares ProductScreen and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 225 |   const ProductScreen({super.key, required this.session, required this.id});
     | // Continues the surrounding declaration or expression near class ProductScreen extends StatefulWidget {. This value or token is interpreted with the adjacent lines.
 226 |   final Session session;
     | // Continues the surrounding declaration or expression near const ProductScreen({super.key, required this.session, required this.id});. This value or token is interpreted with the adjacent lines.
 227 |   final int id;
     | // Continues the surrounding declaration or expression near final Session session;. This value or token is interpreted with the adjacent lines.
 228 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 229 |   State<ProductScreen> createState() => _ProductScreenState();
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 230 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 231 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 232 | class _ProductScreenState extends State<ProductScreen> {
     | // Declares _ProductScreenState and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
 233 |   int _quantity = 1;
     | // Initializes _quantity from 1. Changing that initial value changes what later reads and calculations receive.
 234 |   bool _busy = false;
     | // Initializes _busy from false. Changing that initial value changes what later reads and calculations receive.
 235 |   @override
     | // Marks the following declaration for Flutter, Dart analysis or the Apple runtime. Changing it can affect declaration checks or application entry.
 236 |   Widget build(BuildContext context) => Scaffold(
     | // Continues the surrounding declaration or expression near @override. This value or token is interpreted with the adjacent lines.
 237 |     appBar: AppBar(title: const Text('Detail barang')),
     | // Passes or defines appBar with AppBar(title: const Text('Detail barang')). The receiving widget, build tool or configuration reader uses that setting.
 238 |     body: DataView(
     | // Passes or defines body with DataView(. The receiving widget, build tool or configuration reader uses that setting.
 239 |       load: () => widget.session.request('product', {'id': widget.id}),
     | // Passes or defines load with () => widget.session.request('product', {'id': widget.id}). The receiving widget, build tool or configuration reader uses that setting.
 240 |       builder: (value, reload) {
     | // Passes or defines builder with (value, reload) {. The receiving widget, build tool or configuration reader uses that setting.
 241 |         final product = value as Json;
     | // Initializes product from value as Json. Changing that initial value changes what later reads and calculations receive.
 242 |         final own = product.number('owner_id') == widget.session.userId;
     | // Initializes own from product.number('owner_id') == widget.session.userId. Changing that initial value changes what later reads and calculations receive.
 243 |         final active =
     | // Initializes active from the expression below. Changing that initial value changes what later reads and calculations receive.
 244 |             ['open', 'live'].contains(product.string('trip_status')) &&
     | // Continues the surrounding declaration or expression near final active =. This value or token is interpreted with the adjacent lines.
 245 |             product
     | // Continues the surrounding declaration or expression near ['open', 'live'].contains(product.string('trip_status')) &&. This value or token is interpreted with the adjacent lines.
 246 |                     .string('return_date')
     | // Calls or declares .string with the shown arguments. Different inputs can change its result, selection or side effects.
 247 |                     .compareTo(
     | // Calls or declares .compareTo with the shown arguments. Different inputs can change its result, selection or side effects.
 248 |                       DateTime.now().toIso8601String().substring(0, 10),
     | // Calls or declares DateTime.now with the shown arguments. Different inputs can change its result, selection or side effects.
 249 |                     ) >=
     | // Continues the surrounding declaration or expression near DateTime.now().toIso8601String().substring(0, 10),. This value or token is interpreted with the adjacent lines.
 250 |                 0;
     | // Continues the surrounding declaration or expression near ) >=. This value or token is interpreted with the adjacent lines.
 251 |         return PageBody(
     | // Exits this function or callback with PageBody(. Its caller uses this return value or depends on the early exit.
 252 |           children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 253 |             ClipRRect(
     | // Calls or declares ClipRRect with the shown arguments. Different inputs can change its result, selection or side effects.
 254 |               borderRadius: BorderRadius.circular(24),
     | // Passes or defines borderRadius with BorderRadius.circular(24). The receiving widget, build tool or configuration reader uses that setting.
 255 |               child: Photo(
     | // Passes or defines child with Photo(. The receiving widget, build tool or configuration reader uses that setting.
 256 |                 widget.session.photo(product.string('photo')),
     | // Calls or declares widget.session.photo with the shown arguments. Different inputs can change its result, selection or side effects.
 257 |                 height: 320,
     | // height sets vertical size in logical pixels; increasing it takes more room.
 258 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 259 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 260 |             const SizedBox(height: 24),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 261 |             Row(
     | // Calls or declares Row with the shown arguments. Different inputs can change its result, selection or side effects.
 262 |               crossAxisAlignment: CrossAxisAlignment.start,
     | // Passes or defines crossAxisAlignment with CrossAxisAlignment.start. The receiving widget, build tool or configuration reader uses that setting.
 263 |               children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 264 |                 Expanded(
     | // Calls or declares Expanded with the shown arguments. Different inputs can change its result, selection or side effects.
 265 |                   child: Text(
     | // Passes or defines child with Text(. The receiving widget, build tool or configuration reader uses that setting.
 266 |                     product.string('name'),
     | // Calls or declares product.string with the shown arguments. Different inputs can change its result, selection or side effects.
 267 |                     style: Theme.of(context).textTheme.headlineSmall,
     | // Passes or defines style with Theme.of(context).textTheme.headlineSmall. The receiving widget, build tool or configuration reader uses that setting.
 268 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 269 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 270 |                 IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
 271 |                   tooltip: 'Simpan favorit',
     | // Passes or defines tooltip with 'Simpan favorit'. The receiving widget, build tool or configuration reader uses that setting.
 272 |                   icon: Icon(
     | // Passes or defines icon with Icon(. The receiving widget, build tool or configuration reader uses that setting.
 273 |                     product.number('favorite') == 1
     | // Calls or declares product.number with the shown arguments. Different inputs can change its result, selection or side effects.
 274 |                         ? Icons.favorite
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 275 |                         : Icons.favorite_border,
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 276 |                     color: orange,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 277 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 278 |                   onPressed: _busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 279 |                       ? null
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 280 |                       : () async {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 281 |                           setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 282 |                           if (await perform(context, () async {
     | // Runs the following branch when await perform(context, ( is satisfied. Changing the test changes when this path runs.
 283 |                             await widget.session.request('favorite', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 284 |                               'product_id': widget.id,
     | // Sets the product_id object or request field to widget.id. A renamed wire key must match the code that reads it.
 285 |                               'enabled': product.number('favorite') != 1,
     | // Sets the enabled object or request field to product.number('favorite') != 1. A renamed wire key must match the code that reads it.
 286 |                             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 287 |                           })) {
     | // Continues the surrounding declaration or expression near });. This value or token is interpreted with the adjacent lines.
 288 |                             reload();
     | // Calls or declares reload with the shown arguments. Different inputs can change its result, selection or side effects.
 289 |                           }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 290 |                           if (mounted) setState(() => _busy = false);
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 291 |                         },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 292 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 293 |               ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 294 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 295 |             Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 296 |               money(product.number('price')),
     | // Calls or declares money with the shown arguments. Different inputs can change its result, selection or side effects.
 297 |               style: const TextStyle(
     | // Passes or defines style with const TextStyle(. The receiving widget, build tool or configuration reader uses that setting.
 298 |                 fontSize: 24,
     | // fontSize sets text size in logical pixels; larger type needs more space.
 299 |                 fontWeight: FontWeight.w800,
     | // Passes or defines fontWeight with FontWeight.w800. The receiving widget, build tool or configuration reader uses that setting.
 300 |                 color: teal,
     | // color sets the foreground or fill color for this element; choose enough contrast.
 301 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 302 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 303 |             const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near ),. This value or token is interpreted with the adjacent lines.
 304 |             Text(product.string('description')),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 305 |             const SizedBox(height: 16),
     | // Continues the surrounding declaration or expression near Text(product.string('description')),. This value or token is interpreted with the adjacent lines.
 306 |             Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 307 |               'Kategori · ${product.rows('categories').map((c) => c.string('name')).join(', ')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 308 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 309 |             Text('Stok tersedia · ${product.number('stock')}'),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 310 |             ListTile(
     | // Calls or declares ListTile with the shown arguments. Different inputs can change its result, selection or side effects.
 311 |               contentPadding: EdgeInsets.zero,
     | // Passes or defines contentPadding with EdgeInsets.zero. The receiving widget, build tool or configuration reader uses that setting.
 312 |               leading: const Icon(Icons.flight_takeoff),
     | // Passes or defines leading with const Icon(Icons.flight_takeoff). The receiving widget, build tool or configuration reader uses that setting.
 313 |               title: Text(product.string('trip_name')),
     | // Passes or defines title with Text(product.string('trip_name')). The receiving widget, build tool or configuration reader uses that setting.
 314 |               subtitle: Text(
     | // Passes or defines subtitle with Text(. The receiving widget, build tool or configuration reader uses that setting.
 315 |                 '${product.string('destination')} · ${product.string('owner_name')}',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 316 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 317 |               trailing: const Icon(Icons.chevron_right),
     | // Passes or defines trailing with const Icon(Icons.chevron_right). The receiving widget, build tool or configuration reader uses that setting.
 318 |               onTap: () => openPage(
     | // Passes or defines onTap with () => openPage(. The receiving widget, build tool or configuration reader uses that setting.
 319 |                 context,
     | // Continues the surrounding declaration or expression near onTap: () => openPage(. This value or token is interpreted with the adjacent lines.
 320 |                 TripScreen(
     | // Calls or declares TripScreen with the shown arguments. Different inputs can change its result, selection or side effects.
 321 |                   session: widget.session,
     | // session provides the shared sign-in, role and API connection for this screen.
 322 |                   id: product.number('trip_id'),
     | // Passes or defines id with product.number('trip_id'). The receiving widget, build tool or configuration reader uses that setting.
 323 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 324 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 325 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 326 |             if (!widget.session.isSeller &&
     | // Runs the following branch when !widget.session.isSeller && is satisfied. Changing the test changes when this path runs.
 327 |                 !own &&
     | // Continues the surrounding declaration or expression near if (!widget.session.isSeller &&. This value or token is interpreted with the adjacent lines.
 328 |                 active &&
     | // Continues the surrounding declaration or expression near !own &&. This value or token is interpreted with the adjacent lines.
 329 |                 product.number('stock') > 0) ...[
     | // Calls or declares product.number with the shown arguments. Different inputs can change its result, selection or side effects.
 330 |               Row(
     | // Calls or declares Row with the shown arguments. Different inputs can change its result, selection or side effects.
 331 |                 children: [
     | // Passes or defines children with [. The receiving widget, build tool or configuration reader uses that setting.
 332 |                   IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
 333 |                     tooltip: 'Kurangi',
     | // Passes or defines tooltip with 'Kurangi'. The receiving widget, build tool or configuration reader uses that setting.
 334 |                     onPressed: _quantity > 1 && !_busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 335 |                         ? () => setState(() => _quantity--)
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 336 |                         : null,
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 337 |                     icon: const Icon(Icons.remove),
     | // Passes or defines icon with const Icon(Icons.remove). The receiving widget, build tool or configuration reader uses that setting.
 338 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 339 |                   Text('$_quantity'),
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 340 |                   IconButton(
     | // Calls or declares IconButton with the shown arguments. Different inputs can change its result, selection or side effects.
 341 |                     tooltip: 'Tambah',
     | // Passes or defines tooltip with 'Tambah'. The receiving widget, build tool or configuration reader uses that setting.
 342 |                     onPressed: _quantity < product.number('stock') && !_busy
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 343 |                         ? () => setState(() => _quantity++)
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 344 |                         : null,
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 345 |                     icon: const Icon(Icons.add),
     | // Passes or defines icon with const Icon(Icons.add). The receiving widget, build tool or configuration reader uses that setting.
 346 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 347 |                 ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 348 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 349 |               SubmitButton(
     | // Calls or declares SubmitButton with the shown arguments. Different inputs can change its result, selection or side effects.
 350 |                 busy: _busy,
     | // Passes or defines busy with _busy. The receiving widget, build tool or configuration reader uses that setting.
 351 |                 label: 'Masukkan keranjang',
     | // Passes or defines label with 'Masukkan keranjang'. The receiving widget, build tool or configuration reader uses that setting.
 352 |                 onPressed: () async {
     | // onPressed runs when the button is pressed; null disables the button where the widget supports that.
 353 |                   setState(() => _busy = true);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 354 |                   final ok = await perform(context, () async {
     | // Initializes ok from await perform(context, () async {. Changing that initial value changes what later reads and calculations receive.
 355 |                     final cart = records(await widget.session.request('cart'));
     | // Initializes cart from records(await widget.session.request('cart')). Changing that initial value changes what later reads and calculations receive.
 356 |                     final existing = cart.where(
     | // Initializes existing from cart.where(. Changing that initial value changes what later reads and calculations receive.
 357 |                       (p) => p.number('id') == widget.id,
     | // Continues the surrounding declaration or expression near final existing = cart.where(. This value or token is interpreted with the adjacent lines.
 358 |                     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 359 |                     await widget.session.request('cart_set', {
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 360 |                       'product_id': widget.id,
     | // Sets the product_id object or request field to widget.id. A renamed wire key must match the code that reads it.
 361 |                       'quantity':
     | // quantity sets the number of units; zero removes a cart item and checkout rejects shortages.
 362 |                           _quantity +
     | // Continues the surrounding declaration or expression near 'quantity':. This value or token is interpreted with the adjacent lines.
 363 |                           (existing.isEmpty
     | // Continues the surrounding declaration or expression near _quantity +. This value or token is interpreted with the adjacent lines.
 364 |                               ? 0
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 365 |                               : existing.first.number('quantity')),
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 366 |                     });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 367 |                   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 368 |                   if (mounted && context.mounted) {
     | // Checks whether the widget/context still exists after asynchronous work. Removing the guard risks updating a disposed screen.
 369 |                     setState(() => _busy = false);
     | // Runs the named operation before proceeding or schedules a widget update. Removing the await or notification can leave the UI out of sync.
 370 |                     if (ok) {
     | // Runs the following branch when ok is satisfied. Changing the test changes when this path runs.
 371 |                       showMessage(context, 'Barang ditambahkan ke keranjang.');
     | // Calls or declares showMessage with the shown arguments. Different inputs can change its result, selection or side effects.
 372 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 373 |                   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 374 |                 },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 375 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 376 |             ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 377 |             const Divider(height: 40),
     | // Continues the surrounding declaration or expression near ],. This value or token is interpreted with the adjacent lines.
 378 |             Text(
     | // Calls or declares Text with the shown arguments. Different inputs can change its result, selection or side effects.
 379 |               'Ulasan pembeli',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 380 |               style: Theme.of(context).textTheme.titleLarge,
     | // Passes or defines style with Theme.of(context).textTheme.titleLarge. The receiving widget, build tool or configuration reader uses that setting.
 381 |             ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 382 |             if (product.rows('reviews').isEmpty)
     | // Runs the following branch when product.rows('reviews').isEmpty is satisfied. Changing the test changes when this path runs.
 383 |               const Padding(
     | // Continues the surrounding declaration or expression near if (product.rows('reviews').isEmpty). This value or token is interpreted with the adjacent lines.
 384 |                 padding: EdgeInsets.symmetric(vertical: 16),
     | // padding sets space inside the widget boundary; increasing it reduces the room available for content.
 385 |                 child: Text('Belum ada ulasan.'),
     | // Passes or defines child with Text('Belum ada ulasan.'). The receiving widget, build tool or configuration reader uses that setting.
 386 |               ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 387 |             ...product
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 388 |                 .rows('reviews')
     | // Calls or declares .rows with the shown arguments. Different inputs can change its result, selection or side effects.
 389 |                 .map(
     | // Calls or declares .map with the shown arguments. Different inputs can change its result, selection or side effects.
 390 |                   (review) => ListTile(
     | // Continues the surrounding declaration or expression near .map(. This value or token is interpreted with the adjacent lines.
 391 |                     contentPadding: EdgeInsets.zero,
     | // Passes or defines contentPadding with EdgeInsets.zero. The receiving widget, build tool or configuration reader uses that setting.
 392 |                     title: Text(
     | // Passes or defines title with Text(. The receiving widget, build tool or configuration reader uses that setting.
 393 |                       '${review.string('buyer_name')} · ${review.number('rating')}/5 ★',
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 394 |                     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 395 |                     subtitle: Text(review.string('comment')),
     | // Passes or defines subtitle with Text(review.string('comment')). The receiving widget, build tool or configuration reader uses that setting.
 396 |                   ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 397 |                 ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 398 |           ],
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 399 |         );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 400 |       },
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 401 |     ),
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 402 |   );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 403 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
