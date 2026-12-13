<?php

declare(strict_types=1);

// Serve normalized uploads with CORS on both nginx and Apache hosting.
// Reads the relative upload path. The regex and file check below restrict it to existing PNGs.
$path = $_GET['path'] ?? '';
if (!is_string($path)
    || !preg_match('#^images/[0-9]+/[a-zA-Z0-9_]+\.png$#', $path)
    || !is_file(__DIR__ . '/' . $path)) {
    http_response_code(404);
    exit;
}
// Tells the client to decode the response as PNG.
header('Content-Type: image/png');
header('Access-Control-Allow-Origin: *');
header('X-Content-Type-Options: nosniff');
// Caches immutable file URLs for one day. Changing the age changes how long clients reuse a copy.
header('Cache-Control: public, max-age=86400, immutable');
// Streams the image bytes directly into the HTTP response.
readfile(__DIR__ . '/' . $path);
