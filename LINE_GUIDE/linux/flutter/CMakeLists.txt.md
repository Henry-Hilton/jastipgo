# linux/flutter/CMakeLists.txt

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/flutter/CMakeLists.txt)

88 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | # This file controls Flutter-level build steps. It should not be edited.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | cmake_minimum_required(VERSION 3.10)
     | // Calls or declares cmake_minimum_required with the shown arguments. Different inputs can change its result, selection or side effects.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | set(EPHEMERAL_DIR "${CMAKE_CURRENT_SOURCE_DIR}/ephemeral")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
   5 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   6 | # Configuration provided via flutter tool.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 | include(${EPHEMERAL_DIR}/generated_config.cmake)
     | // Calls or declares include with the shown arguments. Different inputs can change its result, selection or side effects.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | # TODO: Move the rest of this into files in ephemeral. See
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | # https://github.com/flutter/flutter/issues/57146.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  12 | # Serves the same purpose as list(TRANSFORM ... PREPEND ...),
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | # which isn't available in 3.10.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 | function(list_prepend LIST_NAME PREFIX)
     | // Calls or declares function with the shown arguments. Different inputs can change its result, selection or side effects.
  15 |     set(NEW_LIST "")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  16 |     foreach(element ${${LIST_NAME}})
     | // Iterates according to element ${${LIST_NAME}}. Changing bounds or the source changes which entries are visited.
  17 |         list(APPEND NEW_LIST "${PREFIX}${element}")
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  18 |     endforeach(element)
     | // Calls or declares endforeach with the shown arguments. Different inputs can change its result, selection or side effects.
  19 |     set(${LIST_NAME} "${NEW_LIST}" PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  20 | endfunction()
     | // Calls or declares endfunction with the shown arguments. Different inputs can change its result, selection or side effects.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 | # === Flutter Library ===
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  23 | # System-level dependencies.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 | find_package(PkgConfig REQUIRED)
     | // Calls or declares find_package with the shown arguments. Different inputs can change its result, selection or side effects.
  25 | pkg_check_modules(GTK REQUIRED IMPORTED_TARGET gtk+-3.0)
     | // Calls or declares pkg_check_modules with the shown arguments. Different inputs can change its result, selection or side effects.
  26 | pkg_check_modules(GLIB REQUIRED IMPORTED_TARGET glib-2.0)
     | // Calls or declares pkg_check_modules with the shown arguments. Different inputs can change its result, selection or side effects.
  27 | pkg_check_modules(GIO REQUIRED IMPORTED_TARGET gio-2.0)
     | // Calls or declares pkg_check_modules with the shown arguments. Different inputs can change its result, selection or side effects.
  28 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  29 | set(FLUTTER_LIBRARY "${EPHEMERAL_DIR}/libflutter_linux_gtk.so")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  30 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  31 | # Published to parent scope for install step.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 | set(FLUTTER_LIBRARY ${FLUTTER_LIBRARY} PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  33 | set(FLUTTER_ICU_DATA_FILE "${EPHEMERAL_DIR}/icudtl.dat" PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  34 | set(PROJECT_BUILD_DIR "${PROJECT_DIR}/build/" PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  35 | set(AOT_LIBRARY "${PROJECT_DIR}/build/lib/libapp.so" PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  36 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  37 | list(APPEND FLUTTER_LIBRARY_HEADERS
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  38 |   "fl_basic_message_channel.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  39 |   "fl_binary_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  40 |   "fl_binary_messenger.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  41 |   "fl_dart_project.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  42 |   "fl_engine.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  43 |   "fl_json_message_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  44 |   "fl_json_method_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  45 |   "fl_message_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  46 |   "fl_method_call.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  47 |   "fl_method_channel.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  48 |   "fl_method_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  49 |   "fl_method_response.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  50 |   "fl_plugin_registrar.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  51 |   "fl_plugin_registry.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  52 |   "fl_standard_message_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  53 |   "fl_standard_method_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  54 |   "fl_string_codec.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  55 |   "fl_value.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  56 |   "fl_view.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  57 |   "flutter_linux.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  58 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  59 | list_prepend(FLUTTER_LIBRARY_HEADERS "${EPHEMERAL_DIR}/flutter_linux/")
     | // Calls or declares list_prepend with the shown arguments. Different inputs can change its result, selection or side effects.
  60 | add_library(flutter INTERFACE)
     | // Calls or declares add_library with the shown arguments. Different inputs can change its result, selection or side effects.
  61 | target_include_directories(flutter INTERFACE
     | // Calls or declares target_include_directories with the shown arguments. Different inputs can change its result, selection or side effects.
  62 |   "${EPHEMERAL_DIR}"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  63 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  64 | target_link_libraries(flutter INTERFACE "${FLUTTER_LIBRARY}")
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  65 | target_link_libraries(flutter INTERFACE
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  66 |   PkgConfig::GTK
     | // Continues the surrounding declaration or expression near target_link_libraries(flutter INTERFACE. This value or token is interpreted with the adjacent lines.
  67 |   PkgConfig::GLIB
     | // Continues the surrounding declaration or expression near PkgConfig::GTK. This value or token is interpreted with the adjacent lines.
  68 |   PkgConfig::GIO
     | // Continues the surrounding declaration or expression near PkgConfig::GLIB. This value or token is interpreted with the adjacent lines.
  69 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  70 | add_dependencies(flutter flutter_assemble)
     | // Calls or declares add_dependencies with the shown arguments. Different inputs can change its result, selection or side effects.
  71 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  72 | # === Flutter tool backend ===
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  73 | # _phony_ is a non-existent file to force this command to run every time,
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  74 | # since currently there's no way to get a full input/output list from the
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  75 | # flutter tool.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  76 | add_custom_command(
     | // Calls or declares add_custom_command with the shown arguments. Different inputs can change its result, selection or side effects.
  77 |   OUTPUT ${FLUTTER_LIBRARY} ${FLUTTER_LIBRARY_HEADERS}
     | // Continues the surrounding declaration or expression near add_custom_command(. This value or token is interpreted with the adjacent lines.
  78 |     ${CMAKE_CURRENT_BINARY_DIR}/_phony_
     | // Continues the surrounding declaration or expression near OUTPUT ${FLUTTER_LIBRARY} ${FLUTTER_LIBRARY_HEADERS}. This value or token is interpreted with the adjacent lines.
  79 |   COMMAND ${CMAKE_COMMAND} -E env
     | // Continues the surrounding declaration or expression near ${CMAKE_CURRENT_BINARY_DIR}/_phony_. This value or token is interpreted with the adjacent lines.
  80 |     ${FLUTTER_TOOL_ENVIRONMENT}
     | // Continues the surrounding declaration or expression near COMMAND ${CMAKE_COMMAND} -E env. This value or token is interpreted with the adjacent lines.
  81 |     "${FLUTTER_ROOT}/packages/flutter_tools/bin/tool_backend.sh"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  82 |       ${FLUTTER_TARGET_PLATFORM} ${CMAKE_BUILD_TYPE}
     | // Continues the surrounding declaration or expression near "${FLUTTER_ROOT}/packages/flutter_tools/bin/tool_backend.sh". This value or token is interpreted with the adjacent lines.
  83 |   VERBATIM
     | // Continues the surrounding declaration or expression near ${FLUTTER_TARGET_PLATFORM} ${CMAKE_BUILD_TYPE}. This value or token is interpreted with the adjacent lines.
  84 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  85 | add_custom_target(flutter_assemble DEPENDS
     | // Calls or declares add_custom_target with the shown arguments. Different inputs can change its result, selection or side effects.
  86 |   "${FLUTTER_LIBRARY}"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  87 |   ${FLUTTER_LIBRARY_HEADERS}
     | // Continues the surrounding declaration or expression near "${FLUTTER_LIBRARY}". This value or token is interpreted with the adjacent lines.
  88 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
