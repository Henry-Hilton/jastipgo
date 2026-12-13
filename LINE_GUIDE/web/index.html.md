# web/index.html

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/web/index.html)

50 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <!DOCTYPE html>
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 | <!-- Indonesian language hint for assistive technology and browsers. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   3 | <html lang="id">
     | // Defines the html element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   4 | <head>
     | // Defines the head element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
   5 |   <!--
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 |     If you are serving your web app in a path other than the root, change the
     | // Continues the surrounding declaration or expression near <!--. This value or token is interpreted with the adjacent lines.
   7 |     href value below to reflect the base path you are serving from.
     | // Continues the surrounding declaration or expression near If you are serving your web app in a path other than the root, change the. This value or token is interpreted with the adjacent lines.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 |     The path provided below has to start and end with a slash "/" in order for
     | // Provides The path provided below has to start and end with a slash "/" in order for to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  10 |     it to work correctly.
     | // Continues the surrounding declaration or expression near The path provided below has to start and end with a slash "/" in order for. This value or token is interpreted with the adjacent lines.
  11 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  12 |     For more details:
     | // Provides For more details: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  13 |     * https://developer.mozilla.org/en-US/docs/Web/HTML/Element/base
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 |     This is a placeholder for base href that will be replaced by the value of
     | // Provides This is a placeholder for base href that will be replaced by the value of to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  16 |     the `--base-href` argument provided to `flutter build`.
     | // Continues the surrounding declaration or expression near This is a placeholder for base href that will be replaced by the value of. This value or token is interpreted with the adjacent lines.
  17 |   -->
     | // Continues the surrounding declaration or expression near the `--base-href` argument provided to `flutter build`.. This value or token is interpreted with the adjacent lines.
  18 |   <base href="$FLUTTER_BASE_HREF">
     | // Defines the base element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  19 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  20 |   <!-- UTF-8 decoding preserves Indonesian text and punctuation. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 |   <meta charset="UTF-8">
     | // Defines the meta element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  22 |   <meta content="IE=Edge" http-equiv="X-UA-Compatible">
     | // Defines the meta element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  23 |   <meta name="description" content="JasTipGo - titip barang, jelajahi open trip, dan lacak perjalanan.">
     | // Defines the meta element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  24 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  25 |   <!-- iOS meta tags & icons -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  26 |   <meta name="mobile-web-app-capable" content="yes">
     | // Defines the meta element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  27 |   <meta name="apple-mobile-web-app-status-bar-style" content="black">
     | // Defines the meta element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  28 |   <meta name="apple-mobile-web-app-title" content="JasTipGo">
     | // Defines the meta element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  29 |   <link rel="apple-touch-icon" href="icons/Icon-192.png">
     | // Defines the link element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  30 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  31 |   <!-- Favicon -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 |   <link rel="icon" type="image/png" href="favicon.png"/>
     | // Defines the link element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  33 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  34 |   <title>JasTipGo</title>
     | // Defines the title element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  35 |   <!-- Points to the app installation metadata and icon list. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  36 |   <link rel="manifest" href="manifest.json">
     | // Defines the link element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  37 | </head>
     | // Closes the head element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  38 | <body>
     | // Defines the body element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  39 |   <!--
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 |     You can customize the "flutter_bootstrap.js" script.
     | // Continues the surrounding declaration or expression near <!--. This value or token is interpreted with the adjacent lines.
  41 |     This is useful to provide a custom configuration to the Flutter loader
     | // Continues the surrounding declaration or expression near You can customize the "flutter_bootstrap.js" script.. This value or token is interpreted with the adjacent lines.
  42 |     or to give the user feedback during the initialization process.
     | // Continues the surrounding declaration or expression near This is useful to provide a custom configuration to the Flutter loader. This value or token is interpreted with the adjacent lines.
  43 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  44 |     For more details:
     | // Provides For more details: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  45 |     * https://docs.flutter.dev/platform-integration/web/initialization
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  46 |   -->
     | // Continues the surrounding declaration or expression near * https://docs.flutter.dev/platform-integration/web/initialization. This value or token is interpreted with the adjacent lines.
  47 |   <!-- Loads Flutter's generated bootstrap script. Renaming it without changing the build breaks startup. -->
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  48 |   <script src="flutter_bootstrap.js" async></script>
     | // Defines the script element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  49 | </body>
     | // Closes the body element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
  50 | </html>
     | // Closes the html element in this markup. Changing its attributes or nesting can affect how the browser or platform loads it.
````
