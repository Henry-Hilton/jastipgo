# backend/api.php

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/backend/api.php)

497 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?php
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | // Uses strict scalar typing for calls in this file so invalid types surface reliably.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   4 | declare(strict_types=1);
     | // Calls or declares declare with the shown arguments. Different inputs can change its result, selection or side effects.
   5 | // Loads database, validation and authentication helpers before handling requests.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   6 | require_once __DIR__ . '/core.php';
     | // Loads or exposes __DIR__ . for this file. Moving the dependency requires updating this reference.
   7 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   8 | // Declares UTF-8 JSON so Dart can decode the response.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   9 | header('Content-Type: application/json; charset=utf-8');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  10 | // Prevents caching dynamic or authenticated API responses.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  11 | header('Cache-Control: no-store');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  12 | header('X-Content-Type-Options: nosniff');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  13 | header('Access-Control-Allow-Origin: *');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  14 | // Allows web clients to send the token and role headers during CORS preflight.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 | header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Role');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  16 | header('Access-Control-Allow-Methods: POST, OPTIONS');
     | // Calls or declares header with the shown arguments. Different inputs can change its result, selection or side effects.
  17 | // Answers browser preflight without dispatching an action.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  18 | if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
     | // Runs the following branch when $_SERVER['REQUEST_METHOD'] === 'OPTIONS' is satisfied. Changing the test changes when this path runs.
  19 |     exit;
     | // Continues the surrounding declaration or expression near if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {. This value or token is interpreted with the adjacent lines.
  20 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  21 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  22 | try {
     | // Provides try { to the enclosing declaration. Its meaning depends on the surrounding block and file format.
  23 |     if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
     | // Runs the following branch when $_SERVER['REQUEST_METHOD'] !== 'POST' is satisfied. Changing the test changes when this path runs.
  24 |         fail('Gunakan POST.', 405);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  25 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  26 |     $raw = file_get_contents('php://input');
     | // Updates $raw using file_get_contents('php://input'). Later reads see this changed value.
  27 |     // Caps incoming JSON bytes including base64 overhead. Coordinate changes with upload and server body limits.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  28 |     if (strlen($raw) > 8500000) {
     | // Runs the following branch when strlen($raw) > 8500000 is satisfied. Changing the test changes when this path runs.
  29 |         fail('Permintaan terlalu besar.', 413);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  30 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  31 |     // Parses JSON as an associative array with a nesting limit and explicit errors.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  32 |     $data = json_decode($raw, true, 32, JSON_THROW_ON_ERROR);
     | // Updates $data using json_decode($raw, true, 32, JSON_THROW_ON_ERROR). Later reads see this changed value.
  33 |     if (!is_array($data)) {
     | // Runs the following branch when !is_array($data) is satisfied. Changing the test changes when this path runs.
  34 |         fail('JSON tidak valid.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  35 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  36 |     // Validates the action string used to select the handler. Flutter must send the same name.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  37 |     $action = text($data, 'action', 40);
     | // Updates $action using text($data, 'action', 40). Later reads see this changed value.
  38 |     $result = dispatch($action, $data);
     | // Updates $result using dispatch($action, $data). Later reads see this changed value.
  39 |     echo json_encode(['result' => 'success', 'data' => $result], JSON_THROW_ON_ERROR);
     | // Continues the surrounding declaration or expression near $result = dispatch($action, $data);. This value or token is interpreted with the adjacent lines.
  40 | } catch (ApiError $error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  41 |     http_response_code($error->status);
     | // Calls or declares http_response_code with the shown arguments. Different inputs can change its result, selection or side effects.
  42 |     echo json_encode(['result' => 'error', 'message' => $error->getMessage()]);
     | // Continues the surrounding declaration or expression near http_response_code($error->status);. This value or token is interpreted with the adjacent lines.
  43 | } catch (JsonException $error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  44 |     http_response_code(400);
     | // Calls or declares http_response_code with the shown arguments. Different inputs can change its result, selection or side effects.
  45 |     echo json_encode(['result' => 'error', 'message' => 'JSON tidak valid.']);
     | // Continues the surrounding declaration or expression near http_response_code(400);. This value or token is interpreted with the adjacent lines.
  46 | } catch (Throwable $error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  47 |     error_log((string)$error);
     | // Calls or declares error_log with the shown arguments. Different inputs can change its result, selection or side effects.
  48 |     http_response_code(500);
     | // Calls or declares http_response_code with the shown arguments. Different inputs can change its result, selection or side effects.
  49 |     echo json_encode(['result' => 'error', 'message' => 'Server gagal memproses permintaan. Coba lagi.']);
     | // Continues the surrounding declaration or expression near http_response_code(500);. This value or token is interpreted with the adjacent lines.
  50 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  51 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  52 | // Handles public authentication first, then authorizes session-protected actions.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  53 | function dispatch(string $action, array $data): mixed
     | // Calls or declares dispatch with the shown arguments. Different inputs can change its result, selection or side effects.
  54 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  55 |     // ||Only registration and login can run without a bearer token.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  56 |     if ($action === 'register' || $action === 'login') {
     | // Runs the following branch when $action === 'register' || $action === 'login' is satisfied. Changing the test changes when this path runs.
  57 |         $email = strtolower(text($data, 'email', 190));
     | // Updates $email using strtolower(text($data, 'email', 190)). Later reads see this changed value.
  58 |         if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
     | // Runs the following branch when !filter_var($email, FILTER_VALIDATE_EMAIL) is satisfied. Changing the test changes when this path runs.
  59 |             fail('Email tidak valid.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  60 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  61 |         $password = $data['password'] ?? null;
     | // Updates $password using $data['password'] ?? null. Later reads see this changed value.
  62 |         if (!is_string($password) || $password === '' || strlen($password) > 72) {
     | // Runs the following branch when !is_string($password) || $password === '' || strlen($password) > 72 is satisfied. Changing the test changes when this path runs.
  63 |             fail('Password harus 1 sampai 72 byte.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  64 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  65 |         if ($action === 'register') {
     | // Runs the following branch when $action === 'register' is satisfied. Changing the test changes when this path runs.
  66 |             // Requires eight characters for new accounts. Match changes in Flutter's registration form.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  67 |             if (strlen($password) < 8) {
     | // Runs the following branch when strlen($password) < 8 is satisfied. Changing the test changes when this path runs.
  68 |                 fail('Password minimal 8 karakter.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  69 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  70 |             $name = text($data, 'name', 100);
     | // Updates $name using text($data, 'name', 100). Later reads see this changed value.
  71 |             try {
     | // Continues the surrounding declaration or expression near $name = text($data, 'name', 100);. This value or token is interpreted with the adjacent lines.
  72 |                 query('INSERT INTO users(name,email,password_hash) VALUES(?,?,?)', [$name, $email, password_hash($password, PASSWORD_DEFAULT)]);
     | // Runs SQL INSERT on users. Changing the WHERE clause or bound parameters changes which rows are affected.
  73 |             } catch (PDOException $error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  74 |                 if ($error->getCode() === '23000') {
     | // Runs the following branch when $error->getCode() === '23000' is satisfied. Changing the test changes when this path runs.
  75 |                     fail('Email sudah terdaftar.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  76 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  77 |                 throw $error;
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  78 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  79 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  80 |         $user = one('SELECT * FROM users WHERE email=?', [$email]);
     | // Runs SQL SELECT on users. Changing the WHERE clause or bound parameters changes which rows are affected.
  81 |         if (!$user || !password_verify($password, $user['password_hash'])) {
     | // Runs the following branch when !$user || !password_verify($password, $user['password_hash']) is satisfied. Changing the test changes when this path runs.
  82 |             fail('Email atau password salah.', 401);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  83 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  84 |         // Creates an unguessable session token. The database stores its digest and expiry.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  85 |         $token = bin2hex(random_bytes(32));
     | // Updates $token using bin2hex(random_bytes(32)). Later reads see this changed value.
  86 |         query('INSERT INTO sessions(token_hash,user_id,expires_at) VALUES(?,?,DATE_ADD(NOW(),INTERVAL 30 DAY))', [hash('sha256', $token), $user['id']]);
     | // Runs SQL INSERT on sessions. Changing the WHERE clause or bound parameters changes which rows are affected.
  87 |         unset($user['password_hash']);
     | // Calls or declares unset with the shown arguments. Different inputs can change its result, selection or side effects.
  88 |         return ['user' => $user, 'token' => $token];
     | // Exits this function or callback with ['user' => $user, 'token' => $token]. Its caller uses this return value or depends on the early exit.
  89 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  90 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  91 |     // Rejects expired or missing credentials before any protected action.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  92 |     $user = currentUser();
     | // Updates $user using currentUser(). Later reads see this changed value.
  93 |     $uid = (int)$user['id'];
     | // Updates $uid using (int)$user['id']. Later reads see this changed value.
  94 |     switch ($action) {
     | // Calls or declares switch with the shown arguments. Different inputs can change its result, selection or side effects.
  95 |         // Returns the authenticated user profile.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  96 |         case 'me': return $user;
     | // Dispatches 'me': return $user; to the following branch. Renaming it requires updating its caller.
  97 |         // Revokes the current session token.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  98 |         case 'logout':
     | // Dispatches 'logout' to the following branch. Renaming it requires updating its caller.
  99 |             query('DELETE FROM sessions WHERE token_hash=?', [hash('sha256', substr($_SERVER['HTTP_AUTHORIZATION'], 7))]);
     | // Runs SQL DELETE on sessions. Changing the WHERE clause or bound parameters changes which rows are affected.
 100 |             return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 101 |         // Returns category choices sorted by ID.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 102 |         case 'categories': return query('SELECT * FROM categories ORDER BY id')->fetchAll();
     | // Runs SQL SELECT on categories. Changing the WHERE clause or bound parameters changes which rows are affected.
 103 |         // Searches products and applies buyer filters.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 104 |         case 'catalog':
     | // Dispatches 'catalog' to the following branch. Renaming it requires updating its caller.
 105 |             $where = "t.status IN ('open','live') AND t.return_date>=CURRENT_DATE";
     | // Updates $where using "t.status IN ('open','live') AND t.return_date>=CURRENT_DATE". Later reads see this changed value.
 106 |             $params = [];
     | // Updates $params using []. Later reads see this changed value.
 107 |             foreach (['name' => 'p.name', 'destination' => "CONCAT(t.name,' ',t.destination)"] as $key => $column) {
     | // Iterates according to ['name' => 'p.name', 'destination' => "CONCAT(t.name,' ',t.destination)"] as $key => $column. Changing bounds or the source changes which entries are visited.
 108 |                 $value = text($data, $key, 150, false);
     | // Updates $value using text($data, $key, 150, false). Later reads see this changed value.
 109 |                 if ($value !== '') {
     | // Runs the following branch when $value !== '' is satisfied. Changing the test changes when this path runs.
 110 |                     $where .= " AND $column LIKE ?";
     | // Continues the surrounding declaration or expression near if ($value !== '') {. This value or token is interpreted with the adjacent lines.
 111 |                     $params[] = '%' . $value . '%';
     | // Continues the surrounding declaration or expression near $where .= " AND $column LIKE ?";. This value or token is interpreted with the adjacent lines.
 112 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 113 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 114 |             if (!empty($data['category_id'])) {
     | // Runs the following branch when !empty($data['category_id']) is satisfied. Changing the test changes when this path runs.
 115 |                 $where .= ' AND EXISTS(SELECT 1 FROM product_categories pc WHERE pc.product_id=p.id AND pc.category_id=?)';
     | // Continues the surrounding declaration or expression near if (!empty($data['category_id'])) {. This value or token is interpreted with the adjacent lines.
 116 |                 $params[] = integer($data, 'category_id', 1, 6);
     | // Continues the surrounding declaration or expression near $where .= ' AND EXISTS(SELECT 1 FROM product_categories pc WHERE pc.product_id=p.id A. This value or token is interpreted with the adjacent lines.
 117 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 118 |             if (!empty($data['favorites'])) {
     | // Runs the following branch when !empty($data['favorites']) is satisfied. Changing the test changes when this path runs.
 119 |                 $where .= ' AND EXISTS(SELECT 1 FROM favorites f WHERE f.product_id=p.id AND f.user_id=?)';
     | // Continues the surrounding declaration or expression near if (!empty($data['favorites'])) {. This value or token is interpreted with the adjacent lines.
 120 |                 $params[] = $uid;
     | // Continues the surrounding declaration or expression near $where .= ' AND EXISTS(SELECT 1 FROM favorites f WHERE f.product_id=p.id AND f.user_i. This value or token is interpreted with the adjacent lines.
 121 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 122 |             return productRows($where, $params, $uid);
     | // Exits this function or callback with productRows($where, $params, $uid). Its caller uses this return value or depends on the early exit.
 123 |         // Loads one product by ID along with related details.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 124 |         case 'product':
     | // Dispatches 'product' to the following branch. Renaming it requires updating its caller.
 125 |             $products = productRows('p.id=?', [integer($data, 'id')], $uid);
     | // Updates $products using productRows('p.id=?', [integer($data, 'id')], $uid). Later reads see this changed value.
 126 |             if (!$products) {
     | // Runs the following branch when !$products is satisfied. Changing the test changes when this path runs.
 127 |                 fail('Barang tidak ditemukan.', 404);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 128 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 129 |             $product = $products[0];
     | // Updates $product using $products[0]. Later reads see this changed value.
 130 |             $product['reviews'] = query('SELECT r.*,u.name AS buyer_name FROM reviews r JOIN orders o ON o.id=r.order_id JOIN users u ON u.id=o.buyer_id JOIN order_items oi ON oi.order_id=o.id WHERE oi.product_id=? ORDER BY r.created_at DESC', [$product['id']])->fetchAll();
     | // Runs SQL SELECT on reviews, orders, users, order_items. Changing the WHERE clause or bound parameters changes which rows are affected.
 131 |             return $product;
     | // Exits this function or callback with $product. Its caller uses this return value or depends on the early exit.
 132 |         // Toggles this buyer’s favorite link.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 133 |         case 'favorite':
     | // Dispatches 'favorite' to the following branch. Renaming it requires updating its caller.
 134 |             $id = integer($data, 'product_id');
     | // Updates $id using integer($data, 'product_id'). Later reads see this changed value.
 135 |             if (!one('SELECT id FROM products WHERE id=?', [$id])) {
     | // Runs SQL SELECT on products. Changing the WHERE clause or bound parameters changes which rows are affected.
 136 |                 fail('Barang tidak ditemukan.', 404);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 137 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 138 |             if (!empty($data['enabled'])) {
     | // Runs the following branch when !empty($data['enabled']) is satisfied. Changing the test changes when this path runs.
 139 |                 query('INSERT IGNORE INTO favorites(user_id,product_id) VALUES(?,?)', [$uid,$id]);
     | // Runs SQL INSERT on favorites. Changing the WHERE clause or bound parameters changes which rows are affected.
 140 |             } else {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 141 |                 query('DELETE FROM favorites WHERE user_id=? AND product_id=?', [$uid,$id]);
     | // Runs SQL DELETE on favorites. Changing the WHERE clause or bound parameters changes which rows are affected.
 142 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 143 |             return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 144 |         // Lists trips visible to the current role.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 145 |         case 'trips':
     | // Dispatches 'trips' to the following branch. Renaming it requires updating its caller.
 146 |             if (!empty($data['mine'])) {
     | // Runs the following branch when !empty($data['mine']) is satisfied. Changing the test changes when this path runs.
 147 |                 return query('SELECT t.*,u.name AS owner_name FROM trips t JOIN users u ON u.id=t.owner_id WHERE t.owner_id=? ORDER BY t.id DESC', [$uid])->fetchAll();
     | // Runs SQL SELECT on trips, users. Changing the WHERE clause or bound parameters changes which rows are affected.
 148 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 149 |             return query("SELECT t.*,u.name AS owner_name FROM trips t JOIN users u ON u.id=t.owner_id WHERE t.status IN ('open','live') AND t.return_date>=CURRENT_DATE ORDER BY t.departure,t.id DESC")->fetchAll();
     | // Runs SQL SELECT on trips, users. Changing the WHERE clause or bound parameters changes which rows are affected.
 150 |         // Loads trip details, products and permitted history.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 151 |         case 'trip':
     | // Dispatches 'trip' to the following branch. Renaming it requires updating its caller.
 152 |             $id = integer($data, 'id');
     | // Updates $id using integer($data, 'id'). Later reads see this changed value.
 153 |             $trip = one('SELECT t.*,u.name AS owner_name FROM trips t JOIN users u ON u.id=t.owner_id WHERE t.id=?', [$id]);
     | // Runs SQL SELECT on trips, users. Changing the WHERE clause or bound parameters changes which rows are affected.
 154 |             if (!$trip) {
     | // Runs the following branch when !$trip is satisfied. Changing the test changes when this path runs.
 155 |                 fail('Trip tidak ditemukan.', 404);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 156 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 157 |             $trip['products'] = productRows('p.trip_id=?', [$id], $uid);
     | // Continues the surrounding declaration or expression near }. This value or token is interpreted with the adjacent lines.
 158 |             $trip['checkins'] = query('SELECT * FROM checkins WHERE trip_id=? ORDER BY id DESC', [$id])->fetchAll();
     | // Runs SQL SELECT on checkins. Changing the WHERE clause or bound parameters changes which rows are affected.
 159 |             $trip['requests'] = query('SELECT r.*,u.name AS buyer_name FROM requests r JOIN users u ON u.id=r.buyer_id WHERE r.trip_id=?' . ((int)$trip['owner_id'] === $uid ? '' : ' AND r.buyer_id=?') . ' ORDER BY r.id DESC', (int)$trip['owner_id'] === $uid ? [$id] : [$id,$uid])->fetchAll();
     | // Runs SQL SELECT on requests, users. Changing the WHERE clause or bound parameters changes which rows are affected.
 160 |             if ((int)$trip['owner_id'] === $uid) {
     | // Runs the following branch when (int)$trip['owner_id'] === $uid is satisfied. Changing the test changes when this path runs.
 161 |                 $trip['summary'] = query("SELECT oi.product_id,oi.name,SUM(oi.quantity) AS quantity,SUM(oi.quantity*oi.price) AS total FROM order_items oi JOIN orders o ON o.id=oi.order_id WHERE o.trip_id=? GROUP BY oi.product_id,oi.name ORDER BY oi.name", [$id])->fetchAll();
     | // Runs SQL SELECT on order_items, orders. Changing the WHERE clause or bound parameters changes which rows are affected.
 162 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 163 |             return $trip;
     | // Exits this function or callback with $trip. Its caller uses this return value or depends on the early exit.
 164 |         // Creates or updates an owned trip from form fields.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 165 |         case 'save_trip':
     | // Dispatches 'save_trip' to the following branch. Renaming it requires updating its caller.
 166 |             requireRole('jastiper');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 167 |             $name = text($data, 'name');
     | // Updates $name using text($data, 'name'). Later reads see this changed value.
 168 |             $destination = text($data, 'destination');
     | // Updates $destination using text($data, 'destination'). Later reads see this changed value.
 169 |             $departure = dateValue($data, 'departure');
     | // Updates $departure using dateValue($data, 'departure'). Later reads see this changed value.
 170 |             $return = dateValue($data, 'return_date');
     | // Updates $return using dateValue($data, 'return_date'). Later reads see this changed value.
 171 |             if ($return < $departure || $return < date('Y-m-d')) {
     | // Runs the following branch when $return < $departure || $return < date('Y-m-d') is satisfied. Changing the test changes when this path runs.
 172 |                 fail('Periksa rentang tanggal trip.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 173 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 174 |             return transaction(function () use ($data, $uid, $name, $destination, $departure, $return) {
     | // Exits this function or callback with transaction(function () use ($data, $uid, $name, $destination, $departure, $return) {. Its caller uses this return value or depends on the early exit.
 175 |                 if (!empty($data['id'])) {
     | // Runs the following branch when !empty($data['id']) is satisfied. Changing the test changes when this path runs.
 176 |                     $id = integer($data, 'id');
     | // Updates $id using integer($data, 'id'). Later reads see this changed value.
 177 |                     $trip = ownTrip($id, $uid, true);
     | // Updates $trip using ownTrip($id, $uid, true). Later reads see this changed value.
 178 |                     if ($trip['status'] === 'finished') {
     | // Runs the following branch when $trip['status'] === 'finished' is satisfied. Changing the test changes when this path runs.
 179 |                         fail('Trip selesai tidak dapat diedit.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 180 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 181 |                     if ($trip['status'] === 'live' && $departure > date('Y-m-d')) {
     | // Runs the following branch when $trip['status'] === 'live' && $departure > date('Y-m-d') is satisfied. Changing the test changes when this path runs.
 182 |                         fail('Tanggal berangkat trip live tidak dapat di masa depan.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 183 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 184 |                     query('UPDATE trips SET name=?,destination=?,departure=?,return_date=? WHERE id=?', [$name,$destination,$departure,$return,$id]);
     | // Runs SQL UPDATE on trips. Changing the WHERE clause or bound parameters changes which rows are affected.
 185 |                 } else {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 186 |                     query('INSERT INTO trips(owner_id,name,destination,departure,return_date) VALUES(?,?,?,?,?)', [$uid,$name,$destination,$departure,$return]);
     | // Runs SQL INSERT on trips. Changing the WHERE clause or bound parameters changes which rows are affected.
 187 |                     $id = (int)db()->lastInsertId();
     | // Updates $id using (int)db()->lastInsertId(). Later reads see this changed value.
 188 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 189 |                 return ['id' => $id];
     | // Exits this function or callback with ['id' => $id]. Its caller uses this return value or depends on the early exit.
 190 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 191 |         // Changes an owned trip to an allowed status.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 192 |         case 'trip_status':
     | // Dispatches 'trip_status' to the following branch. Renaming it requires updating its caller.
 193 |             requireRole('jastiper');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 194 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 195 |                 $trip = ownTrip(integer($data, 'id'), $uid, true);
     | // Updates $trip using ownTrip(integer($data, 'id'), $uid, true). Later reads see this changed value.
 196 |                 $status = text($data, 'status', 20);
     | // Updates $status using text($data, 'status', 20). Later reads see this changed value.
 197 |                 if ($trip['status'] === $status) {
     | // Runs the following branch when $trip['status'] === $status is satisfied. Changing the test changes when this path runs.
 198 |                     return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 199 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 200 |                 if ($status === 'live' && $trip['status'] === 'open') {
     | // Runs the following branch when $status === 'live' && $trip['status'] === 'open' is satisfied. Changing the test changes when this path runs.
 201 |                     if (date('Y-m-d') < $trip['departure'] || date('Y-m-d') > $trip['return_date']) {
     | // Runs the following branch when date('Y-m-d') < $trip['departure'] || date('Y-m-d') > $trip['return_date'] is satisfied. Changing the test changes when this path runs.
 202 |                         fail('Trip hanya dapat live pada tanggal perjalanannya.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 203 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 204 |                 } elseif (!($status === 'finished' && $trip['status'] === 'live')) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 205 |                     fail('Perubahan status trip tidak valid.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 206 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 207 |                 query('UPDATE trips SET status=? WHERE id=?', [$status,$trip['id']]);
     | // Runs SQL UPDATE on trips. Changing the WHERE clause or bound parameters changes which rows are affected.
 208 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 209 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 210 |         // Validates and saves inventory, categories and photo.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 211 |         case 'save_product':
     | // Dispatches 'save_product' to the following branch. Renaming it requires updating its caller.
 212 |             requireRole('jastiper');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 213 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 214 |                 $trip = ownTrip(integer($data, 'trip_id'), $uid, true);
     | // Updates $trip using ownTrip(integer($data, 'trip_id'), $uid, true). Later reads see this changed value.
 215 |                 activeTrip($trip);
     | // Calls or declares activeTrip with the shown arguments. Different inputs can change its result, selection or side effects.
 216 |                 $name = text($data, 'name');
     | // Updates $name using text($data, 'name'). Later reads see this changed value.
 217 |                 $description = text($data, 'description', 5000);
     | // Updates $description using text($data, 'description', 5000). Later reads see this changed value.
 218 |                 $price = integer($data, 'price');
     | // Updates $price using integer($data, 'price'). Later reads see this changed value.
 219 |                 $stock = integer($data, 'stock', 0, 100000);
     | // Updates $stock using integer($data, 'stock', 0, 100000). Later reads see this changed value.
 220 |                 $photo = ownedImage(text($data, 'photo', 255, false), $uid);
     | // Updates $photo using ownedImage(text($data, 'photo', 255, false), $uid). Later reads see this changed value.
 221 |                 if ($photo === '') {
     | // Runs the following branch when $photo === '' is satisfied. Changing the test changes when this path runs.
 222 |                     fail('Foto barang wajib diunggah.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 223 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 224 |                 if (!empty($data['id'])) {
     | // Runs the following branch when !empty($data['id']) is satisfied. Changing the test changes when this path runs.
 225 |                     $id = integer($data, 'id');
     | // Updates $id using integer($data, 'id'). Later reads see this changed value.
 226 |                     $existing = one('SELECT * FROM products WHERE id=? FOR UPDATE', [$id]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 227 |                     if (!$existing || (int)$existing['trip_id'] !== (int)$trip['id']) {
     | // Runs the following branch when !$existing || (int)$existing['trip_id'] !== (int)$trip['id'] is satisfied. Changing the test changes when this path runs.
 228 |                         fail('Barang tidak dapat diakses.', 403);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 229 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 230 |                     query('UPDATE products SET name=?,description=?,price=?,stock=?,photo=? WHERE id=?', [$name,$description,$price,$stock,$photo,$id]);
     | // Runs SQL UPDATE on products. Changing the WHERE clause or bound parameters changes which rows are affected.
 231 |                 } else {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 232 |                     query('INSERT INTO products(trip_id,name,description,price,stock,photo) VALUES(?,?,?,?,?,?)', [$trip['id'],$name,$description,$price,$stock,$photo]);
     | // Runs SQL INSERT on products. Changing the WHERE clause or bound parameters changes which rows are affected.
 233 |                     $id = (int)db()->lastInsertId();
     | // Updates $id using (int)db()->lastInsertId(). Later reads see this changed value.
 234 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 235 |                 productCategories($id, $data['category_ids'] ?? []);
     | // Calls or declares productCategories with the shown arguments. Different inputs can change its result, selection or side effects.
 236 |                 return ['id' => $id];
     | // Exits this function or callback with ['id' => $id]. Its caller uses this return value or depends on the early exit.
 237 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 238 |         // Creates a buyer request on an active trip.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 239 |         case 'request':
     | // Dispatches 'request' to the following branch. Renaming it requires updating its caller.
 240 |             requireRole('penitip');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 241 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 242 |                 $trip = one('SELECT * FROM trips WHERE id=? FOR UPDATE', [integer($data, 'trip_id')]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 243 |                 if (!$trip) {
     | // Runs the following branch when !$trip is satisfied. Changing the test changes when this path runs.
 244 |                     fail('Trip tidak ditemukan.', 404);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 245 |                 } activeTrip($trip);
     | // Continues the surrounding declaration or expression near fail('Trip tidak ditemukan.', 404);. This value or token is interpreted with the adjacent lines.
 246 |                 if ((int)$trip['owner_id'] === $uid) {
     | // Runs the following branch when (int)$trip['owner_id'] === $uid is satisfied. Changing the test changes when this path runs.
 247 |                     fail('Pilih trip milik jastiper lain.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 248 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 249 |                 query('INSERT INTO requests(trip_id,buyer_id,name,description) VALUES(?,?,?,?)', [$trip['id'],$uid,text($data, 'name'),text($data, 'description', 5000)]);
     | // Runs SQL INSERT on requests. Changing the WHERE clause or bound parameters changes which rows are affected.
 250 |                 notify((int)$trip['owner_id'], 'Request baru untuk ' . $trip['name']);
     | // Calls or declares notify with the shown arguments. Different inputs can change its result, selection or side effects.
 251 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 252 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 253 |         // Approves or rejects a buyer request.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 254 |         case 'review_request':
     | // Dispatches 'review_request' to the following branch. Renaming it requires updating its caller.
 255 |             requireRole('jastiper');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 256 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 257 |                 $id = integer($data, 'id');
     | // Updates $id using integer($data, 'id'). Later reads see this changed value.
 258 |                 $request = one('SELECT * FROM requests WHERE id=?', [$id]);
     | // Runs SQL SELECT on requests. Changing the WHERE clause or bound parameters changes which rows are affected.
 259 |                 if (!$request) {
     | // Runs the following branch when !$request is satisfied. Changing the test changes when this path runs.
 260 |                     fail('Request tidak ditemukan.', 404);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 261 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 262 |                 $trip = ownTrip((int)$request['trip_id'], $uid, true);
     | // Updates $trip using ownTrip((int)$request['trip_id'], $uid, true). Later reads see this changed value.
 263 |                 activeTrip($trip);
     | // Calls or declares activeTrip with the shown arguments. Different inputs can change its result, selection or side effects.
 264 |                 $request = one('SELECT * FROM requests WHERE id=? FOR UPDATE', [$id]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 265 |                 if ($request['status'] !== 'pending') {
     | // Runs the following branch when $request['status'] !== 'pending' is satisfied. Changing the test changes when this path runs.
 266 |                     fail('Request sudah diproses.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 267 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 268 |                 $approve = !empty($data['approve']);
     | // Updates $approve using !empty($data['approve']). Later reads see this changed value.
 269 |                 if ($approve) {
     | // Runs the following branch when $approve is satisfied. Changing the test changes when this path runs.
 270 |                     $photo = ownedImage(text($data, 'photo', 255), $uid);
     | // Updates $photo using ownedImage(text($data, 'photo', 255), $uid). Later reads see this changed value.
 271 |                     query('INSERT INTO products(trip_id,source_request_id,name,description,price,stock,photo) VALUES(?,?,?,?,?,?,?)', [$trip['id'],$id,$request['name'],$request['description'],integer($data, 'price'),integer($data, 'stock', 1, 100000),$photo]);
     | // Runs SQL INSERT on products. Changing the WHERE clause or bound parameters changes which rows are affected.
 272 |                     productCategories((int)db()->lastInsertId(), $data['category_ids'] ?? []);
     | // Calls or declares productCategories with the shown arguments. Different inputs can change its result, selection or side effects.
 273 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 274 |                 query('UPDATE requests SET status=? WHERE id=?', [$approve ? 'approved' : 'rejected',$id]);
     | // Runs SQL UPDATE on requests. Changing the WHERE clause or bound parameters changes which rows are affected.
 275 |                 notify((int)$request['buyer_id'], 'Request ' . $request['name'] . ($approve ? ' disetujui. Barang tersedia di katalog.' : ' ditolak.'));
     | // Calls or declares notify with the shown arguments. Different inputs can change its result, selection or side effects.
 276 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 277 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 278 |         // Returns items in the current buyer’s cart.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 279 |         case 'cart':
     | // Dispatches 'cart' to the following branch. Renaming it requires updating its caller.
 280 |             return query('SELECT c.quantity,p.*,t.name AS trip_name,t.owner_id,t.status AS trip_status,t.return_date FROM cart c JOIN products p ON p.id=c.product_id JOIN trips t ON t.id=p.trip_id WHERE c.user_id=? ORDER BY p.trip_id,p.id', [$uid])->fetchAll();
     | // Runs SQL SELECT on cart, products, trips. Changing the WHERE clause or bound parameters changes which rows are affected.
 281 |         // Updates one cart quantity or removes it when zero.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 282 |         case 'cart_set':
     | // Dispatches 'cart_set' to the following branch. Renaming it requires updating its caller.
 283 |             requireRole('penitip');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 284 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 285 |                 // The buyer row serializes cart writes, top-ups and checkout.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 286 |                 one('SELECT id FROM users WHERE id=? FOR UPDATE', [$uid]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 287 |                 $id = integer($data, 'product_id');
     | // Updates $id using integer($data, 'product_id'). Later reads see this changed value.
 288 |                 $quantity = integer($data, 'quantity', 0, 100000);
     | // Updates $quantity using integer($data, 'quantity', 0, 100000). Later reads see this changed value.
 289 |                 if ($quantity === 0) {
     | // Runs the following branch when $quantity === 0 is satisfied. Changing the test changes when this path runs.
 290 |                     query('DELETE FROM cart WHERE user_id=? AND product_id=?', [$uid,$id]);
     | // Runs SQL DELETE on cart. Changing the WHERE clause or bound parameters changes which rows are affected.
 291 |                     return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 292 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 293 |                 $product = one('SELECT p.*,t.owner_id,t.status,t.return_date FROM products p JOIN trips t ON t.id=p.trip_id WHERE p.id=?', [$id]);
     | // Runs SQL SELECT on products, trips. Changing the WHERE clause or bound parameters changes which rows are affected.
 294 |                 if (!$product) {
     | // Runs the following branch when !$product is satisfied. Changing the test changes when this path runs.
 295 |                     fail('Barang tidak ditemukan.', 404);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 296 |                 } activeTrip($product);
     | // Continues the surrounding declaration or expression near fail('Barang tidak ditemukan.', 404);. This value or token is interpreted with the adjacent lines.
 297 |                 if ((int)$product['owner_id'] === $uid) {
     | // Runs the following branch when (int)$product['owner_id'] === $uid is satisfied. Changing the test changes when this path runs.
 298 |                     fail('Pilih barang milik jastiper lain.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 299 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 300 |                 if ($quantity > (int)$product['stock']) {
     | // Runs the following branch when $quantity > (int)$product['stock'] is satisfied. Changing the test changes when this path runs.
 301 |                     fail('Stok tidak cukup.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 302 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 303 |                 query('INSERT INTO cart(user_id,product_id,quantity) VALUES(?,?,?) ON DUPLICATE KEY UPDATE quantity=VALUES(quantity)', [$uid,$id,$quantity]);
     | // Runs SQL INSERT on cart, quantity. Changing the WHERE clause or bound parameters changes which rows are affected.
 304 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 305 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 306 |         // Creates orders and holds the buyer's funds in a transaction. The operation key prevents duplicate checkout on retry.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 307 |         case 'checkout':
     | // Dispatches 'checkout' to the following branch. Renaming it requires updating its caller.
 308 |             requireRole('penitip');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 309 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 310 |                 // Lock the buyer before reading the cart or balance. This serializes concurrent purchases by the same buyer.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 311 |                 $buyer = one('SELECT * FROM users WHERE id=? FOR UPDATE', [$uid]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 312 |                 $key = text($data, 'operation_key', 80);
     | // Updates $key using text($data, 'operation_key', 80). Later reads see this changed value.
 313 |                 // Use buyer ID and operation key together so retries can find only this buyer’s checkout.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 314 |                 $existing = one('SELECT id FROM checkouts WHERE buyer_id=? AND operation_key=?', [$uid,$key]);
     | // Runs SQL SELECT on checkouts. Changing the WHERE clause or bound parameters changes which rows are affected.
 315 |                 if ($existing) {
     | // Runs the following branch when $existing is satisfied. Changing the test changes when this path runs.
 316 |                     return ['checkout_id' => (int)$existing['id']];
     | // Exits this function or callback with ['checkout_id' => (int)$existing['id']]. Its caller uses this return value or depends on the early exit.
 317 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 318 |                 $cart = query('SELECT * FROM cart WHERE user_id=? ORDER BY product_id', [$uid])->fetchAll();
     | // Runs SQL SELECT on cart. Changing the WHERE clause or bound parameters changes which rows are affected.
 319 |                 if (!$cart) {
     | // Runs the following branch when !$cart is satisfied. Changing the test changes when this path runs.
 320 |                     fail('Keranjang masih kosong.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 321 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 322 |                 $tripIds = [];
     | // Updates $tripIds using []. Later reads see this changed value.
 323 |                 foreach ($cart as $item) {
     | // Iterates according to $cart as $item. Changing bounds or the source changes which entries are visited.
 324 |                     $product = one('SELECT trip_id FROM products WHERE id=?', [$item['product_id']]);
     | // Runs SQL SELECT on products. Changing the WHERE clause or bound parameters changes which rows are affected.
 325 |                     $tripIds[] = (int)$product['trip_id'];
     | // Continues the surrounding declaration or expression near $product = one('SELECT trip_id FROM products WHERE id=?', [$item['product_id']]);. This value or token is interpreted with the adjacent lines.
 326 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 327 |                 // Take trip locks in a consistent order so concurrent buyers are less likely to deadlock.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 328 |                 sort($tripIds);
     | // Calls or declares sort with the shown arguments. Different inputs can change its result, selection or side effects.
 329 |                 $trips = [];
     | // Updates $trips using []. Later reads see this changed value.
 330 |                 foreach (array_unique($tripIds) as $id) {
     | // Iterates according to array_unique($tripIds) as $id. Changing bounds or the source changes which entries are visited.
 331 |                     $trip = one('SELECT * FROM trips WHERE id=? FOR UPDATE', [$id]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 332 |                     activeTrip($trip);
     | // Calls or declares activeTrip with the shown arguments. Different inputs can change its result, selection or side effects.
 333 |                     if ((int)$trip['owner_id'] === $uid) {
     | // Runs the following branch when (int)$trip['owner_id'] === $uid is satisfied. Changing the test changes when this path runs.
 334 |                         fail('Tidak dapat membeli barang sendiri.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 335 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 336 |                     // Keep each locked trip row to find its seller when notifying them later.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 337 |                     $trips[$id] = $trip;
     | // Continues the surrounding declaration or expression near // Keep each locked trip row to find its seller when notifying them later.. This value or token is interpreted with the adjacent lines.
 338 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 339 |                 $groups = [];
     | // Updates $groups using []. Later reads see this changed value.
 340 |                 $total = 0;
     | // Updates $total using 0. Later reads see this changed value.
 341 |                 foreach ($cart as $item) {
     | // Iterates according to $cart as $item. Changing bounds or the source changes which entries are visited.
 342 |                     $product = one('SELECT * FROM products WHERE id=? FOR UPDATE', [$item['product_id']]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 343 |                     $quantity = (int)$item['quantity'];
     | // Updates $quantity using (int)$item['quantity']. Later reads see this changed value.
 344 |                     if ((int)$product['stock'] < $quantity) {
     | // Runs the following branch when (int)$product['stock'] < $quantity is satisfied. Changing the test changes when this path runs.
 345 |                         fail('Stok ' . $product['name'] . ' tidak cukup. Perbarui keranjang.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 346 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 347 |                     $product['quantity'] = $quantity;
     | // Continues the surrounding declaration or expression near }. This value or token is interpreted with the adjacent lines.
 348 |                     // Group checked items by trip because each trip owns a separate order and seller.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 349 |                     $groups[(int)$product['trip_id']][] = $product;
     | // Continues the surrounding declaration or expression near // Group checked items by trip because each trip owns a separate order and seller.. This value or token is interpreted with the adjacent lines.
 350 |                     // Compute the charge from the locked database price and requested quantity. Do not trust a client-supplied total.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 351 |                     $total += (int)$product['price'] * $quantity;
     | // Updates $total using (int)$product['price'] * $quantity. Later reads see this changed value.
 352 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 353 |                 // Allow an exact balance match. Using <= would reject a buyer who has exactly enough.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 354 |                 if ((int)$buyer['balance'] < $total) {
     | // Runs the following branch when (int)$buyer['balance'] < $total is satisfied. Changing the test changes when this path runs.
 355 |                     fail('Saldo tidak cukup. Lakukan top-up terlebih dahulu.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 356 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 357 |                 query('INSERT INTO checkouts(buyer_id,operation_key) VALUES(?,?)', [$uid,$key]);
     | // Runs SQL INSERT on checkouts. Changing the WHERE clause or bound parameters changes which rows are affected.
 358 |                 $checkoutId = (int)db()->lastInsertId();
     | // Updates $checkoutId using (int)db()->lastInsertId(). Later reads see this changed value.
 359 |                 foreach ($groups as $tripId => $items) {
     | // Iterates according to $groups as $tripId => $items. Changing bounds or the source changes which entries are visited.
 360 |                     $subtotal = array_sum(array_map(fn ($p) => (int)$p['price'] * $p['quantity'], $items));
     | // Updates $subtotal using array_sum(array_map(fn ($p) => (int)$p['price'] * $p['quantity'], $items)). Later reads see this changed value.
 361 |                     query('INSERT INTO orders(checkout_id,buyer_id,trip_id,total) VALUES(?,?,?,?)', [$checkoutId,$uid,$tripId,$subtotal]);
     | // Runs SQL INSERT on orders. Changing the WHERE clause or bound parameters changes which rows are affected.
 362 |                     $orderId = (int)db()->lastInsertId();
     | // Updates $orderId using (int)db()->lastInsertId(). Later reads see this changed value.
 363 |                     foreach ($items as $item) {
     | // Iterates according to $items as $item. Changing bounds or the source changes which entries are visited.
 364 |                         // Save what the buyer actually bought. Reading mutable product prices later would change order history.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 365 |                         query('INSERT INTO order_items(order_id,product_id,name,price,quantity) VALUES(?,?,?,?,?)', [$orderId,$item['id'],$item['name'],$item['price'],$item['quantity']]);
     | // Runs SQL INSERT on order_items. Changing the WHERE clause or bound parameters changes which rows are affected.
 366 |                         // Reduce inventory while the product row is locked. Removing the lock can let concurrent purchases oversell.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 367 |                         query('UPDATE products SET stock=stock-? WHERE id=?', [$item['quantity'],$item['id']]);
     | // Runs SQL UPDATE on products. Changing the WHERE clause or bound parameters changes which rows are affected.
 368 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 369 |                     notify((int)$trips[$tripId]['owner_id'], "Pesanan #$orderId telah dibayar.");
     | // Calls or declares notify with the shown arguments. Different inputs can change its result, selection or side effects.
 370 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 371 |                 // Hold the buyer’s funds inside the same transaction as stock and order writes.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 372 |                 query('UPDATE users SET balance=balance-? WHERE id=?', [$total,$uid]);
     | // Runs SQL UPDATE on users. Changing the WHERE clause or bound parameters changes which rows are affected.
 373 |                 query('INSERT INTO ledger(user_id,amount,description,operation_key) VALUES(?,?,?,?)', [$uid,-$total,'Pembayaran checkout #'.$checkoutId,'checkout:'.$checkoutId]);
     | // Runs SQL INSERT on ledger. Changing the WHERE clause or bound parameters changes which rows are affected.
 374 |                 // Clear just the checked-out buyer’s cart. Removing the filter would clear every buyer’s cart.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 375 |                 query('DELETE FROM cart WHERE user_id=?', [$uid]);
     | // Runs SQL DELETE on cart. Changing the WHERE clause or bound parameters changes which rows are affected.
 376 |                 notify($uid, 'Checkout berhasil. Saldo ditahan hingga pesanan selesai.');
     | // Calls or declares notify with the shown arguments. Different inputs can change its result, selection or side effects.
 377 |                 return ['checkout_id' => $checkoutId];
     | // Exits this function or callback with ['checkout_id' => $checkoutId]. Its caller uses this return value or depends on the early exit.
 378 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 379 |         // Returns the user’s balance and ledger.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 380 |         case 'wallet':
     | // Dispatches 'wallet' to the following branch. Renaming it requires updating its caller.
 381 |             return ['balance' => $user['balance'],'ledger' => query('SELECT * FROM ledger WHERE user_id=? ORDER BY id DESC LIMIT 100', [$uid])->fetchAll()];
     | // Runs SQL SELECT on ledger. Changing the WHERE clause or bound parameters changes which rows are affected.
 382 |         // Adds simulated rupiah and records an idempotent ledger entry.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 383 |         case 'topup':
     | // Dispatches 'topup' to the following branch. Renaming it requires updating its caller.
 384 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 385 |                 one('SELECT id FROM users WHERE id=? FOR UPDATE', [$uid]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 386 |                 $key = 'topup:'.text($data, 'operation_key', 80);
     | // Updates $key using 'topup:'.text($data, 'operation_key', 80). Later reads see this changed value.
 387 |                 $amount = integer($data, 'amount', 1000, 10000000);
     | // Updates $amount using integer($data, 'amount', 1000, 10000000). Later reads see this changed value.
 388 |                 $existing = one('SELECT amount FROM ledger WHERE user_id=? AND operation_key=?', [$uid,$key]);
     | // Runs SQL SELECT on ledger. Changing the WHERE clause or bound parameters changes which rows are affected.
 389 |                 if ($existing) {
     | // Runs the following branch when $existing is satisfied. Changing the test changes when this path runs.
 390 |                     if ((int)$existing['amount'] !== $amount) {
     | // Runs the following branch when (int)$existing['amount'] !== $amount is satisfied. Changing the test changes when this path runs.
 391 |                         fail('Top-up ini sudah diproses dengan nominal lain. Periksa riwayat saldo.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 392 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 393 |                     return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 394 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 395 |                 query('UPDATE users SET balance=balance+? WHERE id=?', [$amount,$uid]);
     | // Runs SQL UPDATE on users. Changing the WHERE clause or bound parameters changes which rows are affected.
 396 |                 query('INSERT INTO ledger(user_id,amount,description,operation_key) VALUES(?,?,?,?)', [$uid,$amount,'Top-up saldo',$key]);
     | // Runs SQL INSERT on ledger. Changing the WHERE clause or bound parameters changes which rows are affected.
 397 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 398 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 399 |         // Lists orders visible to the current buyer or seller.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 400 |         case 'orders':
     | // Dispatches 'orders' to the following branch. Renaming it requires updating its caller.
 401 |             $seller = ($_SERVER['HTTP_X_ROLE'] ?? '') === 'jastiper';
     | // Updates $seller using ($_SERVER['HTTP_X_ROLE'] ?? '') === 'jastiper'. Later reads see this changed value.
 402 |             $rows = query('SELECT o.*,t.name AS trip_name,t.owner_id,u.name AS buyer_name,s.name AS seller_name,r.rating,r.comment FROM orders o JOIN trips t ON t.id=o.trip_id JOIN users u ON u.id=o.buyer_id JOIN users s ON s.id=t.owner_id LEFT JOIN reviews r ON r.order_id=o.id WHERE '.($seller ? 't.owner_id=?' : 'o.buyer_id=?').' ORDER BY o.id DESC', [$uid])->fetchAll();
     | // Runs SQL SELECT on orders, trips, users, reviews. Changing the WHERE clause or bound parameters changes which rows are affected.
 403 |             foreach ($rows as &$row) {
     | // Iterates according to $rows as &$row. Changing bounds or the source changes which entries are visited.
 404 |                 $row['items'] = query('SELECT * FROM order_items WHERE order_id=?', [$row['id']])->fetchAll();
     | // Runs SQL SELECT on order_items. Changing the WHERE clause or bound parameters changes which rows are affected.
 405 |             }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 406 |             return $rows;
     | // Exits this function or callback with $rows. Its caller uses this return value or depends on the early exit.
 407 |         // Enforces the order sequence and releases funds only after buyer confirmation.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 408 |         case 'order_status':
     | // Dispatches 'order_status' to the following branch. Renaming it requires updating its caller.
 409 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 410 |                 $id = integer($data, 'id');
     | // Updates $id using integer($data, 'id'). Later reads see this changed value.
 411 |                 $order = one('SELECT o.*,t.owner_id FROM orders o JOIN trips t ON t.id=o.trip_id WHERE o.id=?', [$id]);
     | // Runs SQL SELECT on orders, trips. Changing the WHERE clause or bound parameters changes which rows are affected.
 412 |                 if (!$order) {
     | // Runs the following branch when !$order is satisfied. Changing the test changes when this path runs.
 413 |                     fail('Pesanan tidak ditemukan.', 404);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 414 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 415 |                 $next = text($data, 'status', 20);
     | // Updates $next using text($data, 'status', 20). Later reads see this changed value.
 416 |                 $buyer = (int)$order['buyer_id'];
     | // Updates $buyer using (int)$order['buyer_id']. Later reads see this changed value.
 417 |                 $seller = (int)$order['owner_id'];
     | // Updates $seller using (int)$order['owner_id']. Later reads see this changed value.
 418 |                 // Use ascending user locks for settlement to avoid buyer/seller lock inversion.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 419 |                 $lockIds = [$buyer,$seller];
     | // Updates $lockIds using [$buyer,$seller]. Later reads see this changed value.
 420 |                 sort($lockIds);
     | // Calls or declares sort with the shown arguments. Different inputs can change its result, selection or side effects.
 421 |                 foreach (array_unique($lockIds) as $lockId) {
     | // Iterates according to array_unique($lockIds) as $lockId. Changing bounds or the source changes which entries are visited.
 422 |                     one('SELECT id FROM users WHERE id=? FOR UPDATE', [$lockId]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 423 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 424 |                 $order = one('SELECT * FROM orders WHERE id=? FOR UPDATE', [$id]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 425 |                 if ($next === 'completed') {
     | // Runs the following branch when $next === 'completed' is satisfied. Changing the test changes when this path runs.
 426 |                     requireRole('penitip');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 427 |                     if ($buyer !== $uid) {
     | // Runs the following branch when $buyer !== $uid is satisfied. Changing the test changes when this path runs.
 428 |                         fail('Pesanan tidak dapat diakses.', 403);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 429 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 430 |                 } else {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
 431 |                     requireRole('jastiper');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 432 |                     if ($seller !== $uid) {
     | // Runs the following branch when $seller !== $uid is satisfied. Changing the test changes when this path runs.
 433 |                         fail('Pesanan tidak dapat diakses.', 403);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 434 |                     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 435 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 436 |                 if ($order['status'] === $next) {
     | // Runs the following branch when $order['status'] === $next is satisfied. Changing the test changes when this path runs.
 437 |                     return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 438 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 439 |                 $allowed = ['paid' => 'purchased','purchased' => 'delivered','delivered' => 'completed'];
     | // Updates $allowed using ['paid' => 'purchased','purchased' => 'delivered','delivered' => 'completed']. Later reads see this changed value.
 440 |                 if (($allowed[$order['status']] ?? '') !== $next) {
     | // Runs the following branch when ($allowed[$order['status']] ?? '') !== $next is satisfied. Changing the test changes when this path runs.
 441 |                     fail('Urutan status pesanan tidak valid.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 442 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 443 |                 query('UPDATE orders SET status=? WHERE id=?', [$next,$id]);
     | // Runs SQL UPDATE on orders. Changing the WHERE clause or bound parameters changes which rows are affected.
 444 |                 if ($next === 'completed') {
     | // Runs the following branch when $next === 'completed' is satisfied. Changing the test changes when this path runs.
 445 |                     query('UPDATE users SET balance=balance+? WHERE id=?', [$order['total'],$seller]);
     | // Runs SQL UPDATE on users. Changing the WHERE clause or bound parameters changes which rows are affected.
 446 |                     query('INSERT INTO ledger(user_id,amount,description,operation_key) VALUES(?,?,?,?)', [$seller,$order['total'],"Pesanan #$id selesai",'settle:'.$id]);
     | // Runs SQL INSERT on ledger. Changing the WHERE clause or bound parameters changes which rows are affected.
 447 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 448 |                 notify($buyer, "Pesanan #$id berstatus $next.");
     | // Calls or declares notify with the shown arguments. Different inputs can change its result, selection or side effects.
 449 |                 notify($seller, "Pesanan #$id berstatus $next.");
     | // Calls or declares notify with the shown arguments. Different inputs can change its result, selection or side effects.
 450 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 451 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 452 |         // Adds or updates feedback for an eligible purchase.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 453 |         case 'review':
     | // Dispatches 'review' to the following branch. Renaming it requires updating its caller.
 454 |             requireRole('penitip');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 455 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 456 |                 $id = integer($data, 'order_id');
     | // Updates $id using integer($data, 'order_id'). Later reads see this changed value.
 457 |                 $order = one('SELECT * FROM orders WHERE id=? FOR UPDATE', [$id]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 458 |                 if (!$order || (int)$order['buyer_id'] !== $uid || $order['status'] !== 'completed') {
     | // Runs the following branch when !$order || (int)$order['buyer_id'] !== $uid || $order['status'] !== 'completed' is satisfied. Changing the test changes when this path runs.
 459 |                     fail('Ulasan tersedia setelah pesanan selesai.', 403);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 460 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 461 |                 if (one('SELECT order_id FROM reviews WHERE order_id=?', [$id])) {
     | // Runs SQL SELECT on reviews. Changing the WHERE clause or bound parameters changes which rows are affected.
 462 |                     fail('Pesanan sudah diulas.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 463 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 464 |                 query('INSERT INTO reviews(order_id,rating,comment) VALUES(?,?,?)', [$id,integer($data, 'rating', 1, 5),text($data, 'comment', 1000)]);
     | // Runs SQL INSERT on reviews. Changing the WHERE clause or bound parameters changes which rows are affected.
 465 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 466 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 467 |         // Validates trip ownership, GPS bounds and photo ownership before storing a point.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 468 |         case 'checkin':
     | // Dispatches 'checkin' to the following branch. Renaming it requires updating its caller.
 469 |             requireRole('jastiper');
     | // Loads or exposes Role( for this file. Moving the dependency requires updating this reference.
 470 |             return transaction(function () use ($data, $uid) {
     | // Exits this function or callback with transaction(function () use ($data, $uid) {. Its caller uses this return value or depends on the early exit.
 471 |                 $trip = ownTrip(integer($data, 'trip_id'), $uid, true);
     | // Updates $trip using ownTrip(integer($data, 'trip_id'), $uid, true). Later reads see this changed value.
 472 |                 if ($trip['status'] !== 'live' || date('Y-m-d') < $trip['departure'] || date('Y-m-d') > $trip['return_date']) {
     | // Runs the following branch when $trip['status'] !== 'live' || date('Y-m-d') < $trip['departure'] || date('Y-m-d') > $trip['return_date'] is satisfied. Changing the test changes when this path runs.
 473 |                     fail('Check-in hanya tersedia saat live trip pada tanggalnya.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 474 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 475 |                 // Parse latitude as a float. The bounds check below rejects coordinates outside the geographic range.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 476 |                 $latitude = filter_var($data['latitude'] ?? null, FILTER_VALIDATE_FLOAT);
     | // Updates $latitude using filter_var($data['latitude'] ?? null, FILTER_VALIDATE_FLOAT). Later reads see this changed value.
 477 |                 // Parse longitude separately. Swapping it with latitude would place the pin in the wrong location.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 478 |                 $longitude = filter_var($data['longitude'] ?? null, FILTER_VALIDATE_FLOAT);
     | // Updates $longitude using filter_var($data['longitude'] ?? null, FILTER_VALIDATE_FLOAT). Later reads see this changed value.
 479 |                 // Read the device’s estimated error in meters. The map displays this estimate.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 480 |                 $accuracy = filter_var($data['accuracy'] ?? null, FILTER_VALIDATE_FLOAT);
     | // Updates $accuracy using filter_var($data['accuracy'] ?? null, FILTER_VALIDATE_FLOAT). Later reads see this changed value.
 481 |                 if ($latitude === false || $longitude === false || $accuracy === false || !is_finite($latitude) || !is_finite($longitude) || !is_finite($accuracy) || abs($latitude) > 90 || abs($longitude) > 180 || $accuracy < 0) {
     | // Runs the following branch when $latitude === false || $longitude === false || $accuracy === false || !is_finite($latitude) || !is_finite($longitude) || !is_finite($accuracy) || abs($latitude) > 90 || abs($longitude) > 180 || $accuracy < 0 is satisfied. Changing the test changes when this path runs.
 482 |                     fail('Koordinat GPS tidak valid.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 483 |                 }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 484 |                 $photo = ownedImage(text($data,'photo',255),$uid);
     | // Updates $photo using ownedImage(text($data,'photo',255),$uid). Later reads see this changed value.
 485 |                 query('INSERT INTO checkins(trip_id,latitude,longitude,accuracy,note,photo) VALUES(?,?,?,?,?,?)',[$trip['id'],$latitude,$longitude,$accuracy,text($data,'note',200),$photo]);
     | // Runs SQL INSERT on checkins. Changing the WHERE clause or bound parameters changes which rows are affected.
 486 |                 return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 487 |             });
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 488 |         // Validates and stores the image and returns its relative path.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 489 |         case 'upload': return ['path' => saveImage(text($data,'image',8000000),$uid)];
     | // Dispatches 'upload': return ['path' => saveImage(text($data,'image',8000000),$uid)]; to the following branch. Renaming it requires updating its caller.
 490 |         // Lists recent inbox entries for the current user.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 491 |         case 'inbox': return query('SELECT * FROM notifications WHERE user_id=? ORDER BY id DESC LIMIT 100',[$uid])->fetchAll();
     | // Runs SQL SELECT on notifications. Changing the WHERE clause or bound parameters changes which rows are affected.
 492 |         // Marks the current user’s notifications as read.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 493 |         case 'read_inbox': query('UPDATE notifications SET is_read=1 WHERE user_id=?',[$uid]);
     | // Runs SQL UPDATE on notifications. Changing the WHERE clause or bound parameters changes which rows are affected.
 494 |             return [];
     | // Exits this function or callback with []. Its caller uses this return value or depends on the early exit.
 495 |         default: fail('Endpoint tidak ditemukan.',404);
     | // Continues the surrounding declaration or expression near return [];. This value or token is interpreted with the adjacent lines.
 496 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 497 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
