# linux/runner/my_application.h

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/runner/my_application.h)

21 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #ifndef FLUTTER_MY_APPLICATION_H_
     | // Provides #ifndef FLUTTER_MY_APPLICATION_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 | #define FLUTTER_MY_APPLICATION_H_
     | // Continues the surrounding declaration or expression near #ifndef FLUTTER_MY_APPLICATION_H_. This value or token is interpreted with the adjacent lines.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | #include <gtk/gtk.h>
     | // Loads or exposes gtk/gtk.h for this file. Moving the dependency requires updating this reference.
   5 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   6 | G_DECLARE_FINAL_TYPE(MyApplication,
     | // Calls or declares G_DECLARE_FINAL_TYPE with the shown arguments. Different inputs can change its result, selection or side effects.
   7 |                      my_application,
     | // Continues the surrounding declaration or expression near G_DECLARE_FINAL_TYPE(MyApplication,. This value or token is interpreted with the adjacent lines.
   8 |                      MY,
     | // Continues the surrounding declaration or expression near my_application,. This value or token is interpreted with the adjacent lines.
   9 |                      APPLICATION,
     | // Continues the surrounding declaration or expression near MY,. This value or token is interpreted with the adjacent lines.
  10 |                      GtkApplication)
     | // Continues the surrounding declaration or expression near APPLICATION,. This value or token is interpreted with the adjacent lines.
  11 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  12 | /**
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 |  * my_application_new:
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 |  *
     | // Continues the surrounding declaration or expression near * my_application_new:. This value or token is interpreted with the adjacent lines.
  15 |  * Creates a new Flutter-based application.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  16 |  *
     | // Continues the surrounding declaration or expression near * Creates a new Flutter-based application.. This value or token is interpreted with the adjacent lines.
  17 |  * Returns: a new #MyApplication.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  18 |  */
     | // Continues the surrounding declaration or expression near * Returns: a new #MyApplication.. This value or token is interpreted with the adjacent lines.
  19 | MyApplication* my_application_new();
     | // Continues the surrounding declaration or expression near */. This value or token is interpreted with the adjacent lines.
  20 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  21 | #endif  // FLUTTER_MY_APPLICATION_H_
     | // Provides #endif  // FLUTTER_MY_APPLICATION_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
````
