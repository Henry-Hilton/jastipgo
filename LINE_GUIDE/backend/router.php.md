# backend/router.php

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/backend/router.php)

25 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?php
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | // Local PHP development server only. Apache uses the supplied .htaccess files.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   4 | // Blocks use of this router outside the local PHP server.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   5 | if (PHP_SAPI !== 'cli-server') {
     | // Runs the following branch when PHP_SAPI !== 'cli-server' is satisfied. Changing the test changes when this path runs.
   6 |     // Rejects unlisted paths, including configuration and the database schema.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 |     http_response_code(404);
     | // Calls or declares http_response_code with the shown arguments. Different inputs can change its result, selection or side effects.
   8 |     exit;
     | // Continues the surrounding declaration or expression near http_response_code(404);. This value or token is interpreted with the adjacent lines.
   9 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  10 | // Extracts the URL path without query parameters for allowlist checks.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 | $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
     | // Updates $path using parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH). Later reads see this changed value.
  12 | // Lets the PHP dev server run only these listed script routes. Adding routes here exposes them locally.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 | if (in_array($path, ['/api.php','/uploadimage.php','/image.php'], true)) {
     | // Runs the following branch when in_array($path, ['/api.php','/uploadimage.php','/image.php'], true) is satisfied. Changing the test changes when this path runs.
  14 |     return false;
     | // Exits this function or callback with false. Its caller uses this return value or depends on the early exit.
  15 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  16 | if (preg_match('#^/images/[0-9]+/[a-zA-Z0-9_]+\.png$#', $path) && is_file(__DIR__ . $path)) {
     | // Runs the following branch when preg_match('#^/images/[0-9]+/[a-zA-Z0-9_]+\.png$#', $path) && is_file(__DIR__ . $path) is satisfied. Changing the test changes when this path runs.
  17 |     header('Content-Type: image/png');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  18 |     header('Access-Control-Allow-Origin: *');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  19 |     header('X-Content-Type-Options: nosniff');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  20 |     readfile(__DIR__ . $path);
     | // Calls or declares readfile with the shown arguments. Different inputs can change its result, selection or side effects.
  21 |     return true;
     | // Exits this function or callback with true. Its caller uses this return value or depends on the early exit.
  22 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  23 | // Rejects unlisted paths, including configuration and the database schema.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  24 | http_response_code(404);
     | // Calls or declares http_response_code with the shown arguments. Different inputs can change its result, selection or side effects.
  25 | return true;
     | // Exits this function or callback with true. Its caller uses this return value or depends on the early exit.
````
