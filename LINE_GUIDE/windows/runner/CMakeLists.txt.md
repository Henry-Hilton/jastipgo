# windows/runner/CMakeLists.txt

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/CMakeLists.txt)

40 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | cmake_minimum_required(VERSION 3.14)
     | // Calls or declares cmake_minimum_required with the shown arguments. Different inputs can change its result, selection or side effects.
   2 | project(runner LANGUAGES CXX)
     | // Calls or declares project with the shown arguments. Different inputs can change its result, selection or side effects.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | # Define the application target. To change its name, change BINARY_NAME in the
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   5 | # top-level CMakeLists.txt, not the value here, or `flutter run` will no longer
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 | # work.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 | #
     | // Continues the surrounding declaration or expression near # work.. This value or token is interpreted with the adjacent lines.
   8 | # Any new source files that you add to the application should be added here.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 | add_executable(${BINARY_NAME} WIN32
     | // Calls or declares add_executable with the shown arguments. Different inputs can change its result, selection or side effects.
  10 |   "flutter_window.cpp"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  11 |   "main.cpp"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  12 |   "utils.cpp"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  13 |   "win32_window.cpp"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  14 |   "${FLUTTER_MANAGED_DIR}/generated_plugin_registrant.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  15 |   "Runner.rc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  16 |   "runner.exe.manifest"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  17 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 | # Apply the standard set of build settings. This can be removed for applications
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 | # that need different build settings.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 | apply_standard_settings(${BINARY_NAME})
     | // Calls or declares apply_standard_settings with the shown arguments. Different inputs can change its result, selection or side effects.
  22 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  23 | # Add preprocessor definitions for the build version.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 | target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION=\"${FLUTTER_VERSION}\"")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  25 | target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_MAJOR=${FLUTTER_VERSION_MAJOR}")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  26 | target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_MINOR=${FLUTTER_VERSION_MINOR}")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  27 | target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_PATCH=${FLUTTER_VERSION_PATCH}")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  28 | target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_BUILD=${FLUTTER_VERSION_BUILD}")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  29 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  30 | # Disable Windows macros that collide with C++ standard library functions.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  31 | target_compile_definitions(${BINARY_NAME} PRIVATE "NOMINMAX")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  32 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  33 | # Add dependency libraries and include directories. Add any application-specific
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  34 | # dependencies here.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  35 | target_link_libraries(${BINARY_NAME} PRIVATE flutter flutter_wrapper_app)
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  36 | target_link_libraries(${BINARY_NAME} PRIVATE "dwmapi.lib")
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  37 | target_include_directories(${BINARY_NAME} PRIVATE "${CMAKE_SOURCE_DIR}")
     | // Calls or declares target_include_directories with the shown arguments. Different inputs can change its result, selection or side effects.
  38 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  39 | # Run the Flutter tool portions of the build. This must not be removed.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 | add_dependencies(${BINARY_NAME} flutter_assemble)
     | // Calls or declares add_dependencies with the shown arguments. Different inputs can change its result, selection or side effects.
````
