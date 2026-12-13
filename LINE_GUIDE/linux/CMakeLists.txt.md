# linux/CMakeLists.txt

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/CMakeLists.txt)

128 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | # Project-level configuration.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | cmake_minimum_required(VERSION 3.13)
     | // Calls or declares cmake_minimum_required with the shown arguments. Different inputs can change its result, selection or side effects.
   3 | project(runner LANGUAGES CXX)
     | // Calls or declares project with the shown arguments. Different inputs can change its result, selection or side effects.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | # The name of the executable created for the application. Change this to change
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 | # the on-disk name of your application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 | set(BINARY_NAME "jastipgo")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
   8 | # The unique GTK application identifier for this application. See:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 | # https://wiki.gnome.org/HowDoI/ChooseApplicationID
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | set(APPLICATION_ID "com.example.jastipgo")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  11 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  12 | # Explicitly opt in to modern CMake behaviors to avoid warnings with recent
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | # versions of CMake.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 | cmake_policy(SET CMP0063 NEW)
     | // Calls or declares cmake_policy with the shown arguments. Different inputs can change its result, selection or side effects.
  15 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  16 | # Load bundled libraries from the lib/ directory relative to the binary.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  17 | set(CMAKE_INSTALL_RPATH "$ORIGIN/lib")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 | # Root filesystem for cross-building.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 | if(FLUTTER_TARGET_PLATFORM_SYSROOT)
     | // Runs the following branch when FLUTTER_TARGET_PLATFORM_SYSROOT is satisfied. Changing the test changes when this path runs.
  21 |   set(CMAKE_SYSROOT ${FLUTTER_TARGET_PLATFORM_SYSROOT})
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  22 |   set(CMAKE_FIND_ROOT_PATH ${CMAKE_SYSROOT})
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  23 |   set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  24 |   set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  25 |   set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  26 |   set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  27 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  28 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  29 | # Define build configuration options.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  30 | if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
     | // Runs the following branch when NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES is satisfied. Changing the test changes when this path runs.
  31 |   set(CMAKE_BUILD_TYPE "Debug" CACHE
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  32 |     STRING "Flutter build mode" FORCE)
     | // Continues the surrounding declaration or expression near set(CMAKE_BUILD_TYPE "Debug" CACHE. This value or token is interpreted with the adjacent lines.
  33 |   set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
     | // Calls or declares set_property with the shown arguments. Different inputs can change its result, selection or side effects.
  34 |     "Debug" "Profile" "Release")
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  35 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  36 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  37 | # Compilation settings that should be applied to most targets.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  38 | #
     | // Continues the surrounding declaration or expression near # Compilation settings that should be applied to most targets.. This value or token is interpreted with the adjacent lines.
  39 | # Be cautious about adding new options here, as plugins use this function by
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 | # default. In most cases, you should add new options to specific targets instead
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  41 | # of modifying this function.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  42 | function(APPLY_STANDARD_SETTINGS TARGET)
     | // Calls or declares function with the shown arguments. Different inputs can change its result, selection or side effects.
  43 |   target_compile_features(${TARGET} PUBLIC cxx_std_14)
     | // Calls or declares target_compile_features with the shown arguments. Different inputs can change its result, selection or side effects.
  44 |   target_compile_options(${TARGET} PRIVATE -Wall -Werror)
     | // Calls or declares target_compile_options with the shown arguments. Different inputs can change its result, selection or side effects.
  45 |   target_compile_options(${TARGET} PRIVATE "$<$<NOT:$<CONFIG:Debug>>:-O3>")
     | // Calls or declares target_compile_options with the shown arguments. Different inputs can change its result, selection or side effects.
  46 |   target_compile_definitions(${TARGET} PRIVATE "$<$<NOT:$<CONFIG:Debug>>:NDEBUG>")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  47 | endfunction()
     | // Calls or declares endfunction with the shown arguments. Different inputs can change its result, selection or side effects.
  48 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  49 | # Flutter library and tool build rules.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  50 | set(FLUTTER_MANAGED_DIR "${CMAKE_CURRENT_SOURCE_DIR}/flutter")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  51 | add_subdirectory(${FLUTTER_MANAGED_DIR})
     | // Calls or declares add_subdirectory with the shown arguments. Different inputs can change its result, selection or side effects.
  52 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  53 | # System-level dependencies.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  54 | find_package(PkgConfig REQUIRED)
     | // Calls or declares find_package with the shown arguments. Different inputs can change its result, selection or side effects.
  55 | pkg_check_modules(GTK REQUIRED IMPORTED_TARGET gtk+-3.0)
     | // Calls or declares pkg_check_modules with the shown arguments. Different inputs can change its result, selection or side effects.
  56 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  57 | # Application build; see runner/CMakeLists.txt.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  58 | add_subdirectory("runner")
     | // Calls or declares add_subdirectory with the shown arguments. Different inputs can change its result, selection or side effects.
  59 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  60 | # Run the Flutter tool portions of the build. This must not be removed.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  61 | add_dependencies(${BINARY_NAME} flutter_assemble)
     | // Calls or declares add_dependencies with the shown arguments. Different inputs can change its result, selection or side effects.
  62 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  63 | # Only the install-generated bundle's copy of the executable will launch
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  64 | # correctly, since the resources must in the right relative locations. To avoid
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  65 | # people trying to run the unbundled copy, put it in a subdirectory instead of
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  66 | # the default top-level location.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  67 | set_target_properties(${BINARY_NAME}
     | // Calls or declares set_target_properties with the shown arguments. Different inputs can change its result, selection or side effects.
  68 |   PROPERTIES
     | // Continues the surrounding declaration or expression near set_target_properties(${BINARY_NAME}. This value or token is interpreted with the adjacent lines.
  69 |   RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/intermediates_do_not_run"
     | // Continues the surrounding declaration or expression near PROPERTIES. This value or token is interpreted with the adjacent lines.
  70 | )
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  71 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  72 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  73 | # Generated plugin build rules, which manage building the plugins and adding
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  74 | # them to the application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  75 | include(flutter/generated_plugins.cmake)
     | // Calls or declares include with the shown arguments. Different inputs can change its result, selection or side effects.
  76 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  77 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  78 | # === Installation ===
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  79 | # By default, "installing" just makes a relocatable bundle in the build
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  80 | # directory.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  81 | set(BUILD_BUNDLE_DIR "${PROJECT_BINARY_DIR}/bundle")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  82 | if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
     | // Runs the following branch when CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT is satisfied. Changing the test changes when this path runs.
  83 |   set(CMAKE_INSTALL_PREFIX "${BUILD_BUNDLE_DIR}" CACHE PATH "..." FORCE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  84 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  85 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  86 | # Start with a clean build bundle directory every time.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  87 | install(CODE "
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  88 |   file(REMOVE_RECURSE \"${BUILD_BUNDLE_DIR}/\")
     | // Calls or declares file with the shown arguments. Different inputs can change its result, selection or side effects.
  89 |   " COMPONENT Runtime)
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  90 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  91 | set(INSTALL_BUNDLE_DATA_DIR "${CMAKE_INSTALL_PREFIX}/data")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  92 | set(INSTALL_BUNDLE_LIB_DIR "${CMAKE_INSTALL_PREFIX}/lib")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  93 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  94 | install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  95 |   COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}". This value or token is interpreted with the adjacent lines.
  96 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  97 | install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  98 |   COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}". This value or token is interpreted with the adjacent lines.
  99 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 100 | install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 101 |   COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}". This value or token is interpreted with the adjacent lines.
 102 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 103 | foreach(bundled_library ${PLUGIN_BUNDLED_LIBRARIES})
     | // Iterates according to bundled_library ${PLUGIN_BUNDLED_LIBRARIES}. Changing bounds or the source changes which entries are visited.
 104 |   install(FILES "${bundled_library}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 105 |     DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
     | // Continues the surrounding declaration or expression near install(FILES "${bundled_library}". This value or token is interpreted with the adjacent lines.
 106 |     COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near DESTINATION "${INSTALL_BUNDLE_LIB_DIR}". This value or token is interpreted with the adjacent lines.
 107 | endforeach(bundled_library)
     | // Calls or declares endforeach with the shown arguments. Different inputs can change its result, selection or side effects.
 108 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 109 | # Copy the native assets provided by the build.dart from all packages.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 110 | set(NATIVE_ASSETS_DIR "${PROJECT_BUILD_DIR}native_assets/linux/")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
 111 | install(DIRECTORY "${NATIVE_ASSETS_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 112 |    DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
     | // Continues the surrounding declaration or expression near install(DIRECTORY "${NATIVE_ASSETS_DIR}". This value or token is interpreted with the adjacent lines.
 113 |    COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near DESTINATION "${INSTALL_BUNDLE_LIB_DIR}". This value or token is interpreted with the adjacent lines.
 114 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 115 | # Fully re-copy the assets directory on each build to avoid having stale files
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 116 | # from a previous install.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 117 | set(FLUTTER_ASSET_DIR_NAME "flutter_assets")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
 118 | install(CODE "
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 119 |   file(REMOVE_RECURSE \"${INSTALL_BUNDLE_DATA_DIR}/${FLUTTER_ASSET_DIR_NAME}\")
     | // Calls or declares file with the shown arguments. Different inputs can change its result, selection or side effects.
 120 |   " COMPONENT Runtime)
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 121 | install(DIRECTORY "${PROJECT_BUILD_DIR}/${FLUTTER_ASSET_DIR_NAME}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 122 |   DESTINATION "${INSTALL_BUNDLE_DATA_DIR}" COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(DIRECTORY "${PROJECT_BUILD_DIR}/${FLUTTER_ASSET_DIR_NAME}". This value or token is interpreted with the adjacent lines.
 123 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 124 | # Install the AOT library on non-Debug builds only.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 125 | if(NOT CMAKE_BUILD_TYPE MATCHES "Debug")
     | // Runs the following branch when NOT CMAKE_BUILD_TYPE MATCHES "Debug" is satisfied. Changing the test changes when this path runs.
 126 |   install(FILES "${AOT_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 127 |     COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(FILES "${AOT_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}". This value or token is interpreted with the adjacent lines.
 128 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
````
