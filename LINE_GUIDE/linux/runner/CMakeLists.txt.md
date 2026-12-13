# linux/runner/CMakeLists.txt

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/runner/CMakeLists.txt)

26 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | cmake_minimum_required(VERSION 3.13)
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
   9 | add_executable(${BINARY_NAME}
     | // Calls or declares add_executable with the shown arguments. Different inputs can change its result, selection or side effects.
  10 |   "main.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  11 |   "my_application.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  12 |   "${FLUTTER_MANAGED_DIR}/generated_plugin_registrant.cc"
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  13 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | # Apply the standard set of build settings. This can be removed for applications
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  16 | # that need different build settings.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  17 | apply_standard_settings(${BINARY_NAME})
     | // Calls or declares apply_standard_settings with the shown arguments. Different inputs can change its result, selection or side effects.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 | # Add preprocessor definitions for the application ID.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 | add_definitions(-DAPPLICATION_ID="${APPLICATION_ID}")
     | // Calls or declares add_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 | # Add dependency libraries. Add any application-specific dependencies here.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  23 | target_link_libraries(${BINARY_NAME} PRIVATE flutter)
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  24 | target_link_libraries(${BINARY_NAME} PRIVATE PkgConfig::GTK)
     | // Calls or declares target_link_libraries with the shown arguments. Different inputs can change its result, selection or side effects.
  25 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  26 | target_include_directories(${BINARY_NAME} PRIVATE "${CMAKE_SOURCE_DIR}")
     | // Calls or declares target_include_directories with the shown arguments. Different inputs can change its result, selection or side effects.
````
