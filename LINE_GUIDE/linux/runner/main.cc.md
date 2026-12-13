# linux/runner/main.cc

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/linux/runner/main.cc)

6 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #include "my_application.h"
     | // Loads or exposes my_application.h for this file. Moving the dependency requires updating this reference.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | int main(int argc, char** argv) {
     | // Provides int main(int argc, char** argv) { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   4 |   g_autoptr(MyApplication) app = my_application_new();
     | // Calls or declares g_autoptr with the shown arguments. Different inputs can change its result, selection or side effects.
   5 |   return g_application_run(G_APPLICATION(app), argc, argv);
     | // Exits this function or callback with g_application_run(G_APPLICATION(app), argc, argv). Its caller uses this return value or depends on the early exit.
   6 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
