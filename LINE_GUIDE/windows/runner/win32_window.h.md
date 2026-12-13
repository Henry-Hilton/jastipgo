# windows/runner/win32_window.h

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/win32_window.h)

102 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #ifndef RUNNER_WIN32_WINDOW_H_
     | // Provides #ifndef RUNNER_WIN32_WINDOW_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 | #define RUNNER_WIN32_WINDOW_H_
     | // Continues the surrounding declaration or expression near #ifndef RUNNER_WIN32_WINDOW_H_. This value or token is interpreted with the adjacent lines.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | #include <windows.h>
     | // Loads or exposes windows.h for this file. Moving the dependency requires updating this reference.
   5 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   6 | #include <functional>
     | // Loads or exposes functional for this file. Moving the dependency requires updating this reference.
   7 | #include <memory>
     | // Loads or exposes memory for this file. Moving the dependency requires updating this reference.
   8 | #include <string>
     | // Loads or exposes string for this file. Moving the dependency requires updating this reference.
   9 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  10 | // A class abstraction for a high DPI-aware Win32 Window. Intended to be
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 | // inherited from by classes that wish to specialize with custom
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 | // rendering and input handling
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | class Win32Window {
     | // Declares Win32Window and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  14 |  public:
     | // Continues the surrounding declaration or expression near class Win32Window {. This value or token is interpreted with the adjacent lines.
  15 |   struct Point {
     | // Declares Point and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  16 |     unsigned int x;
     | // Continues the surrounding declaration or expression near struct Point {. This value or token is interpreted with the adjacent lines.
  17 |     unsigned int y;
     | // Continues the surrounding declaration or expression near unsigned int x;. This value or token is interpreted with the adjacent lines.
  18 |     Point(unsigned int x, unsigned int y) : x(x), y(y) {}
     | // Calls or declares Point with the shown arguments. Different inputs can change its result, selection or side effects.
  19 |   };
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  20 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  21 |   struct Size {
     | // Declares Size and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  22 |     unsigned int width;
     | // Continues the surrounding declaration or expression near struct Size {. This value or token is interpreted with the adjacent lines.
  23 |     unsigned int height;
     | // Continues the surrounding declaration or expression near unsigned int width;. This value or token is interpreted with the adjacent lines.
  24 |     Size(unsigned int width, unsigned int height)
     | // Calls or declares Size with the shown arguments. Different inputs can change its result, selection or side effects.
  25 |         : width(width), height(height) {}
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  26 |   };
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  27 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  28 |   Win32Window();
     | // Calls or declares Win32Window with the shown arguments. Different inputs can change its result, selection or side effects.
  29 |   virtual ~Win32Window();
     | // Continues the surrounding declaration or expression near Win32Window();. This value or token is interpreted with the adjacent lines.
  30 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  31 |   // Creates a win32 window with |title| that is positioned and sized using
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 |   // |origin| and |size|. New windows are created on the default monitor. Window
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  33 |   // sizes are specified to the OS in physical pixels, hence to ensure a
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  34 |   // consistent size this function will scale the inputted width and height as
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  35 |   // as appropriate for the default monitor. The window is invisible until
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  36 |   // |Show| is called. Returns true if the window was created successfully.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  37 |   bool Create(const std::wstring& title, const Point& origin, const Size& size);
     | // Continues the surrounding declaration or expression near // |Show| is called. Returns true if the window was created successfully.. This value or token is interpreted with the adjacent lines.
  38 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  39 |   // Show the current window. Returns true if the window was successfully shown.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 |   bool Show();
     | // Continues the surrounding declaration or expression near // Show the current window. Returns true if the window was successfully shown.. This value or token is interpreted with the adjacent lines.
  41 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  42 |   // Release OS resources associated with window.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  43 |   void Destroy();
     | // Continues the surrounding declaration or expression near // Release OS resources associated with window.. This value or token is interpreted with the adjacent lines.
  44 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  45 |   // Inserts |content| into the window tree.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  46 |   void SetChildContent(HWND content);
     | // Continues the surrounding declaration or expression near // Inserts |content| into the window tree.. This value or token is interpreted with the adjacent lines.
  47 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  48 |   // Returns the backing Window handle to enable clients to set icon and other
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  49 |   // window properties. Returns nullptr if the window has been destroyed.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  50 |   HWND GetHandle();
     | // Continues the surrounding declaration or expression near // window properties. Returns nullptr if the window has been destroyed.. This value or token is interpreted with the adjacent lines.
  51 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  52 |   // If true, closing this window will quit the application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  53 |   void SetQuitOnClose(bool quit_on_close);
     | // Continues the surrounding declaration or expression near // If true, closing this window will quit the application.. This value or token is interpreted with the adjacent lines.
  54 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  55 |   // Return a RECT representing the bounds of the current client area.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  56 |   RECT GetClientArea();
     | // Continues the surrounding declaration or expression near // Return a RECT representing the bounds of the current client area.. This value or token is interpreted with the adjacent lines.
  57 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  58 |  protected:
     | // Provides protected: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  59 |   // Processes and route salient window messages for mouse handling,
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  60 |   // size change and DPI. Delegates handling of these to member overloads that
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  61 |   // inheriting classes can handle.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  62 |   virtual LRESULT MessageHandler(HWND window,
     | // Continues the surrounding declaration or expression near // inheriting classes can handle.. This value or token is interpreted with the adjacent lines.
  63 |                                  UINT const message,
     | // Continues the surrounding declaration or expression near virtual LRESULT MessageHandler(HWND window,. This value or token is interpreted with the adjacent lines.
  64 |                                  WPARAM const wparam,
     | // Continues the surrounding declaration or expression near UINT const message,. This value or token is interpreted with the adjacent lines.
  65 |                                  LPARAM const lparam) noexcept;
     | // Continues the surrounding declaration or expression near WPARAM const wparam,. This value or token is interpreted with the adjacent lines.
  66 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  67 |   // Called when CreateAndShow is called, allowing subclass window-related
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  68 |   // setup. Subclasses should return false if setup fails.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  69 |   virtual bool OnCreate();
     | // Continues the surrounding declaration or expression near // setup. Subclasses should return false if setup fails.. This value or token is interpreted with the adjacent lines.
  70 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  71 |   // Called when Destroy is called.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  72 |   virtual void OnDestroy();
     | // Continues the surrounding declaration or expression near // Called when Destroy is called.. This value or token is interpreted with the adjacent lines.
  73 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  74 |  private:
     | // Provides private: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  75 |   friend class WindowClassRegistrar;
     | // Continues the surrounding declaration or expression near private:. This value or token is interpreted with the adjacent lines.
  76 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  77 |   // OS callback called by message pump. Handles the WM_NCCREATE message which
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  78 |   // is passed when the non-client area is being created and enables automatic
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  79 |   // non-client DPI scaling so that the non-client area automatically
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  80 |   // responds to changes in DPI. All other messages are handled by
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  81 |   // MessageHandler.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  82 |   static LRESULT CALLBACK WndProc(HWND const window,
     | // Continues the surrounding declaration or expression near // MessageHandler.. This value or token is interpreted with the adjacent lines.
  83 |                                   UINT const message,
     | // Continues the surrounding declaration or expression near static LRESULT CALLBACK WndProc(HWND const window,. This value or token is interpreted with the adjacent lines.
  84 |                                   WPARAM const wparam,
     | // Continues the surrounding declaration or expression near UINT const message,. This value or token is interpreted with the adjacent lines.
  85 |                                   LPARAM const lparam) noexcept;
     | // Continues the surrounding declaration or expression near WPARAM const wparam,. This value or token is interpreted with the adjacent lines.
  86 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  87 |   // Retrieves a class instance pointer for |window|
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  88 |   static Win32Window* GetThisFromHandle(HWND const window) noexcept;
     | // Continues the surrounding declaration or expression near // Retrieves a class instance pointer for |window|. This value or token is interpreted with the adjacent lines.
  89 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  90 |   // Update the window frame's theme to match the system theme.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  91 |   static void UpdateTheme(HWND const window);
     | // Continues the surrounding declaration or expression near // Update the window frame's theme to match the system theme.. This value or token is interpreted with the adjacent lines.
  92 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  93 |   bool quit_on_close_ = false;
     | // Initializes quit_on_close_ from false. Changing that initial value changes what later reads and calculations receive.
  94 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  95 |   // window handle for top level window.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  96 |   HWND window_handle_ = nullptr;
     | // Continues the surrounding declaration or expression near // window handle for top level window.. This value or token is interpreted with the adjacent lines.
  97 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  98 |   // window handle for hosted content.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  99 |   HWND child_content_ = nullptr;
     | // Continues the surrounding declaration or expression near // window handle for hosted content.. This value or token is interpreted with the adjacent lines.
 100 | };
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 101 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 102 | #endif  // RUNNER_WIN32_WINDOW_H_
     | // Provides #endif  // RUNNER_WIN32_WINDOW_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
````
