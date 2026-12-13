# windows/runner/win32_window.cpp

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/win32_window.cpp)

288 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #include "win32_window.h"
     | // Loads or exposes win32_window.h for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | #include <dwmapi.h>
     | // Loads or exposes dwmapi.h for this file. Moving the dependency requires updating this reference.
   4 | #include <flutter_windows.h>
     | // Loads or exposes flutter_windows.h for this file. Moving the dependency requires updating this reference.
   5 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   6 | #include "resource.h"
     | // Loads or exposes resource.h for this file. Moving the dependency requires updating this reference.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | namespace {
     | // Provides namespace { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   9 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  10 | /// Window attribute that enables dark mode window decorations.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 | ///
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 | /// Redefined in case the developer's machine has a Windows SDK older than
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | /// version 10.0.22000.0.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 | /// See: https://docs.microsoft.com/windows/win32/api/dwmapi/ne-dwmapi-dwmwindowattribute
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 | #ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
     | // Continues the surrounding declaration or expression near /// See: https://docs.microsoft.com/windows/win32/api/dwmapi/ne-dwmapi-dwmwindowattri. This value or token is interpreted with the adjacent lines.
  16 | #define DWMWA_USE_IMMERSIVE_DARK_MODE 20
     | // Continues the surrounding declaration or expression near #ifndef DWMWA_USE_IMMERSIVE_DARK_MODE. This value or token is interpreted with the adjacent lines.
  17 | #endif
     | // Continues the surrounding declaration or expression near #define DWMWA_USE_IMMERSIVE_DARK_MODE 20. This value or token is interpreted with the adjacent lines.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 | constexpr const wchar_t kWindowClassName[] = L"FLUTTER_RUNNER_WIN32_WINDOW";
     | // Provides constexpr const wchar_t kWindowClassName[] = L"FLUTTER_RUNNER_WIN32_WINDOW"; to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  20 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  21 | /// Registry key for app theme preference.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  22 | ///
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  23 | /// A value of 0 indicates apps should use dark mode. A non-zero or missing
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 | /// value indicates apps should use light mode.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  25 | constexpr const wchar_t kGetPreferredBrightnessRegKey[] =
     | // Continues the surrounding declaration or expression near /// value indicates apps should use light mode.. This value or token is interpreted with the adjacent lines.
  26 |   L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize";
     | // Continues the surrounding declaration or expression near constexpr const wchar_t kGetPreferredBrightnessRegKey[] =. This value or token is interpreted with the adjacent lines.
  27 | constexpr const wchar_t kGetPreferredBrightnessRegValue[] = L"AppsUseLightTheme";
     | // Continues the surrounding declaration or expression near L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize";. This value or token is interpreted with the adjacent lines.
  28 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  29 | // The number of Win32Window objects that currently exist.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  30 | static int g_active_window_count = 0;
     | // Initializes int g_active_window_count from 0. Changing that initial value changes what later reads and calculations receive.
  31 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  32 | using EnableNonClientDpiScaling = BOOL __stdcall(HWND hwnd);
     | // Provides using EnableNonClientDpiScaling = BOOL __stdcall(HWND hwnd); to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  33 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  34 | // Scale helper to convert logical scaler values to physical using passed in
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  35 | // scale factor
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  36 | int Scale(int source, double scale_factor) {
     | // Continues the surrounding declaration or expression near // scale factor. This value or token is interpreted with the adjacent lines.
  37 |   return static_cast<int>(source * scale_factor);
     | // Exits this function or callback with static_cast<int>(source * scale_factor). Its caller uses this return value or depends on the early exit.
  38 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  39 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  40 | // Dynamically loads the |EnableNonClientDpiScaling| from the User32 module.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  41 | // This API is only needed for PerMonitor V1 awareness mode.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  42 | void EnableFullDpiSupportIfAvailable(HWND hwnd) {
     | // Continues the surrounding declaration or expression near // This API is only needed for PerMonitor V1 awareness mode.. This value or token is interpreted with the adjacent lines.
  43 |   HMODULE user32_module = LoadLibraryA("User32.dll");
     | // Continues the surrounding declaration or expression near void EnableFullDpiSupportIfAvailable(HWND hwnd) {. This value or token is interpreted with the adjacent lines.
  44 |   if (!user32_module) {
     | // Runs the following branch when !user32_module is satisfied. Changing the test changes when this path runs.
  45 |     return;
     | // Exits this function or callback with no value. Its caller uses this return value or depends on the early exit.
  46 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  47 |   auto enable_non_client_dpi_scaling =
     | // Initializes enable_non_client_dpi_scaling from the expression below. Changing that initial value changes what later reads and calculations receive.
  48 |       reinterpret_cast<EnableNonClientDpiScaling*>(
     | // Continues the surrounding declaration or expression near auto enable_non_client_dpi_scaling =. This value or token is interpreted with the adjacent lines.
  49 |           GetProcAddress(user32_module, "EnableNonClientDpiScaling"));
     | // Calls or declares GetProcAddress with the shown arguments. Different inputs can change its result, selection or side effects.
  50 |   if (enable_non_client_dpi_scaling != nullptr) {
     | // Runs the following branch when enable_non_client_dpi_scaling != nullptr is satisfied. Changing the test changes when this path runs.
  51 |     enable_non_client_dpi_scaling(hwnd);
     | // Calls or declares enable_non_client_dpi_scaling with the shown arguments. Different inputs can change its result, selection or side effects.
  52 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  53 |   FreeLibrary(user32_module);
     | // Calls or declares FreeLibrary with the shown arguments. Different inputs can change its result, selection or side effects.
  54 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  55 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  56 | }  // namespace
     | // Provides }  // namespace to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  57 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  58 | // Manages the Win32Window's window class registration.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  59 | class WindowClassRegistrar {
     | // Declares WindowClassRegistrar and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  60 |  public:
     | // Continues the surrounding declaration or expression near class WindowClassRegistrar {. This value or token is interpreted with the adjacent lines.
  61 |   ~WindowClassRegistrar() = default;
     | // Continues the surrounding declaration or expression near public:. This value or token is interpreted with the adjacent lines.
  62 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  63 |   // Returns the singleton registrar instance.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  64 |   static WindowClassRegistrar* GetInstance() {
     | // Continues the surrounding declaration or expression near // Returns the singleton registrar instance.. This value or token is interpreted with the adjacent lines.
  65 |     if (!instance_) {
     | // Runs the following branch when !instance_ is satisfied. Changing the test changes when this path runs.
  66 |       instance_ = new WindowClassRegistrar();
     | // Updates instance_ using new WindowClassRegistrar(). Later reads see this changed value.
  67 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  68 |     return instance_;
     | // Exits this function or callback with instance_. Its caller uses this return value or depends on the early exit.
  69 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  70 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  71 |   // Returns the name of the window class, registering the class if it hasn't
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  72 |   // previously been registered.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  73 |   const wchar_t* GetWindowClass();
     | // Continues the surrounding declaration or expression near // previously been registered.. This value or token is interpreted with the adjacent lines.
  74 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  75 |   // Unregisters the window class. Should only be called if there are no
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  76 |   // instances of the window.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  77 |   void UnregisterWindowClass();
     | // Continues the surrounding declaration or expression near // instances of the window.. This value or token is interpreted with the adjacent lines.
  78 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  79 |  private:
     | // Provides private: to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  80 |   WindowClassRegistrar() = default;
     | // Calls or declares WindowClassRegistrar with the shown arguments. Different inputs can change its result, selection or side effects.
  81 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  82 |   static WindowClassRegistrar* instance_;
     | // Provides static WindowClassRegistrar* instance_; to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  83 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  84 |   bool class_registered_ = false;
     | // Initializes class_registered_ from false. Changing that initial value changes what later reads and calculations receive.
  85 | };
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  86 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  87 | WindowClassRegistrar* WindowClassRegistrar::instance_ = nullptr;
     | // Provides WindowClassRegistrar* WindowClassRegistrar::instance_ = nullptr; to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  88 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  89 | const wchar_t* WindowClassRegistrar::GetWindowClass() {
     | // Provides const wchar_t* WindowClassRegistrar::GetWindowClass() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  90 |   if (!class_registered_) {
     | // Runs the following branch when !class_registered_ is satisfied. Changing the test changes when this path runs.
  91 |     WNDCLASS window_class{};
     | // Continues the surrounding declaration or expression near if (!class_registered_) {. This value or token is interpreted with the adjacent lines.
  92 |     window_class.hCursor = LoadCursor(nullptr, IDC_ARROW);
     | // Updates window_class.hCursor using LoadCursor(nullptr, IDC_ARROW). Later reads see this changed value.
  93 |     window_class.lpszClassName = kWindowClassName;
     | // Updates window_class.lpszClassName using kWindowClassName. Later reads see this changed value.
  94 |     window_class.style = CS_HREDRAW | CS_VREDRAW;
     | // Updates window_class.style using CS_HREDRAW | CS_VREDRAW. Later reads see this changed value.
  95 |     window_class.cbClsExtra = 0;
     | // Updates window_class.cbClsExtra using 0. Later reads see this changed value.
  96 |     window_class.cbWndExtra = 0;
     | // Updates window_class.cbWndExtra using 0. Later reads see this changed value.
  97 |     window_class.hInstance = GetModuleHandle(nullptr);
     | // Updates window_class.hInstance using GetModuleHandle(nullptr). Later reads see this changed value.
  98 |     window_class.hIcon =
     | // Updates window_class.hIcon using the operation shown. Later reads see this changed value.
  99 |         LoadIcon(window_class.hInstance, MAKEINTRESOURCE(IDI_APP_ICON));
     | // Calls or declares LoadIcon with the shown arguments. Different inputs can change its result, selection or side effects.
 100 |     window_class.hbrBackground = 0;
     | // Updates window_class.hbrBackground using 0. Later reads see this changed value.
 101 |     window_class.lpszMenuName = nullptr;
     | // Updates window_class.lpszMenuName using nullptr. Later reads see this changed value.
 102 |     window_class.lpfnWndProc = Win32Window::WndProc;
     | // Updates window_class.lpfnWndProc using Win32Window::WndProc. Later reads see this changed value.
 103 |     RegisterClass(&window_class);
     | // Calls or declares RegisterClass with the shown arguments. Different inputs can change its result, selection or side effects.
 104 |     class_registered_ = true;
     | // Updates class_registered_ using true. Later reads see this changed value.
 105 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 106 |   return kWindowClassName;
     | // Exits this function or callback with kWindowClassName. Its caller uses this return value or depends on the early exit.
 107 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 108 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 109 | void WindowClassRegistrar::UnregisterWindowClass() {
     | // Provides void WindowClassRegistrar::UnregisterWindowClass() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 110 |   UnregisterClass(kWindowClassName, nullptr);
     | // Calls or declares UnregisterClass with the shown arguments. Different inputs can change its result, selection or side effects.
 111 |   class_registered_ = false;
     | // Updates class_registered_ using false. Later reads see this changed value.
 112 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 113 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 114 | Win32Window::Win32Window() {
     | // Provides Win32Window::Win32Window() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 115 |   ++g_active_window_count;
     | // Continues the surrounding declaration or expression near Win32Window::Win32Window() {. This value or token is interpreted with the adjacent lines.
 116 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 117 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 118 | Win32Window::~Win32Window() {
     | // Provides Win32Window::~Win32Window() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 119 |   --g_active_window_count;
     | // Continues the surrounding declaration or expression near Win32Window::~Win32Window() {. This value or token is interpreted with the adjacent lines.
 120 |   Destroy();
     | // Calls or declares Destroy with the shown arguments. Different inputs can change its result, selection or side effects.
 121 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 122 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 123 | bool Win32Window::Create(const std::wstring& title,
     | // Provides bool Win32Window::Create(const std::wstring& title, to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 124 |                          const Point& origin,
     | // Continues the surrounding declaration or expression near bool Win32Window::Create(const std::wstring& title,. This value or token is interpreted with the adjacent lines.
 125 |                          const Size& size) {
     | // Continues the surrounding declaration or expression near const Point& origin,. This value or token is interpreted with the adjacent lines.
 126 |   Destroy();
     | // Calls or declares Destroy with the shown arguments. Different inputs can change its result, selection or side effects.
 127 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 128 |   const wchar_t* window_class =
     | // Initializes wchar_t* window_class from the expression below. Changing that initial value changes what later reads and calculations receive.
 129 |       WindowClassRegistrar::GetInstance()->GetWindowClass();
     | // Continues the surrounding declaration or expression near const wchar_t* window_class =. This value or token is interpreted with the adjacent lines.
 130 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 131 |   const POINT target_point = {static_cast<LONG>(origin.x),
     | // Initializes POINT target_point from {static_cast<LONG>(origin.x). Changing that initial value changes what later reads and calculations receive.
 132 |                               static_cast<LONG>(origin.y)};
     | // Continues the surrounding declaration or expression near const POINT target_point = {static_cast<LONG>(origin.x),. This value or token is interpreted with the adjacent lines.
 133 |   HMONITOR monitor = MonitorFromPoint(target_point, MONITOR_DEFAULTTONEAREST);
     | // Continues the surrounding declaration or expression near static_cast<LONG>(origin.y)};. This value or token is interpreted with the adjacent lines.
 134 |   UINT dpi = FlutterDesktopGetDpiForMonitor(monitor);
     | // Continues the surrounding declaration or expression near HMONITOR monitor = MonitorFromPoint(target_point, MONITOR_DEFAULTTONEAREST);. This value or token is interpreted with the adjacent lines.
 135 |   double scale_factor = dpi / 96.0;
     | // Continues the surrounding declaration or expression near UINT dpi = FlutterDesktopGetDpiForMonitor(monitor);. This value or token is interpreted with the adjacent lines.
 136 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 137 |   HWND window = CreateWindow(
     | // Provides HWND window = CreateWindow( to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 138 |       window_class, title.c_str(), WS_OVERLAPPEDWINDOW,
     | // Continues the surrounding declaration or expression near HWND window = CreateWindow(. This value or token is interpreted with the adjacent lines.
 139 |       Scale(origin.x, scale_factor), Scale(origin.y, scale_factor),
     | // Calls or declares Scale with the shown arguments. Different inputs can change its result, selection or side effects.
 140 |       Scale(size.width, scale_factor), Scale(size.height, scale_factor),
     | // Calls or declares Scale with the shown arguments. Different inputs can change its result, selection or side effects.
 141 |       nullptr, nullptr, GetModuleHandle(nullptr), this);
     | // Continues the surrounding declaration or expression near Scale(size.width, scale_factor), Scale(size.height, scale_factor),. This value or token is interpreted with the adjacent lines.
 142 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 143 |   if (!window) {
     | // Runs the following branch when !window is satisfied. Changing the test changes when this path runs.
 144 |     return false;
     | // Exits this function or callback with false. Its caller uses this return value or depends on the early exit.
 145 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 146 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 147 |   UpdateTheme(window);
     | // Calls or declares UpdateTheme with the shown arguments. Different inputs can change its result, selection or side effects.
 148 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 149 |   return OnCreate();
     | // Exits this function or callback with OnCreate(). Its caller uses this return value or depends on the early exit.
 150 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 151 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 152 | bool Win32Window::Show() {
     | // Provides bool Win32Window::Show() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 153 |   return ShowWindow(window_handle_, SW_SHOWNORMAL);
     | // Exits this function or callback with ShowWindow(window_handle_, SW_SHOWNORMAL). Its caller uses this return value or depends on the early exit.
 154 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 155 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 156 | // static
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 157 | LRESULT CALLBACK Win32Window::WndProc(HWND const window,
     | // Continues the surrounding declaration or expression near // static. This value or token is interpreted with the adjacent lines.
 158 |                                       UINT const message,
     | // Continues the surrounding declaration or expression near LRESULT CALLBACK Win32Window::WndProc(HWND const window,. This value or token is interpreted with the adjacent lines.
 159 |                                       WPARAM const wparam,
     | // Continues the surrounding declaration or expression near UINT const message,. This value or token is interpreted with the adjacent lines.
 160 |                                       LPARAM const lparam) noexcept {
     | // Continues the surrounding declaration or expression near WPARAM const wparam,. This value or token is interpreted with the adjacent lines.
 161 |   if (message == WM_NCCREATE) {
     | // Runs the following branch when message == WM_NCCREATE is satisfied. Changing the test changes when this path runs.
 162 |     auto window_struct = reinterpret_cast<CREATESTRUCT*>(lparam);
     | // Initializes window_struct from reinterpret_cast<CREATESTRUCT*>(lparam). Changing that initial value changes what later reads and calculations receive.
 163 |     SetWindowLongPtr(window, GWLP_USERDATA,
     | // Calls or declares SetWindowLongPtr with the shown arguments. Different inputs can change its result, selection or side effects.
 164 |                      reinterpret_cast<LONG_PTR>(window_struct->lpCreateParams));
     | // Continues the surrounding declaration or expression near SetWindowLongPtr(window, GWLP_USERDATA,. This value or token is interpreted with the adjacent lines.
 165 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 166 |     auto that = static_cast<Win32Window*>(window_struct->lpCreateParams);
     | // Initializes that from static_cast<Win32Window*>(window_struct->lpCreateParams). Changing that initial value changes what later reads and calculations receive.
 167 |     EnableFullDpiSupportIfAvailable(window);
     | // Calls or declares EnableFullDpiSupportIfAvailable with the shown arguments. Different inputs can change its result, selection or side effects.
 168 |     that->window_handle_ = window;
     | // Continues the surrounding declaration or expression near EnableFullDpiSupportIfAvailable(window);. This value or token is interpreted with the adjacent lines.
 169 |   } else if (Win32Window* that = GetThisFromHandle(window)) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 170 |     return that->MessageHandler(window, message, wparam, lparam);
     | // Exits this function or callback with that->MessageHandler(window, message, wparam, lparam). Its caller uses this return value or depends on the early exit.
 171 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 172 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 173 |   return DefWindowProc(window, message, wparam, lparam);
     | // Exits this function or callback with DefWindowProc(window, message, wparam, lparam). Its caller uses this return value or depends on the early exit.
 174 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 175 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 176 | LRESULT
     | // Provides LRESULT to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 177 | Win32Window::MessageHandler(HWND hwnd,
     | // Continues the surrounding declaration or expression near LRESULT. This value or token is interpreted with the adjacent lines.
 178 |                             UINT const message,
     | // Continues the surrounding declaration or expression near Win32Window::MessageHandler(HWND hwnd,. This value or token is interpreted with the adjacent lines.
 179 |                             WPARAM const wparam,
     | // Continues the surrounding declaration or expression near UINT const message,. This value or token is interpreted with the adjacent lines.
 180 |                             LPARAM const lparam) noexcept {
     | // Continues the surrounding declaration or expression near WPARAM const wparam,. This value or token is interpreted with the adjacent lines.
 181 |   switch (message) {
     | // Calls or declares switch with the shown arguments. Different inputs can change its result, selection or side effects.
 182 |     case WM_DESTROY:
     | // Dispatches WM_DESTROY to the following branch. Renaming it requires updating its caller.
 183 |       window_handle_ = nullptr;
     | // Updates window_handle_ using nullptr. Later reads see this changed value.
 184 |       Destroy();
     | // Calls or declares Destroy with the shown arguments. Different inputs can change its result, selection or side effects.
 185 |       if (quit_on_close_) {
     | // Runs the following branch when quit_on_close_ is satisfied. Changing the test changes when this path runs.
 186 |         PostQuitMessage(0);
     | // Calls or declares PostQuitMessage with the shown arguments. Different inputs can change its result, selection or side effects.
 187 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 188 |       return 0;
     | // Exits this function or callback with 0. Its caller uses this return value or depends on the early exit.
 189 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 190 |     case WM_DPICHANGED: {
     | // Dispatches WM_DPICHANGED: { to the following branch. Renaming it requires updating its caller.
 191 |       auto newRectSize = reinterpret_cast<RECT*>(lparam);
     | // Initializes newRectSize from reinterpret_cast<RECT*>(lparam). Changing that initial value changes what later reads and calculations receive.
 192 |       LONG newWidth = newRectSize->right - newRectSize->left;
     | // Continues the surrounding declaration or expression near auto newRectSize = reinterpret_cast<RECT*>(lparam);. This value or token is interpreted with the adjacent lines.
 193 |       LONG newHeight = newRectSize->bottom - newRectSize->top;
     | // Continues the surrounding declaration or expression near LONG newWidth = newRectSize->right - newRectSize->left;. This value or token is interpreted with the adjacent lines.
 194 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 195 |       SetWindowPos(hwnd, nullptr, newRectSize->left, newRectSize->top, newWidth,
     | // Calls or declares SetWindowPos with the shown arguments. Different inputs can change its result, selection or side effects.
 196 |                    newHeight, SWP_NOZORDER | SWP_NOACTIVATE);
     | // Continues the surrounding declaration or expression near SetWindowPos(hwnd, nullptr, newRectSize->left, newRectSize->top, newWidth,. This value or token is interpreted with the adjacent lines.
 197 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 198 |       return 0;
     | // Exits this function or callback with 0. Its caller uses this return value or depends on the early exit.
 199 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 200 |     case WM_SIZE: {
     | // Dispatches WM_SIZE: { to the following branch. Renaming it requires updating its caller.
 201 |       RECT rect = GetClientArea();
     | // Continues the surrounding declaration or expression near case WM_SIZE: {. This value or token is interpreted with the adjacent lines.
 202 |       if (child_content_ != nullptr) {
     | // Runs the following branch when child_content_ != nullptr is satisfied. Changing the test changes when this path runs.
 203 |         // Size and position the child window.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 204 |         MoveWindow(child_content_, rect.left, rect.top, rect.right - rect.left,
     | // Calls or declares MoveWindow with the shown arguments. Different inputs can change its result, selection or side effects.
 205 |                    rect.bottom - rect.top, TRUE);
     | // Continues the surrounding declaration or expression near MoveWindow(child_content_, rect.left, rect.top, rect.right - rect.left,. This value or token is interpreted with the adjacent lines.
 206 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 207 |       return 0;
     | // Exits this function or callback with 0. Its caller uses this return value or depends on the early exit.
 208 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 209 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 210 |     case WM_ACTIVATE:
     | // Dispatches WM_ACTIVATE to the following branch. Renaming it requires updating its caller.
 211 |       if (child_content_ != nullptr) {
     | // Runs the following branch when child_content_ != nullptr is satisfied. Changing the test changes when this path runs.
 212 |         SetFocus(child_content_);
     | // Calls or declares SetFocus with the shown arguments. Different inputs can change its result, selection or side effects.
 213 |       }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 214 |       return 0;
     | // Exits this function or callback with 0. Its caller uses this return value or depends on the early exit.
 215 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 216 |     case WM_DWMCOLORIZATIONCOLORCHANGED:
     | // Dispatches WM_DWMCOLORIZATIONCOLORCHANGED to the following branch. Renaming it requires updating its caller.
 217 |       UpdateTheme(hwnd);
     | // Calls or declares UpdateTheme with the shown arguments. Different inputs can change its result, selection or side effects.
 218 |       return 0;
     | // Exits this function or callback with 0. Its caller uses this return value or depends on the early exit.
 219 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 220 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 221 |   return DefWindowProc(window_handle_, message, wparam, lparam);
     | // Exits this function or callback with DefWindowProc(window_handle_, message, wparam, lparam). Its caller uses this return value or depends on the early exit.
 222 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 223 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 224 | void Win32Window::Destroy() {
     | // Provides void Win32Window::Destroy() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 225 |   OnDestroy();
     | // Calls or declares OnDestroy with the shown arguments. Different inputs can change its result, selection or side effects.
 226 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 227 |   if (window_handle_) {
     | // Runs the following branch when window_handle_ is satisfied. Changing the test changes when this path runs.
 228 |     DestroyWindow(window_handle_);
     | // Calls or declares DestroyWindow with the shown arguments. Different inputs can change its result, selection or side effects.
 229 |     window_handle_ = nullptr;
     | // Updates window_handle_ using nullptr. Later reads see this changed value.
 230 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 231 |   if (g_active_window_count == 0) {
     | // Runs the following branch when g_active_window_count == 0 is satisfied. Changing the test changes when this path runs.
 232 |     WindowClassRegistrar::GetInstance()->UnregisterWindowClass();
     | // Continues the surrounding declaration or expression near if (g_active_window_count == 0) {. This value or token is interpreted with the adjacent lines.
 233 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 234 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 235 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 236 | Win32Window* Win32Window::GetThisFromHandle(HWND const window) noexcept {
     | // Provides Win32Window* Win32Window::GetThisFromHandle(HWND const window) noexcept { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 237 |   return reinterpret_cast<Win32Window*>(
     | // Exits this function or callback with reinterpret_cast<Win32Window*>(. Its caller uses this return value or depends on the early exit.
 238 |       GetWindowLongPtr(window, GWLP_USERDATA));
     | // Calls or declares GetWindowLongPtr with the shown arguments. Different inputs can change its result, selection or side effects.
 239 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 240 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 241 | void Win32Window::SetChildContent(HWND content) {
     | // Provides void Win32Window::SetChildContent(HWND content) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 242 |   child_content_ = content;
     | // Updates child_content_ using content. Later reads see this changed value.
 243 |   SetParent(content, window_handle_);
     | // Calls or declares SetParent with the shown arguments. Different inputs can change its result, selection or side effects.
 244 |   RECT frame = GetClientArea();
     | // Continues the surrounding declaration or expression near SetParent(content, window_handle_);. This value or token is interpreted with the adjacent lines.
 245 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 246 |   MoveWindow(content, frame.left, frame.top, frame.right - frame.left,
     | // Calls or declares MoveWindow with the shown arguments. Different inputs can change its result, selection or side effects.
 247 |              frame.bottom - frame.top, true);
     | // Continues the surrounding declaration or expression near MoveWindow(content, frame.left, frame.top, frame.right - frame.left,. This value or token is interpreted with the adjacent lines.
 248 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 249 |   SetFocus(child_content_);
     | // Calls or declares SetFocus with the shown arguments. Different inputs can change its result, selection or side effects.
 250 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 251 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 252 | RECT Win32Window::GetClientArea() {
     | // Provides RECT Win32Window::GetClientArea() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 253 |   RECT frame;
     | // Continues the surrounding declaration or expression near RECT Win32Window::GetClientArea() {. This value or token is interpreted with the adjacent lines.
 254 |   GetClientRect(window_handle_, &frame);
     | // Calls or declares GetClientRect with the shown arguments. Different inputs can change its result, selection or side effects.
 255 |   return frame;
     | // Exits this function or callback with frame. Its caller uses this return value or depends on the early exit.
 256 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 257 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 258 | HWND Win32Window::GetHandle() {
     | // Provides HWND Win32Window::GetHandle() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 259 |   return window_handle_;
     | // Exits this function or callback with window_handle_. Its caller uses this return value or depends on the early exit.
 260 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 261 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 262 | void Win32Window::SetQuitOnClose(bool quit_on_close) {
     | // Provides void Win32Window::SetQuitOnClose(bool quit_on_close) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 263 |   quit_on_close_ = quit_on_close;
     | // Updates quit_on_close_ using quit_on_close. Later reads see this changed value.
 264 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 265 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 266 | bool Win32Window::OnCreate() {
     | // Provides bool Win32Window::OnCreate() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 267 |   // No-op; provided for subclasses.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 268 |   return true;
     | // Exits this function or callback with true. Its caller uses this return value or depends on the early exit.
 269 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 270 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 271 | void Win32Window::OnDestroy() {
     | // Provides void Win32Window::OnDestroy() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 272 |   // No-op; provided for subclasses.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 273 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 274 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 275 | void Win32Window::UpdateTheme(HWND const window) {
     | // Provides void Win32Window::UpdateTheme(HWND const window) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 276 |   DWORD light_mode;
     | // Continues the surrounding declaration or expression near void Win32Window::UpdateTheme(HWND const window) {. This value or token is interpreted with the adjacent lines.
 277 |   DWORD light_mode_size = sizeof(light_mode);
     | // Continues the surrounding declaration or expression near DWORD light_mode;. This value or token is interpreted with the adjacent lines.
 278 |   LSTATUS result = RegGetValue(HKEY_CURRENT_USER, kGetPreferredBrightnessRegKey,
     | // Continues the surrounding declaration or expression near DWORD light_mode_size = sizeof(light_mode);. This value or token is interpreted with the adjacent lines.
 279 |                                kGetPreferredBrightnessRegValue,
     | // Continues the surrounding declaration or expression near LSTATUS result = RegGetValue(HKEY_CURRENT_USER, kGetPreferredBrightnessRegKey,. This value or token is interpreted with the adjacent lines.
 280 |                                RRF_RT_REG_DWORD, nullptr, &light_mode,
     | // Continues the surrounding declaration or expression near kGetPreferredBrightnessRegValue,. This value or token is interpreted with the adjacent lines.
 281 |                                &light_mode_size);
     | // Continues the surrounding declaration or expression near RRF_RT_REG_DWORD, nullptr, &light_mode,. This value or token is interpreted with the adjacent lines.
 282 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 283 |   if (result == ERROR_SUCCESS) {
     | // Runs the following branch when result == ERROR_SUCCESS is satisfied. Changing the test changes when this path runs.
 284 |     BOOL enable_dark_mode = light_mode == 0;
     | // Continues the surrounding declaration or expression near if (result == ERROR_SUCCESS) {. This value or token is interpreted with the adjacent lines.
 285 |     DwmSetWindowAttribute(window, DWMWA_USE_IMMERSIVE_DARK_MODE,
     | // Calls or declares DwmSetWindowAttribute with the shown arguments. Different inputs can change its result, selection or side effects.
 286 |                           &enable_dark_mode, sizeof(enable_dark_mode));
     | // Continues the surrounding declaration or expression near DwmSetWindowAttribute(window, DWMWA_USE_IMMERSIVE_DARK_MODE,. This value or token is interpreted with the adjacent lines.
 287 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 288 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
