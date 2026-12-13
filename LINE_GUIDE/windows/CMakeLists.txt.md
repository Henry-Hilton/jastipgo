# windows/CMakeLists.txt

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/CMakeLists.txt)

108 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | # Project-level configuration.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | cmake_minimum_required(VERSION 3.14)
     | // Calls or declares cmake_minimum_required with the shown arguments. Different inputs can change its result, selection or side effects.
   3 | project(jastipgo LANGUAGES CXX)
     | // Calls or declares project with the shown arguments. Different inputs can change its result, selection or side effects.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | # The name of the executable created for the application. Change this to change
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 | # the on-disk name of your application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 | set(BINARY_NAME "jastipgo")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | # Explicitly opt in to modern CMake behaviors to avoid warnings with recent
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  10 | # versions of CMake.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 | cmake_policy(VERSION 3.14...3.25)
     | // Calls or declares cmake_policy with the shown arguments. Different inputs can change its result, selection or side effects.
  12 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  13 | # Define build configuration option.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 | get_property(IS_MULTICONFIG GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
     | // Calls or declares get_property with the shown arguments. Different inputs can change its result, selection or side effects.
  15 | if(IS_MULTICONFIG)
     | // Runs the following branch when IS_MULTICONFIG is satisfied. Changing the test changes when this path runs.
  16 |   set(CMAKE_CONFIGURATION_TYPES "Debug;Profile;Release"
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  17 |     CACHE STRING "" FORCE)
     | // Continues the surrounding declaration or expression near set(CMAKE_CONFIGURATION_TYPES "Debug;Profile;Release". This value or token is interpreted with the adjacent lines.
  18 | else()
     | // Calls or declares else with the shown arguments. Different inputs can change its result, selection or side effects.
  19 |   if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
     | // Runs the following branch when NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES is satisfied. Changing the test changes when this path runs.
  20 |     set(CMAKE_BUILD_TYPE "Debug" CACHE
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  21 |       STRING "Flutter build mode" FORCE)
     | // Continues the surrounding declaration or expression near set(CMAKE_BUILD_TYPE "Debug" CACHE. This value or token is interpreted with the adjacent lines.
  22 |     set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
     | // Calls or declares set_property with the shown arguments. Different inputs can change its result, selection or side effects.
  23 |       "Debug" "Profile" "Release")
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
  24 |   endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  25 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  26 | # Define settings for the Profile build mode.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  27 | set(CMAKE_EXE_LINKER_FLAGS_PROFILE "${CMAKE_EXE_LINKER_FLAGS_RELEASE}")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  28 | set(CMAKE_SHARED_LINKER_FLAGS_PROFILE "${CMAKE_SHARED_LINKER_FLAGS_RELEASE}")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  29 | set(CMAKE_C_FLAGS_PROFILE "${CMAKE_C_FLAGS_RELEASE}")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  30 | set(CMAKE_CXX_FLAGS_PROFILE "${CMAKE_CXX_FLAGS_RELEASE}")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  31 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  32 | # Use Unicode for all projects.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  33 | add_definitions(-DUNICODE -D_UNICODE)
     | // Calls or declares add_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  34 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  35 | # Compilation settings that should be applied to most targets.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  36 | #
     | // Continues the surrounding declaration or expression near # Compilation settings that should be applied to most targets.. This value or token is interpreted with the adjacent lines.
  37 | # Be cautious about adding new options here, as plugins use this function by
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  38 | # default. In most cases, you should add new options to specific targets instead
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  39 | # of modifying this function.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 | function(APPLY_STANDARD_SETTINGS TARGET)
     | // Calls or declares function with the shown arguments. Different inputs can change its result, selection or side effects.
  41 |   target_compile_features(${TARGET} PUBLIC cxx_std_17)
     | // Calls or declares target_compile_features with the shown arguments. Different inputs can change its result, selection or side effects.
  42 |   target_compile_options(${TARGET} PRIVATE /W4 /WX /wd"4100")
     | // Calls or declares target_compile_options with the shown arguments. Different inputs can change its result, selection or side effects.
  43 |   target_compile_options(${TARGET} PRIVATE /EHsc)
     | // Calls or declares target_compile_options with the shown arguments. Different inputs can change its result, selection or side effects.
  44 |   target_compile_definitions(${TARGET} PRIVATE "_HAS_EXCEPTIONS=0")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  45 |   target_compile_definitions(${TARGET} PRIVATE "$<$<CONFIG:Debug>:_DEBUG>")
     | // Calls or declares target_compile_definitions with the shown arguments. Different inputs can change its result, selection or side effects.
  46 | endfunction()
     | // Calls or declares endfunction with the shown arguments. Different inputs can change its result, selection or side effects.
  47 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  48 | # Flutter library and tool build rules.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  49 | set(FLUTTER_MANAGED_DIR "${CMAKE_CURRENT_SOURCE_DIR}/flutter")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  50 | add_subdirectory(${FLUTTER_MANAGED_DIR})
     | // Calls or declares add_subdirectory with the shown arguments. Different inputs can change its result, selection or side effects.
  51 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  52 | # Application build; see runner/CMakeLists.txt.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  53 | add_subdirectory("runner")
     | // Calls or declares add_subdirectory with the shown arguments. Different inputs can change its result, selection or side effects.
  54 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  55 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  56 | # Generated plugin build rules, which manage building the plugins and adding
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  57 | # them to the application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  58 | include(flutter/generated_plugins.cmake)
     | // Calls or declares include with the shown arguments. Different inputs can change its result, selection or side effects.
  59 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  60 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  61 | # === Installation ===
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  62 | # Support files are copied into place next to the executable, so that it can
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  63 | # run in place. This is done instead of making a separate bundle (as on Linux)
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  64 | # so that building and running from within Visual Studio will work.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  65 | set(BUILD_BUNDLE_DIR "$<TARGET_FILE_DIR:${BINARY_NAME}>")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  66 | # Make the "install" step default, as it's required to run.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  67 | set(CMAKE_VS_INCLUDE_INSTALL_TO_DEFAULT_BUILD 1)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  68 | if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
     | // Runs the following branch when CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT is satisfied. Changing the test changes when this path runs.
  69 |   set(CMAKE_INSTALL_PREFIX "${BUILD_BUNDLE_DIR}" CACHE PATH "..." FORCE)
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  70 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  71 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  72 | set(INSTALL_BUNDLE_DATA_DIR "${CMAKE_INSTALL_PREFIX}/data")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  73 | set(INSTALL_BUNDLE_LIB_DIR "${CMAKE_INSTALL_PREFIX}")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  74 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  75 | install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  76 |   COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}". This value or token is interpreted with the adjacent lines.
  77 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  78 | install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  79 |   COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}". This value or token is interpreted with the adjacent lines.
  80 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  81 | install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  82 |   COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}". This value or token is interpreted with the adjacent lines.
  83 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  84 | if(PLUGIN_BUNDLED_LIBRARIES)
     | // Runs the following branch when PLUGIN_BUNDLED_LIBRARIES is satisfied. Changing the test changes when this path runs.
  85 |   install(FILES "${PLUGIN_BUNDLED_LIBRARIES}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  86 |     DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
     | // Continues the surrounding declaration or expression near install(FILES "${PLUGIN_BUNDLED_LIBRARIES}". This value or token is interpreted with the adjacent lines.
  87 |     COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near DESTINATION "${INSTALL_BUNDLE_LIB_DIR}". This value or token is interpreted with the adjacent lines.
  88 | endif()
     | // Calls or declares endif with the shown arguments. Different inputs can change its result, selection or side effects.
  89 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  90 | # Copy the native assets provided by the build.dart from all packages.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  91 | set(NATIVE_ASSETS_DIR "${PROJECT_BUILD_DIR}native_assets/windows/")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  92 | install(DIRECTORY "${NATIVE_ASSETS_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
  93 |    DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
     | // Continues the surrounding declaration or expression near install(DIRECTORY "${NATIVE_ASSETS_DIR}". This value or token is interpreted with the adjacent lines.
  94 |    COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near DESTINATION "${INSTALL_BUNDLE_LIB_DIR}". This value or token is interpreted with the adjacent lines.
  95 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  96 | # Fully re-copy the assets directory on each build to avoid having stale files
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  97 | # from a previous install.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  98 | set(FLUTTER_ASSET_DIR_NAME "flutter_assets")
     | // Calls or declares set with the shown arguments. Different inputs can change its result, selection or side effects.
  99 | install(CODE "
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 100 |   file(REMOVE_RECURSE \"${INSTALL_BUNDLE_DATA_DIR}/${FLUTTER_ASSET_DIR_NAME}\")
     | // Calls or declares file with the shown arguments. Different inputs can change its result, selection or side effects.
 101 |   " COMPONENT Runtime)
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 102 | install(DIRECTORY "${PROJECT_BUILD_DIR}/${FLUTTER_ASSET_DIR_NAME}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 103 |   DESTINATION "${INSTALL_BUNDLE_DATA_DIR}" COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near install(DIRECTORY "${PROJECT_BUILD_DIR}/${FLUTTER_ASSET_DIR_NAME}". This value or token is interpreted with the adjacent lines.
 104 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 105 | # Install the AOT library on non-Debug builds only.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 106 | install(FILES "${AOT_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
     | // Calls or declares install with the shown arguments. Different inputs can change its result, selection or side effects.
 107 |   CONFIGURATIONS Profile;Release
     | // Continues the surrounding declaration or expression near install(FILES "${AOT_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}". This value or token is interpreted with the adjacent lines.
 108 |   COMPONENT Runtime)
     | // Continues the surrounding declaration or expression near CONFIGURATIONS Profile;Release. This value or token is interpreted with the adjacent lines.
````
