# backend/config.example.php

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/backend/config.example.php)

14 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?php
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | // Copy to config.php on the server. Never put actual credentials in source control.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   4 | // Returns example backend settings. Copy locally and fill in credentials outside Git.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   5 | return [
     | // Exits this function or callback with [. Its caller uses this return value or depends on the early exit.
   6 |     // Selects the MySQL host, database, and character encoding. Switching databases changes which data the app sees.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   7 |     'dsn' => 'mysql:host=localhost;dbname=flutter_160423172;charset=utf8mb4',
     | // Sets the dsn object or request field to > 'mysql:host=localhost;dbname=flutter_160423172;charset=utf8mb4'. A renamed wire key must match the code that reads it.
   8 |     // Selects the MySQL account whose permissions control access.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 |     'user' => 'flutter_160423172',
     | // Sets the user object or request field to > 'flutter_160423172'. A renamed wire key must match the code that reads it.
  10 |     // Placeholder for the MySQL password, not an app login.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 |     'password' => 'REPLACE_WITH_SERVER_PASSWORD',
     | // Sets the password object or request field to > 'REPLACE_WITH_SERVER_PASSWORD'. A renamed wire key must match the code that reads it.
  12 |     // Sets the date boundary used by trip rules; keep PHP and MySQL aligned.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  13 |     'timezone' => 'Asia/Jakarta',
     | // Sets the timezone object or request field to > 'Asia/Jakarta'. A renamed wire key must match the code that reads it.
  14 | ];
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
