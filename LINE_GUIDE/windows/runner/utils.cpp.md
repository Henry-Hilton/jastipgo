# windows/runner/utils.cpp

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/utils.cpp)

69 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #include "utils.h"
     | // Loads or exposes utils.h for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | #include <flutter_windows.h>
     | // Loads or exposes flutter_windows.h for this file. Moving the dependency requires updating this reference.
   4 | #include <io.h>
     | // Loads or exposes io.h for this file. Moving the dependency requires updating this reference.
   5 | #include <stdio.h>
     | // Loads or exposes stdio.h for this file. Moving the dependency requires updating this reference.
   6 | #include <windows.h>
     | // Loads or exposes windows.h for this file. Moving the dependency requires updating this reference.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | #include <iostream>
     | // Loads or exposes iostream for this file. Moving the dependency requires updating this reference.
   9 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  10 | void CreateAndAttachConsole() {
     | // Provides void CreateAndAttachConsole() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  11 |   if (::AllocConsole()) {
     | // Runs the following branch when ::AllocConsole() is satisfied. Changing the test changes when this path runs.
  12 |     FILE *unused;
     | // Continues the surrounding declaration or expression near if (::AllocConsole()) {. This value or token is interpreted with the adjacent lines.
  13 |     if (freopen_s(&unused, "CONOUT$", "w", stdout)) {
     | // Runs the following branch when freopen_s(&unused, "CONOUT$", "w", stdout) is satisfied. Changing the test changes when this path runs.
  14 |       _dup2(_fileno(stdout), 1);
     | // Calls or declares _dup2 with the shown arguments. Different inputs can change its result, selection or side effects.
  15 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  16 |     if (freopen_s(&unused, "CONOUT$", "w", stderr)) {
     | // Runs the following branch when freopen_s(&unused, "CONOUT$", "w", stderr) is satisfied. Changing the test changes when this path runs.
  17 |       _dup2(_fileno(stdout), 2);
     | // Calls or declares _dup2 with the shown arguments. Different inputs can change its result, selection or side effects.
  18 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  19 |     std::ios::sync_with_stdio();
     | // Continues the surrounding declaration or expression near }. This value or token is interpreted with the adjacent lines.
  20 |     FlutterDesktopResyncOutputStreams();
     | // Calls or declares FlutterDesktopResyncOutputStreams with the shown arguments. Different inputs can change its result, selection or side effects.
  21 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  22 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  23 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  24 | std::vector<std::string> GetCommandLineArguments() {
     | // Provides std::vector<std::string> GetCommandLineArguments() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  25 |   // Convert the UTF-16 command line arguments to UTF-8 for the Engine to use.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  26 |   int argc;
     | // Continues the surrounding declaration or expression near // Convert the UTF-16 command line arguments to UTF-8 for the Engine to use.. This value or token is interpreted with the adjacent lines.
  27 |   wchar_t** argv = ::CommandLineToArgvW(::GetCommandLineW(), &argc);
     | // Continues the surrounding declaration or expression near int argc;. This value or token is interpreted with the adjacent lines.
  28 |   if (argv == nullptr) {
     | // Runs the following branch when argv == nullptr is satisfied. Changing the test changes when this path runs.
  29 |     return std::vector<std::string>();
     | // Exits this function or callback with std::vector<std::string>(). Its caller uses this return value or depends on the early exit.
  30 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  31 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  32 |   std::vector<std::string> command_line_arguments;
     | // Provides std::vector<std::string> command_line_arguments; to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  33 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  34 |   // Skip the first argument as it's the binary name.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  35 |   for (int i = 1; i < argc; i++) {
     | // Iterates according to int i = 1; i < argc; i++. Changing bounds or the source changes which entries are visited.
  36 |     command_line_arguments.push_back(Utf8FromUtf16(argv[i]));
     | // Calls or declares command_line_arguments.push_back with the shown arguments. Different inputs can change its result, selection or side effects.
  37 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  38 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  39 |   ::LocalFree(argv);
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  40 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  41 |   return command_line_arguments;
     | // Exits this function or callback with command_line_arguments. Its caller uses this return value or depends on the early exit.
  42 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  43 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  44 | std::string Utf8FromUtf16(const wchar_t* utf16_string) {
     | // Provides std::string Utf8FromUtf16(const wchar_t* utf16_string) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  45 |   if (utf16_string == nullptr) {
     | // Runs the following branch when utf16_string == nullptr is satisfied. Changing the test changes when this path runs.
  46 |     return std::string();
     | // Exits this function or callback with std::string(). Its caller uses this return value or depends on the early exit.
  47 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  48 |   // First, find the length of the string with a safe upper bound (CWE-126).
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  49 |   // UNICODE_STRING_MAX_CHARS (32767) is the maximum length of a UNICODE_STRING.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  50 |   int input_length = static_cast<int>(wcsnlen(utf16_string, UNICODE_STRING_MAX_CHARS));
     | // Initializes input_length from static_cast<int>(wcsnlen(utf16_string, UNICODE_STRING_MAX_CHARS)). Changing that initial value changes what later reads and calculations receive.
  51 |   // Now use that bounded length to determine the required buffer size.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  52 |   // When an explicit length is passed, WideCharToMultiByte does not include
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  53 |   // the null terminator in its returned size.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  54 |   int target_length = ::WideCharToMultiByte(
     | // Initializes target_length from ::WideCharToMultiByte(. Changing that initial value changes what later reads and calculations receive.
  55 |       CP_UTF8, WC_ERR_INVALID_CHARS, utf16_string,
     | // Continues the surrounding declaration or expression near int target_length = ::WideCharToMultiByte(. This value or token is interpreted with the adjacent lines.
  56 |       input_length, nullptr, 0, nullptr, nullptr);
     | // Continues the surrounding declaration or expression near CP_UTF8, WC_ERR_INVALID_CHARS, utf16_string,. This value or token is interpreted with the adjacent lines.
  57 |   std::string utf8_string;
     | // Continues the surrounding declaration or expression near input_length, nullptr, 0, nullptr, nullptr);. This value or token is interpreted with the adjacent lines.
  58 |   if (target_length == 0 || static_cast<size_t>(target_length) > utf8_string.max_size()) {
     | // Runs the following branch when target_length == 0 || static_cast<size_t>(target_length) > utf8_string.max_size() is satisfied. Changing the test changes when this path runs.
  59 |     return utf8_string;
     | // Exits this function or callback with utf8_string. Its caller uses this return value or depends on the early exit.
  60 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  61 |   utf8_string.resize(target_length);
     | // Calls or declares utf8_string.resize with the shown arguments. Different inputs can change its result, selection or side effects.
  62 |   int converted_length = ::WideCharToMultiByte(
     | // Initializes converted_length from ::WideCharToMultiByte(. Changing that initial value changes what later reads and calculations receive.
  63 |       CP_UTF8, WC_ERR_INVALID_CHARS, utf16_string,
     | // Continues the surrounding declaration or expression near int converted_length = ::WideCharToMultiByte(. This value or token is interpreted with the adjacent lines.
  64 |       input_length, utf8_string.data(), target_length, nullptr, nullptr);
     | // Continues the surrounding declaration or expression near CP_UTF8, WC_ERR_INVALID_CHARS, utf16_string,. This value or token is interpreted with the adjacent lines.
  65 |   if (converted_length == 0) {
     | // Runs the following branch when converted_length == 0 is satisfied. Changing the test changes when this path runs.
  66 |     return std::string();
     | // Exits this function or callback with std::string(). Its caller uses this return value or depends on the early exit.
  67 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  68 |   return utf8_string;
     | // Exits this function or callback with utf8_string. Its caller uses this return value or depends on the early exit.
  69 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
