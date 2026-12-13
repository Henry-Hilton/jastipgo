<?php

// Local PHP development server only. Apache uses the supplied .htaccess files.
// Blocks use of this router outside the local PHP server.
if (PHP_SAPI !== 'cli-server') {
    // Rejects unlisted paths, including configuration and the database schema.
    http_response_code(404);
    exit;
}
// Extracts the URL path without query parameters for allowlist checks.
$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
// Lets the PHP dev server run only these listed script routes. Adding routes here exposes them locally.
if (in_array($path, ['/api.php','/uploadimage.php','/image.php'], true)) {
    return false;
}
if (preg_match('#^/images/[0-9]+/[a-zA-Z0-9_]+\.png$#', $path) && is_file(__DIR__ . $path)) {
    header('Content-Type: image/png');
    header('Access-Control-Allow-Origin: *');
    header('X-Content-Type-Options: nosniff');
    readfile(__DIR__ . $path);
    return true;
}
// Rejects unlisted paths, including configuration and the database schema.
http_response_code(404);
return true;
