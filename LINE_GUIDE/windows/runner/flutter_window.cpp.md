# windows/runner/flutter_window.cpp

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/flutter_window.cpp)

71 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #include "flutter_window.h"
     | // Loads or exposes flutter_window.h for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | #include <optional>
     | // Loads or exposes optional for this file. Moving the dependency requires updating this reference.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | #include "flutter/generated_plugin_registrant.h"
     | // Loads or exposes flutter/generated_plugin_registrant.h for this file. Moving the dependency requires updating this reference.
   6 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   7 | FlutterWindow::FlutterWindow(const flutter::DartProject& project)
     | // Provides FlutterWindow::FlutterWindow(const flutter::DartProject& project) to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   8 |     : project_(project) {}
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
   9 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  10 | FlutterWindow::~FlutterWindow() {}
     | // Provides FlutterWindow::~FlutterWindow() {} to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  11 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  12 | bool FlutterWindow::OnCreate() {
     | // Provides bool FlutterWindow::OnCreate() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  13 |   if (!Win32Window::OnCreate()) {
     | // Runs the following branch when !Win32Window::OnCreate() is satisfied. Changing the test changes when this path runs.
  14 |     return false;
     | // Exits this function or callback with false. Its caller uses this return value or depends on the early exit.
  15 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  16 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  17 |   RECT frame = GetClientArea();
     | // Provides RECT frame = GetClientArea(); to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 |   // The size here must match the window dimensions to avoid unnecessary surface
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 |   // creation / destruction in the startup path.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 |   flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
     | // Updates flutter_controller_ using std::make_unique<flutter::FlutterViewController>(. Later reads see this changed value.
  22 |       frame.right - frame.left, frame.bottom - frame.top, project_);
     | // Continues the surrounding declaration or expression near flutter_controller_ = std::make_unique<flutter::FlutterViewController>(. This value or token is interpreted with the adjacent lines.
  23 |   // Ensure that basic setup of the controller was successful.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 |   if (!flutter_controller_->engine() || !flutter_controller_->view()) {
     | // Runs the following branch when !flutter_controller_->engine() || !flutter_controller_->view() is satisfied. Changing the test changes when this path runs.
  25 |     return false;
     | // Exits this function or callback with false. Its caller uses this return value or depends on the early exit.
  26 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  27 |   RegisterPlugins(flutter_controller_->engine());
     | // Calls or declares RegisterPlugins with the shown arguments. Different inputs can change its result, selection or side effects.
  28 |   SetChildContent(flutter_controller_->view()->GetNativeWindow());
     | // Calls or declares SetChildContent with the shown arguments. Different inputs can change its result, selection or side effects.
  29 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  30 |   flutter_controller_->engine()->SetNextFrameCallback([&]() {
     | // Provides flutter_controller_->engine()->SetNextFrameCallback([&]() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  31 |     this->Show();
     | // Continues the surrounding declaration or expression near flutter_controller_->engine()->SetNextFrameCallback([&]() {. This value or token is interpreted with the adjacent lines.
  32 |   });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  33 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  34 |   // Flutter can complete the first frame before the "show window" callback is
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  35 |   // registered. The following call ensures a frame is pending to ensure the
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  36 |   // window is shown. It is a no-op if the first frame hasn't completed yet.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  37 |   flutter_controller_->ForceRedraw();
     | // Continues the surrounding declaration or expression near // window is shown. It is a no-op if the first frame hasn't completed yet.. This value or token is interpreted with the adjacent lines.
  38 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  39 |   return true;
     | // Exits this function or callback with true. Its caller uses this return value or depends on the early exit.
  40 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  41 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  42 | void FlutterWindow::OnDestroy() {
     | // Provides void FlutterWindow::OnDestroy() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  43 |   if (flutter_controller_) {
     | // Runs the following branch when flutter_controller_ is satisfied. Changing the test changes when this path runs.
  44 |     flutter_controller_ = nullptr;
     | // Updates flutter_controller_ using nullptr. Later reads see this changed value.
  45 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  46 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  47 |   Win32Window::OnDestroy();
     | // Provides Win32Window::OnDestroy(); to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  48 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  49 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  50 | LRESULT
     | // Provides LRESULT to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  51 | FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
     | // Continues the surrounding declaration or expression near LRESULT. This value or token is interpreted with the adjacent lines.
  52 |                               WPARAM const wparam,
     | // Continues the surrounding declaration or expression near FlutterWindow::MessageHandler(HWND hwnd, UINT const message,. This value or token is interpreted with the adjacent lines.
  53 |                               LPARAM const lparam) noexcept {
     | // Continues the surrounding declaration or expression near WPARAM const wparam,. This value or token is interpreted with the adjacent lines.
  54 |   // Give Flutter, including plugins, an opportunity to handle window messages.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  55 |   if (flutter_controller_) {
     | // Runs the following branch when flutter_controller_ is satisfied. Changing the test changes when this path runs.
  56 |     std::optional<LRESULT> result =
     | // Continues the surrounding declaration or expression near if (flutter_controller_) {. This value or token is interpreted with the adjacent lines.
  57 |         flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
     | // Continues the surrounding declaration or expression near std::optional<LRESULT> result =. This value or token is interpreted with the adjacent lines.
  58 |                                                       lparam);
     | // Continues the surrounding declaration or expression near flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,. This value or token is interpreted with the adjacent lines.
  59 |     if (result) {
     | // Runs the following branch when result is satisfied. Changing the test changes when this path runs.
  60 |       return *result;
     | // Exits this function or callback with *result. Its caller uses this return value or depends on the early exit.
  61 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  62 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  63 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  64 |   switch (message) {
     | // Calls or declares switch with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |     case WM_FONTCHANGE:
     | // Dispatches WM_FONTCHANGE to the following branch. Renaming it requires updating its caller.
  66 |       flutter_controller_->engine()->ReloadSystemFonts();
     | // Continues the surrounding declaration or expression near case WM_FONTCHANGE:. This value or token is interpreted with the adjacent lines.
  67 |       break;
     | // Continues the surrounding declaration or expression near flutter_controller_->engine()->ReloadSystemFonts();. This value or token is interpreted with the adjacent lines.
  68 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  69 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  70 |   return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
     | // Exits this function or callback with Win32Window::MessageHandler(hwnd, message, wparam, lparam). Its caller uses this return value or depends on the early exit.
  71 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
