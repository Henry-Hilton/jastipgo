# linux/flutter/generated_plugins.cmake

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/flutter/generated_plugins.cmake)

25 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #
     | // Provides # to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 | # Generated file, do not edit.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   3 | #
     | // Continues the surrounding declaration or expression near # Generated file, do not edit.. This value or token is interpreted with the adjacent lines.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | list(APPEND FLUTTER_PLUGIN_LIST
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
   6 |   file_selector_linux
     | // Continues the surrounding declaration or expression near list(APPEND FLUTTER_PLUGIN_LIST. This value or token is interpreted with the adjacent lines.
   7 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | list(APPEND FLUTTER_FFI_PLUGIN_LIST
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  10 |   jni
     | // Continues the surrounding declaration or expression near list(APPEND FLUTTER_FFI_PLUGIN_LIST. This value or token is interpreted with the adjacent lines.
  11 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  12 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  13 | set(PLUGIN_BUNDLED_LIBRARIES)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | foreach(plugin ${FLUTTER_PLUGIN_LIST})
     | // Iterates according to plugin ${FLUTTER_PLUGIN_LIST}. Changing bounds or the source changes which entries are visited.
  16 |   add_subdirectory(flutter/ephemeral/.plugin_symlinks/${plugin}/linux plugins/${plugin})
     | // Calls or declares add_subdirectory with the shown arguments. Different inputs can change its result, selection or side effects.
  17 |   target_link_libraries(${BINARY_NAME} PRIVATE ${plugin}_plugin)
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  18 |   list(APPEND PLUGIN_BUNDLED_LIBRARIES $<TARGET_FILE:${plugin}_plugin>)
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  19 |   list(APPEND PLUGIN_BUNDLED_LIBRARIES ${${plugin}_bundled_libraries})
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  20 | endforeach(plugin)
     | // Calls or declares endforeach with the shown arguments. Different inputs can change its result, selection or side effects.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 | foreach(ffi_plugin ${FLUTTER_FFI_PLUGIN_LIST})
     | // Iterates according to ffi_plugin ${FLUTTER_FFI_PLUGIN_LIST}. Changing bounds or the source changes which entries are visited.
  23 |   add_subdirectory(flutter/ephemeral/.plugin_symlinks/${ffi_plugin}/linux plugins/${ffi_plugin})
     | // Calls or declares add_subdirectory with the shown arguments. Different inputs can change its result, selection or side effects.
  24 |   list(APPEND PLUGIN_BUNDLED_LIBRARIES ${${ffi_plugin}_bundled_libraries})
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  25 | endforeach(ffi_plugin)
     | // Calls or declares endforeach with the shown arguments. Different inputs can change its result, selection or side effects.
````
