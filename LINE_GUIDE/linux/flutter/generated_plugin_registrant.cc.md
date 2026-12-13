# linux/flutter/generated_plugin_registrant.cc

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/flutter/generated_plugin_registrant.cc)

15 original lines, including separators. Line numbers refer to the linked revision.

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
   9 | #include <file_selector_linux/file_selector_plugin.h>
     | // Loads or exposes file_selector_linux/file_selector_plugin.h for this file. Moving the dependency requires updating this reference.
  10 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  11 | void fl_register_plugins(FlPluginRegistry* registry) {
     | // Provides void fl_register_plugins(FlPluginRegistry* registry) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  12 |   g_autoptr(FlPluginRegistrar) file_selector_linux_registrar =
     | // Calls or declares g_autoptr with the shown arguments. Different inputs can change its result, selection or side effects.
  13 |       fl_plugin_registry_get_registrar_for_plugin(registry, "FileSelectorPlugin");
     | // Calls or declares fl_plugin_registry_get_registrar_for_plugin with the shown arguments. Different inputs can change its result, selection or side effects.
  14 |   file_selector_plugin_register_with_registrar(file_selector_linux_registrar);
     | // Calls or declares file_selector_plugin_register_with_registrar with the shown arguments. Different inputs can change its result, selection or side effects.
  15 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
