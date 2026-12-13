# windows/flutter/CMakeLists.txt

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/flutter/CMakeLists.txt)

109 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | # This file controls Flutter-level build steps. It should not be edited.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | cmake_minimum_required(VERSION 3.14)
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
  11 | set(WRAPPER_ROOT "${EPHEMERAL_DIR}/cpp_client_wrapper")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  12 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  13 | # Set fallback configurations for older versions of the flutter tool.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 | if (NOT DEFINED FLUTTER_TARGET_PLATFORM)
     | // Runs the following branch when NOT DEFINED FLUTTER_TARGET_PLATFORM is satisfied. Changing the test changes when this path runs.
  15 |   set(FLUTTER_TARGET_PLATFORM "windows-x64")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  16 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  17 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  18 | # === Flutter Library ===
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  19 | set(FLUTTER_LIBRARY "${EPHEMERAL_DIR}/flutter_windows.dll")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  20 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  21 | # Published to parent scope for install step.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  22 | set(FLUTTER_LIBRARY ${FLUTTER_LIBRARY} PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  23 | set(FLUTTER_ICU_DATA_FILE "${EPHEMERAL_DIR}/icudtl.dat" PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  24 | set(PROJECT_BUILD_DIR "${PROJECT_DIR}/build/" PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  25 | set(AOT_LIBRARY "${PROJECT_DIR}/build/windows/app.so" PARENT_SCOPE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  26 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  27 | list(APPEND FLUTTER_LIBRARY_HEADERS
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  28 |   "flutter_export.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  29 |   "flutter_windows.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  30 |   "flutter_messenger.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  31 |   "flutter_plugin_registrar.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  32 |   "flutter_texture_registrar.h"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  33 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  34 | list(TRANSFORM FLUTTER_LIBRARY_HEADERS PREPEND "${EPHEMERAL_DIR}/")
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  35 | add_library(flutter INTERFACE)
     | // Calls or declares add_library with the shown arguments. Different inputs can change its result, selection or side effects.
  36 | target_include_directories(flutter INTERFACE
     | // Calls or declares target_include_directories with the shown arguments. Different inputs can change its result, selection or side effects.
  37 |   "${EPHEMERAL_DIR}"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  38 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  39 | target_link_libraries(flutter INTERFACE "${FLUTTER_LIBRARY}.lib")
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  40 | add_dependencies(flutter flutter_assemble)
     | // Calls or declares add_dependencies with the shown arguments. Different inputs can change its result, selection or side effects.
  41 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  42 | # === Wrapper ===
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  43 | list(APPEND CPP_WRAPPER_SOURCES_CORE
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  44 |   "core_implementations.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  45 |   "standard_codec.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  46 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  47 | list(TRANSFORM CPP_WRAPPER_SOURCES_CORE PREPEND "${WRAPPER_ROOT}/")
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  48 | list(APPEND CPP_WRAPPER_SOURCES_PLUGIN
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  49 |   "plugin_registrar.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  50 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  51 | list(TRANSFORM CPP_WRAPPER_SOURCES_PLUGIN PREPEND "${WRAPPER_ROOT}/")
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  52 | list(APPEND CPP_WRAPPER_SOURCES_APP
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  53 |   "flutter_engine.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  54 |   "flutter_view_controller.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  55 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  56 | list(TRANSFORM CPP_WRAPPER_SOURCES_APP PREPEND "${WRAPPER_ROOT}/")
     | // Calls or declares list with the shown arguments. Different inputs can change its result, selection or side effects.
  57 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  58 | # Wrapper sources needed for a plugin.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  59 | add_library(flutter_wrapper_plugin STATIC
     | // Calls or declares add_library with the shown arguments. Different inputs can change its result, selection or side effects.
  60 |   ${CPP_WRAPPER_SOURCES_CORE}
     | // Continues the surrounding declaration or expression near add_library(flutter_wrapper_plugin STATIC. This value or token is interpreted with the adjacent lines.
  61 |   ${CPP_WRAPPER_SOURCES_PLUGIN}
     | // Continues the surrounding declaration or expression near ${CPP_WRAPPER_SOURCES_CORE}. This value or token is interpreted with the adjacent lines.
  62 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  63 | apply_standard_settings(flutter_wrapper_plugin)
     | // Calls or declares apply_standard_settings with the shown arguments. Different inputs can change its result, selection or side effects.
  64 | set_target_properties(flutter_wrapper_plugin PROPERTIES
     | // Calls or declares set_target_properties with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |   POSITION_INDEPENDENT_CODE ON)
     | // Continues the surrounding declaration or expression near set_target_properties(flutter_wrapper_plugin PROPERTIES. This value or token is interpreted with the adjacent lines.
  66 | set_target_properties(flutter_wrapper_plugin PROPERTIES
     | // Calls or declares set_target_properties with the shown arguments. Different inputs can change its result, selection or side effects.
  67 |   CXX_VISIBILITY_PRESET hidden)
     | // Continues the surrounding declaration or expression near set_target_properties(flutter_wrapper_plugin PROPERTIES. This value or token is interpreted with the adjacent lines.
  68 | target_link_libraries(flutter_wrapper_plugin PUBLIC flutter)
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  69 | target_include_directories(flutter_wrapper_plugin PUBLIC
     | // Calls or declares target_include_directories with the shown arguments. Different inputs can change its result, selection or side effects.
  70 |   "${WRAPPER_ROOT}/include"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  71 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  72 | add_dependencies(flutter_wrapper_plugin flutter_assemble)
     | // Calls or declares add_dependencies with the shown arguments. Different inputs can change its result, selection or side effects.
  73 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  74 | # Wrapper sources needed for the runner.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  75 | add_library(flutter_wrapper_app STATIC
     | // Calls or declares add_library with the shown arguments. Different inputs can change its result, selection or side effects.
  76 |   ${CPP_WRAPPER_SOURCES_CORE}
     | // Continues the surrounding declaration or expression near add_library(flutter_wrapper_app STATIC. This value or token is interpreted with the adjacent lines.
  77 |   ${CPP_WRAPPER_SOURCES_APP}
     | // Continues the surrounding declaration or expression near ${CPP_WRAPPER_SOURCES_CORE}. This value or token is interpreted with the adjacent lines.
  78 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  79 | apply_standard_settings(flutter_wrapper_app)
     | // Calls or declares apply_standard_settings with the shown arguments. Different inputs can change its result, selection or side effects.
  80 | target_link_libraries(flutter_wrapper_app PUBLIC flutter)
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  81 | target_include_directories(flutter_wrapper_app PUBLIC
     | // Calls or declares target_include_directories with the shown arguments. Different inputs can change its result, selection or side effects.
  82 |   "${WRAPPER_ROOT}/include"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  83 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  84 | add_dependencies(flutter_wrapper_app flutter_assemble)
     | // Calls or declares add_dependencies with the shown arguments. Different inputs can change its result, selection or side effects.
  85 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  86 | # === Flutter tool backend ===
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  87 | # _phony_ is a non-existent file to force this command to run every time,
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  88 | # since currently there's no way to get a full input/output list from the
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  89 | # flutter tool.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  90 | set(PHONY_OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/_phony_")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  91 | set_source_files_properties("${PHONY_OUTPUT}" PROPERTIES SYMBOLIC TRUE)
     | // Calls or declares set_source_files_properties with the shown arguments. Different inputs can change its result, selection or side effects.
  92 | add_custom_command(
     | // Calls or declares add_custom_command with the shown arguments. Different inputs can change its result, selection or side effects.
  93 |   OUTPUT ${FLUTTER_LIBRARY} ${FLUTTER_LIBRARY_HEADERS}
     | // Continues the surrounding declaration or expression near add_custom_command(. This value or token is interpreted with the adjacent lines.
  94 |     ${CPP_WRAPPER_SOURCES_CORE} ${CPP_WRAPPER_SOURCES_PLUGIN}
     | // Continues the surrounding declaration or expression near OUTPUT ${FLUTTER_LIBRARY} ${FLUTTER_LIBRARY_HEADERS}. This value or token is interpreted with the adjacent lines.
  95 |     ${CPP_WRAPPER_SOURCES_APP}
     | // Continues the surrounding declaration or expression near ${CPP_WRAPPER_SOURCES_CORE} ${CPP_WRAPPER_SOURCES_PLUGIN}. This value or token is interpreted with the adjacent lines.
  96 |     ${PHONY_OUTPUT}
     | // Continues the surrounding declaration or expression near ${CPP_WRAPPER_SOURCES_APP}. This value or token is interpreted with the adjacent lines.
  97 |   COMMAND ${CMAKE_COMMAND} -E env
     | // Continues the surrounding declaration or expression near ${PHONY_OUTPUT}. This value or token is interpreted with the adjacent lines.
  98 |     ${FLUTTER_TOOL_ENVIRONMENT}
     | // Continues the surrounding declaration or expression near COMMAND ${CMAKE_COMMAND} -E env. This value or token is interpreted with the adjacent lines.
  99 |     "${FLUTTER_ROOT}/packages/flutter_tools/bin/tool_backend.bat"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 100 |       ${FLUTTER_TARGET_PLATFORM} $<CONFIG>
     | // Continues the surrounding declaration or expression near "${FLUTTER_ROOT}/packages/flutter_tools/bin/tool_backend.bat". This value or token is interpreted with the adjacent lines.
 101 |   VERBATIM
     | // Continues the surrounding declaration or expression near ${FLUTTER_TARGET_PLATFORM} $<CONFIG>. This value or token is interpreted with the adjacent lines.
 102 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 103 | add_custom_target(flutter_assemble DEPENDS
     | // Calls or declares add_custom_target with the shown arguments. Different inputs can change its result, selection or side effects.
 104 |   "${FLUTTER_LIBRARY}"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 105 |   ${FLUTTER_LIBRARY_HEADERS}
     | // Continues the surrounding declaration or expression near "${FLUTTER_LIBRARY}". This value or token is interpreted with the adjacent lines.
 106 |   ${CPP_WRAPPER_SOURCES_CORE}
     | // Continues the surrounding declaration or expression near ${FLUTTER_LIBRARY_HEADERS}. This value or token is interpreted with the adjacent lines.
 107 |   ${CPP_WRAPPER_SOURCES_PLUGIN}
     | // Continues the surrounding declaration or expression near ${CPP_WRAPPER_SOURCES_CORE}. This value or token is interpreted with the adjacent lines.
 108 |   ${CPP_WRAPPER_SOURCES_APP}
     | // Continues the surrounding declaration or expression near ${CPP_WRAPPER_SOURCES_PLUGIN}. This value or token is interpreted with the adjacent lines.
 109 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
