# windows/runner/flutter_window.h

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/flutter_window.h)

33 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #ifndef RUNNER_FLUTTER_WINDOW_H_
     | // Provides #ifndef RUNNER_FLUTTER_WINDOW_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 | #define RUNNER_FLUTTER_WINDOW_H_
     | // Continues the surrounding declaration or expression near #ifndef RUNNER_FLUTTER_WINDOW_H_. This value or token is interpreted with the adjacent lines.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | #include <flutter/dart_project.h>
     | // Loads or exposes flutter/dart_project.h for this file. Moving the dependency requires updating this reference.
   5 | #include <flutter/flutter_view_controller.h>
     | // Loads or exposes flutter/flutter_view_controller.h for this file. Moving the dependency requires updating this reference.
   6 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   7 | #include <memory>
     | // Loads or exposes memory for this file. Moving the dependency requires updating this reference.
   8 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   9 | #include "win32_window.h"
     | // Loads or exposes win32_window.h for this file. Moving the dependency requires updating this reference.
  10 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  11 | // A window that does nothing but host a Flutter view.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 | class FlutterWindow : public Win32Window {
     | // Declares FlutterWindow and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  13 |  public:
     | // Continues the surrounding declaration or expression near class FlutterWindow : public Win32Window {. This value or token is interpreted with the adjacent lines.
  14 |   // Creates a new FlutterWindow hosting a Flutter view running |project|.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 |   explicit FlutterWindow(const flutter::DartProject& project);
     | // Continues the surrounding declaration or expression near // Creates a new FlutterWindow hosting a Flutter view running |project|.. This value or token is interpreted with the adjacent lines.
  16 |   virtual ~FlutterWindow();
     | // Continues the surrounding declaration or expression near explicit FlutterWindow(const flutter::DartProject& project);. This value or token is interpreted with the adjacent lines.
  17 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  18 |  protected:
     | // Provides protected: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  19 |   // Win32Window:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 |   bool OnCreate() override;
     | // Continues the surrounding declaration or expression near // Win32Window:. This value or token is interpreted with the adjacent lines.
  21 |   void OnDestroy() override;
     | // Continues the surrounding declaration or expression near bool OnCreate() override;. This value or token is interpreted with the adjacent lines.
  22 |   LRESULT MessageHandler(HWND window, UINT const message, WPARAM const wparam,
     | // Continues the surrounding declaration or expression near void OnDestroy() override;. This value or token is interpreted with the adjacent lines.
  23 |                          LPARAM const lparam) noexcept override;
     | // Continues the surrounding declaration or expression near LRESULT MessageHandler(HWND window, UINT const message, WPARAM const wparam,. This value or token is interpreted with the adjacent lines.
  24 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  25 |  private:
     | // Provides private: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  26 |   // The project to run.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  27 |   flutter::DartProject project_;
     | // Continues the surrounding declaration or expression near // The project to run.. This value or token is interpreted with the adjacent lines.
  28 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  29 |   // The Flutter instance hosted by this window.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  30 |   std::unique_ptr<flutter::FlutterViewController> flutter_controller_;
     | // Continues the surrounding declaration or expression near // The Flutter instance hosted by this window.. This value or token is interpreted with the adjacent lines.
  31 | };
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  32 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  33 | #endif  // RUNNER_FLUTTER_WINDOW_H_
     | // Provides #endif  // RUNNER_FLUTTER_WINDOW_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
````
