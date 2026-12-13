# windows/runner/main.cpp

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/main.cpp)

43 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #include <flutter/dart_project.h>
     | // Loads or exposes flutter/dart_project.h for this file. Moving the dependency requires updating this reference.
   2 | #include <flutter/flutter_view_controller.h>
     | // Loads or exposes flutter/flutter_view_controller.h for this file. Moving the dependency requires updating this reference.
   3 | #include <windows.h>
     | // Loads or exposes windows.h for this file. Moving the dependency requires updating this reference.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | #include "flutter_window.h"
     | // Loads or exposes flutter_window.h for this file. Moving the dependency requires updating this reference.
   6 | #include "utils.h"
     | // Loads or exposes utils.h for this file. Moving the dependency requires updating this reference.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
     | // Provides int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev, to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   9 |                       _In_ wchar_t *command_line, _In_ int show_command) {
     | // Continues the surrounding declaration or expression near int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,. This value or token is interpreted with the adjacent lines.
  10 |   // Attach to console when present (e.g., 'flutter run') or create a
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 |   // new console when running with a debugger.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 |   if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
     | // Runs the following branch when !::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent() is satisfied. Changing the test changes when this path runs.
  13 |     CreateAndAttachConsole();
     | // Calls or declares CreateAndAttachConsole with the shown arguments. Different inputs can change its result, selection or side effects.
  14 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  15 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  16 |   // Initialize COM, so that it is available for use in the library and/or
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  17 |   // plugins.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  18 |   ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  19 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  20 |   flutter::DartProject project(L"data");
     | // Provides flutter::DartProject project(L"data"); to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 |   std::vector<std::string> command_line_arguments =
     | // Provides std::vector<std::string> command_line_arguments = to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  23 |       GetCommandLineArguments();
     | // Calls or declares GetCommandLineArguments with the shown arguments. Different inputs can change its result, selection or side effects.
  24 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  25 |   project.set_dart_entrypoint_arguments(std::move(command_line_arguments));
     | // Calls or declares project.set_dart_entrypoint_arguments with the shown arguments. Different inputs can change its result, selection or side effects.
  26 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  27 |   FlutterWindow window(project);
     | // Provides FlutterWindow window(project); to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  28 |   Win32Window::Point origin(10, 10);
     | // Continues the surrounding declaration or expression near FlutterWindow window(project);. This value or token is interpreted with the adjacent lines.
  29 |   Win32Window::Size size(1280, 720);
     | // Continues the surrounding declaration or expression near Win32Window::Point origin(10, 10);. This value or token is interpreted with the adjacent lines.
  30 |   if (!window.Create(L"jastipgo", origin, size)) {
     | // Runs the following branch when !window.Create(L"jastipgo", origin, size) is satisfied. Changing the test changes when this path runs.
  31 |     return EXIT_FAILURE;
     | // Exits this function or callback with EXIT_FAILURE. Its caller uses this return value or depends on the early exit.
  32 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  33 |   window.SetQuitOnClose(true);
     | // Calls or declares window.SetQuitOnClose with the shown arguments. Different inputs can change its result, selection or side effects.
  34 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  35 |   ::MSG msg;
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  36 |   while (::GetMessage(&msg, nullptr, 0, 0)) {
     | // Iterates according to ::GetMessage(&msg, nullptr, 0, 0). Changing bounds or the source changes which entries are visited.
  37 |     ::TranslateMessage(&msg);
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  38 |     ::DispatchMessage(&msg);
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  39 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  40 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  41 |   ::CoUninitialize();
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  42 |   return EXIT_SUCCESS;
     | // Exits this function or callback with EXIT_SUCCESS. Its caller uses this return value or depends on the early exit.
  43 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
