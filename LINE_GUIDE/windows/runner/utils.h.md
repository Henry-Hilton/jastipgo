# windows/runner/utils.h

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/windows/runner/utils.h)

19 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | #ifndef RUNNER_UTILS_H_
     | // Provides #ifndef RUNNER_UTILS_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
   2 | #define RUNNER_UTILS_H_
     | // Continues the surrounding declaration or expression near #ifndef RUNNER_UTILS_H_. This value or token is interpreted with the adjacent lines.
   3 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   4 | #include <string>
     | // Loads or exposes string for this file. Moving the dependency requires updating this reference.
   5 | #include <vector>
     | // Loads or exposes vector for this file. Moving the dependency requires updating this reference.
   6 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   7 | // Creates a console for the process, and redirects stdout and stderr to
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   8 | // it for both the runner and the Flutter library.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 | void CreateAndAttachConsole();
     | // Continues the surrounding declaration or expression near // it for both the runner and the Flutter library.. This value or token is interpreted with the adjacent lines.
  10 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  11 | // Takes a null-terminated wchar_t* encoded in UTF-16 and returns a std::string
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 | // encoded in UTF-8. Returns an empty std::string on failure.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | std::string Utf8FromUtf16(const wchar_t* utf16_string);
     | // Continues the surrounding declaration or expression near // encoded in UTF-8. Returns an empty std::string on failure.. This value or token is interpreted with the adjacent lines.
  14 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  15 | // Gets the command line arguments passed in as a std::vector<std::string>,
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  16 | // encoded in UTF-8. Returns an empty std::vector<std::string> on failure.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  17 | std::vector<std::string> GetCommandLineArguments();
     | // Continues the surrounding declaration or expression near // encoded in UTF-8. Returns an empty std::vector<std::string> on failure.. This value or token is interpreted with the adjacent lines.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 | #endif  // RUNNER_UTILS_H_
     | // Provides #endif  // RUNNER_UTILS_H_ to the enclosing declaration. Its meaning depends on the surrounding block and file format.
````
