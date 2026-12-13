# windows/flutter/generated_plugin_registrant.cc

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/flutter/generated_plugin_registrant.cc)

17 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | //
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | //  Generated file. Do not edit.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   3 | //
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | // clang-format off
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   7 | #include "generated_plugin_registrant.h"
     | // Loads or exposes generated_plugin_registrant.h for this file. Moving the dependency requires updating this reference.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | #include <file_selector_windows/file_selector_windows.h>
     | // Loads or exposes file_selector_windows/file_selector_windows.h for this file. Moving the dependency requires updating this reference.
  10 | #include <geolocator_windows/geolocator_windows.h>
     | // Loads or exposes geolocator_windows/geolocator_windows.h for this file. Moving the dependency requires updating this reference.
  11 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  12 | void RegisterPlugins(flutter::PluginRegistry* registry) {
     | // Provides void RegisterPlugins(flutter::PluginRegistry* registry) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  13 |   FileSelectorWindowsRegisterWithRegistrar(
     | // Calls or declares FileSelectorWindowsRegisterWithRegistrar with the shown arguments. Different inputs can change its result, selection or side effects.
  14 |       registry->GetRegistrarForPlugin("FileSelectorWindows"));
     | // Continues the surrounding declaration or expression near FileSelectorWindowsRegisterWithRegistrar(. This value or token is interpreted with the adjacent lines.
  15 |   GeolocatorWindowsRegisterWithRegistrar(
     | // Calls or declares GeolocatorWindowsRegisterWithRegistrar with the shown arguments. Different inputs can change its result, selection or side effects.
  16 |       registry->GetRegistrarForPlugin("GeolocatorWindows"));
     | // Continues the surrounding declaration or expression near GeolocatorWindowsRegisterWithRegistrar(. This value or token is interpreted with the adjacent lines.
  17 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
