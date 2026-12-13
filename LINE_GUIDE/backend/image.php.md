# backend/image.php

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/backend/image.php)

21 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?php
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | declare(strict_types=1);
     | // Calls or declares declare with the shown arguments. Different inputs can change its result, selection or side effects.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | // Serve normalized uploads with CORS on both nginx and Apache hosting.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 | // Reads the relative upload path. The regex and file check below restrict it to existing PNGs.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 | $path = $_GET['path'] ?? '';
     | // Updates $path using $_GET['path'] ?? ''. Later reads see this changed value.
   8 | if (!is_string($path)
     | // Runs the following branch when !is_string($path is satisfied. Changing the test changes when this path runs.
   9 |     || !preg_match('#^images/[0-9]+/[a-zA-Z0-9_]+\.png$#', $path)
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  10 |     || !is_file(__DIR__ . '/' . $path)) {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
  11 |     http_response_code(404);
     | // Calls or declares http_response_code with the shown arguments. Different inputs can change its result, selection or side effects.
  12 |     exit;
     | // Continues the surrounding declaration or expression near http_response_code(404);. This value or token is interpreted with the adjacent lines.
  13 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  14 | // Tells the client to decode the response as PNG.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 | header('Content-Type: image/png');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  16 | header('Access-Control-Allow-Origin: *');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  17 | header('X-Content-Type-Options: nosniff');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  18 | // Caches immutable file URLs for one day. Changing the age changes how long clients reuse a copy.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  19 | header('Cache-Control: public, max-age=86400, immutable');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  20 | // Streams the image bytes directly into the HTTP response.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  21 | readfile(__DIR__ . '/' . $path);
     | // Calls or declares readfile with the shown arguments. Different inputs can change its result, selection or side effects.
````
