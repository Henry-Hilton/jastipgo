<?php

// Copy to config.php on the server. Never put actual credentials in source control.
// Returns example backend settings. Copy locally and fill in credentials outside Git.
return [
    // Selects the MySQL host, database, and character encoding. Switching databases changes which data the app sees.
    'dsn' => 'mysql:host=localhost;dbname=flutter_160423172;charset=utf8mb4',
    // Selects the MySQL account whose permissions control access.
    'user' => 'flutter_160423172',
    // Placeholder for the MySQL password, not an app login.
    'password' => 'REPLACE_WITH_SERVER_PASSWORD',
    // Sets the date boundary used by trip rules; keep PHP and MySQL aligned.
    'timezone' => 'Asia/Jakarta',
];
