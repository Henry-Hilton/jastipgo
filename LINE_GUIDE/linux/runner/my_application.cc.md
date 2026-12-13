# linux/runner/my_application.cc

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/runner/my_application.cc)

148 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #include "my_application.h"
     | // Loads or exposes my_application.h for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | #include <flutter_linux/flutter_linux.h>
     | // Loads or exposes flutter_linux/flutter_linux.h for this file. Moving the dependency requires updating this reference.
   4 | #ifdef GDK_WINDOWING_X11
     | // Continues the surrounding declaration or expression near #include <flutter_linux/flutter_linux.h>. This value or token is interpreted with the adjacent lines.
   5 | #include <gdk/gdkx.h>
     | // Loads or exposes gdk/gdkx.h for this file. Moving the dependency requires updating this reference.
   6 | #endif
     | // Continues the surrounding declaration or expression near #include <gdk/gdkx.h>. This value or token is interpreted with the adjacent lines.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | #include "flutter/generated_plugin_registrant.h"
     | // Loads or exposes flutter/generated_plugin_registrant.h for this file. Moving the dependency requires updating this reference.
   9 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  10 | struct _MyApplication {
     | // Declares _MyApplication and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
  11 |   GtkApplication parent_instance;
     | // Continues the surrounding declaration or expression near struct _MyApplication {. This value or token is interpreted with the adjacent lines.
  12 |   char** dart_entrypoint_arguments;
     | // Continues the surrounding declaration or expression near GtkApplication parent_instance;. This value or token is interpreted with the adjacent lines.
  13 | };
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)
     | // Calls or declares G_DEFINE_TYPE with the shown arguments. Different inputs can change its result, selection or side effects.
  16 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  17 | // Called when first Flutter frame received.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  18 | static void first_frame_cb(MyApplication* self, FlView* view) {
     | // Continues the surrounding declaration or expression near // Called when first Flutter frame received.. This value or token is interpreted with the adjacent lines.
  19 |   gtk_widget_show(gtk_widget_get_toplevel(GTK_WIDGET(view)));
     | // Calls or declares gtk_widget_show with the shown arguments. Different inputs can change its result, selection or side effects.
  20 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 | // Implements GApplication::activate.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  23 | static void my_application_activate(GApplication* application) {
     | // Continues the surrounding declaration or expression near // Implements GApplication::activate.. This value or token is interpreted with the adjacent lines.
  24 |   MyApplication* self = MY_APPLICATION(application);
     | // Continues the surrounding declaration or expression near static void my_application_activate(GApplication* application) {. This value or token is interpreted with the adjacent lines.
  25 |   GtkWindow* window =
     | // Continues the surrounding declaration or expression near MyApplication* self = MY_APPLICATION(application);. This value or token is interpreted with the adjacent lines.
  26 |       GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));
     | // Calls or declares GTK_WINDOW with the shown arguments. Different inputs can change its result, selection or side effects.
  27 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  28 |   // Use a header bar when running in GNOME as this is the common style used
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  29 |   // by applications and is the setup most users will be using (e.g. Ubuntu
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  30 |   // desktop).
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  31 |   // If running on X and not using GNOME then just use a traditional title bar
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 |   // in case the window manager does more exotic layout, e.g. tiling.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  33 |   // If running on Wayland assume the header bar will work (may need changing
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  34 |   // if future cases occur).
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  35 |   gboolean use_header_bar = TRUE;
     | // Continues the surrounding declaration or expression near // if future cases occur).. This value or token is interpreted with the adjacent lines.
  36 | #ifdef GDK_WINDOWING_X11
     | // Continues the surrounding declaration or expression near gboolean use_header_bar = TRUE;. This value or token is interpreted with the adjacent lines.
  37 |   GdkScreen* screen = gtk_window_get_screen(window);
     | // Continues the surrounding declaration or expression near #ifdef GDK_WINDOWING_X11. This value or token is interpreted with the adjacent lines.
  38 |   if (GDK_IS_X11_SCREEN(screen)) {
     | // Runs the following branch when GDK_IS_X11_SCREEN(screen) is satisfied. Changing the test changes when this path runs.
  39 |     const gchar* wm_name = gdk_x11_screen_get_window_manager_name(screen);
     | // Initializes gchar* wm_name from gdk_x11_screen_get_window_manager_name(screen). Changing that initial value changes what later reads and calculations receive.
  40 |     if (g_strcmp0(wm_name, "GNOME Shell") != 0) {
     | // Runs the following branch when g_strcmp0(wm_name, "GNOME Shell") != 0 is satisfied. Changing the test changes when this path runs.
  41 |       use_header_bar = FALSE;
     | // Updates use_header_bar using FALSE. Later reads see this changed value.
  42 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  43 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  44 | #endif
     | // Continues the surrounding declaration or expression near }. This value or token is interpreted with the adjacent lines.
  45 |   if (use_header_bar) {
     | // Runs the following branch when use_header_bar is satisfied. Changing the test changes when this path runs.
  46 |     GtkHeaderBar* header_bar = GTK_HEADER_BAR(gtk_header_bar_new());
     | // Continues the surrounding declaration or expression near if (use_header_bar) {. This value or token is interpreted with the adjacent lines.
  47 |     gtk_widget_show(GTK_WIDGET(header_bar));
     | // Calls or declares gtk_widget_show with the shown arguments. Different inputs can change its result, selection or side effects.
  48 |     gtk_header_bar_set_title(header_bar, "jastipgo");
     | // Calls or declares gtk_header_bar_set_title with the shown arguments. Different inputs can change its result, selection or side effects.
  49 |     gtk_header_bar_set_show_close_button(header_bar, TRUE);
     | // Calls or declares gtk_header_bar_set_show_close_button with the shown arguments. Different inputs can change its result, selection or side effects.
  50 |     gtk_window_set_titlebar(window, GTK_WIDGET(header_bar));
     | // Calls or declares gtk_window_set_titlebar with the shown arguments. Different inputs can change its result, selection or side effects.
  51 |   } else {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  52 |     gtk_window_set_title(window, "jastipgo");
     | // Calls or declares gtk_window_set_title with the shown arguments. Different inputs can change its result, selection or side effects.
  53 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  54 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  55 |   gtk_window_set_default_size(window, 1280, 720);
     | // Calls or declares gtk_window_set_default_size with the shown arguments. Different inputs can change its result, selection or side effects.
  56 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  57 |   g_autoptr(FlDartProject) project = fl_dart_project_new();
     | // Calls or declares g_autoptr with the shown arguments. Different inputs can change its result, selection or side effects.
  58 |   fl_dart_project_set_dart_entrypoint_arguments(
     | // Calls or declares fl_dart_project_set_dart_entrypoint_arguments with the shown arguments. Different inputs can change its result, selection or side effects.
  59 |       project, self->dart_entrypoint_arguments);
     | // Continues the surrounding declaration or expression near fl_dart_project_set_dart_entrypoint_arguments(. This value or token is interpreted with the adjacent lines.
  60 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  61 |   FlView* view = fl_view_new(project);
     | // Provides FlView* view = fl_view_new(project); to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  62 |   GdkRGBA background_color;
     | // Continues the surrounding declaration or expression near FlView* view = fl_view_new(project);. This value or token is interpreted with the adjacent lines.
  63 |   // Background defaults to black, override it here if necessary, e.g. #00000000
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  64 |   // for transparent.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  65 |   gdk_rgba_parse(&background_color, "#000000");
     | // Calls or declares gdk_rgba_parse with the shown arguments. Different inputs can change its result, selection or side effects.
  66 |   fl_view_set_background_color(view, &background_color);
     | // Calls or declares fl_view_set_background_color with the shown arguments. Different inputs can change its result, selection or side effects.
  67 |   gtk_widget_show(GTK_WIDGET(view));
     | // Calls or declares gtk_widget_show with the shown arguments. Different inputs can change its result, selection or side effects.
  68 |   gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));
     | // Calls or declares gtk_container_add with the shown arguments. Different inputs can change its result, selection or side effects.
  69 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  70 |   // Show the window when Flutter renders.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  71 |   // Requires the view to be realized so we can start rendering.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  72 |   g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
     | // Calls or declares g_signal_connect_swapped with the shown arguments. Different inputs can change its result, selection or side effects.
  73 |                            self);
     | // Continues the surrounding declaration or expression near g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),. This value or token is interpreted with the adjacent lines.
  74 |   gtk_widget_realize(GTK_WIDGET(view));
     | // Calls or declares gtk_widget_realize with the shown arguments. Different inputs can change its result, selection or side effects.
  75 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  76 |   fl_register_plugins(FL_PLUGIN_REGISTRY(view));
     | // Calls or declares fl_register_plugins with the shown arguments. Different inputs can change its result, selection or side effects.
  77 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  78 |   gtk_widget_grab_focus(GTK_WIDGET(view));
     | // Calls or declares gtk_widget_grab_focus with the shown arguments. Different inputs can change its result, selection or side effects.
  79 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  80 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  81 | // Implements GApplication::local_command_line.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  82 | static gboolean my_application_local_command_line(GApplication* application,
     | // Continues the surrounding declaration or expression near // Implements GApplication::local_command_line.. This value or token is interpreted with the adjacent lines.
  83 |                                                   gchar*** arguments,
     | // Continues the surrounding declaration or expression near static gboolean my_application_local_command_line(GApplication* application,. This value or token is interpreted with the adjacent lines.
  84 |                                                   int* exit_status) {
     | // Continues the surrounding declaration or expression near gchar*** arguments,. This value or token is interpreted with the adjacent lines.
  85 |   MyApplication* self = MY_APPLICATION(application);
     | // Continues the surrounding declaration or expression near int* exit_status) {. This value or token is interpreted with the adjacent lines.
  86 |   // Strip out the first argument as it is the binary name.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  87 |   self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);
     | // Continues the surrounding declaration or expression near // Strip out the first argument as it is the binary name.. This value or token is interpreted with the adjacent lines.
  88 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  89 |   g_autoptr(GError) error = nullptr;
     | // Calls or declares g_autoptr with the shown arguments. Different inputs can change its result, selection or side effects.
  90 |   if (!g_application_register(application, nullptr, &error)) {
     | // Runs the following branch when !g_application_register(application, nullptr, &error) is satisfied. Changing the test changes when this path runs.
  91 |     g_warning("Failed to register: %s", error->message);
     | // Calls or declares g_warning with the shown arguments. Different inputs can change its result, selection or side effects.
  92 |     *exit_status = 1;
     | // Continues the surrounding declaration or expression near g_warning("Failed to register: %s", error->message);. This value or token is interpreted with the adjacent lines.
  93 |     return TRUE;
     | // Exits this function or callback with TRUE. Its caller uses this return value or depends on the early exit.
  94 |   }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  95 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  96 |   g_application_activate(application);
     | // Calls or declares g_application_activate with the shown arguments. Different inputs can change its result, selection or side effects.
  97 |   *exit_status = 0;
     | // Continues the surrounding declaration or expression near g_application_activate(application);. This value or token is interpreted with the adjacent lines.
  98 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  99 |   return TRUE;
     | // Exits this function or callback with TRUE. Its caller uses this return value or depends on the early exit.
 100 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 101 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 102 | // Implements GApplication::startup.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 103 | static void my_application_startup(GApplication* application) {
     | // Continues the surrounding declaration or expression near // Implements GApplication::startup.. This value or token is interpreted with the adjacent lines.
 104 |   // MyApplication* self = MY_APPLICATION(object);
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 105 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 106 |   // Perform any actions required at application startup.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 107 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 108 |   G_APPLICATION_CLASS(my_application_parent_class)->startup(application);
     | // Calls or declares G_APPLICATION_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 109 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 110 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 111 | // Implements GApplication::shutdown.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 112 | static void my_application_shutdown(GApplication* application) {
     | // Continues the surrounding declaration or expression near // Implements GApplication::shutdown.. This value or token is interpreted with the adjacent lines.
 113 |   // MyApplication* self = MY_APPLICATION(object);
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 114 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 115 |   // Perform any actions required at application shutdown.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 116 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 117 |   G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
     | // Calls or declares G_APPLICATION_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 118 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 119 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 120 | // Implements GObject::dispose.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 121 | static void my_application_dispose(GObject* object) {
     | // Continues the surrounding declaration or expression near // Implements GObject::dispose.. This value or token is interpreted with the adjacent lines.
 122 |   MyApplication* self = MY_APPLICATION(object);
     | // Continues the surrounding declaration or expression near static void my_application_dispose(GObject* object) {. This value or token is interpreted with the adjacent lines.
 123 |   g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
     | // Calls or declares g_clear_pointer with the shown arguments. Different inputs can change its result, selection or side effects.
 124 |   G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
     | // Calls or declares G_OBJECT_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 125 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 126 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 127 | static void my_application_class_init(MyApplicationClass* klass) {
     | // Provides static void my_application_class_init(MyApplicationClass* klass) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 128 |   G_APPLICATION_CLASS(klass)->activate = my_application_activate;
     | // Calls or declares G_APPLICATION_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 129 |   G_APPLICATION_CLASS(klass)->local_command_line =
     | // Calls or declares G_APPLICATION_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 130 |       my_application_local_command_line;
     | // Continues the surrounding declaration or expression near G_APPLICATION_CLASS(klass)->local_command_line =. This value or token is interpreted with the adjacent lines.
 131 |   G_APPLICATION_CLASS(klass)->startup = my_application_startup;
     | // Calls or declares G_APPLICATION_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 132 |   G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
     | // Calls or declares G_APPLICATION_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 133 |   G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
     | // Calls or declares G_OBJECT_CLASS with the shown arguments. Different inputs can change its result, selection or side effects.
 134 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 135 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 136 | static void my_application_init(MyApplication* self) {}
     | // Provides static void my_application_init(MyApplication* self) {} to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 137 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 138 | MyApplication* my_application_new() {
     | // Provides MyApplication* my_application_new() { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
 139 |   // Set the program name to the application ID, which helps various systems
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 140 |   // like GTK and desktop environments map this running application to its
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 141 |   // corresponding .desktop file. This ensures better integration by allowing
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 142 |   // the application to be recognized beyond its binary name.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 143 |   g_set_prgname(APPLICATION_ID);
     | // Calls or declares g_set_prgname with the shown arguments. Different inputs can change its result, selection or side effects.
 144 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 145 |   return MY_APPLICATION(g_object_new(my_application_get_type(),
     | // Exits this function or callback with MY_APPLICATION(g_object_new(my_application_get_type(). Its caller uses this return value or depends on the early exit.
 146 |                                      "application-id", APPLICATION_ID, "flags",
     | // Supplies this literal string to the surrounding expression. Changing it can alter displayed text, a URL, or a key read by another component.
 147 |                                      G_APPLICATION_NON_UNIQUE, nullptr));
     | // Continues the surrounding declaration or expression near "application-id", APPLICATION_ID, "flags",. This value or token is interpreted with the adjacent lines.
 148 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
