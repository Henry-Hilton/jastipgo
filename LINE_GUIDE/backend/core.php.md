# backend/core.php

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/backend/core.php)

232 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | <?php
     | // Provides XML/HTML document metadata, a comment marker or a declaration. Keep required header syntax intact.
   2 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   3 | declare(strict_types=1);
     | // Calls or declares declare with the shown arguments. Different inputs can change its result, selection or side effects.
   4 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
   5 | final class ApiError extends RuntimeException
     | // Declares ApiError and its members. Changing its base type or interface changes which members and lifecycle methods its callers can use.
   6 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   7 |     public function __construct(string $message, public int $status = 422)
     | // Continues the surrounding declaration or expression near {. This value or token is interpreted with the adjacent lines.
   8 |     {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
   9 |         parent::__construct($message);
     | // Continues the surrounding declaration or expression near {. This value or token is interpreted with the adjacent lines.
  10 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  11 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  12 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  13 | // Stops the current operation with a safe client message and status. The API converts it to JSON.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  14 | function fail(string $message, int $status = 422): never
     | // Calls or declares fail with the shown arguments. Different inputs can change its result, selection or side effects.
  15 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  16 |     throw new ApiError($message, $status);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  17 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  18 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  19 | // Creates or reuses the configured PDO connection. A different DSN points at a different database.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 | function db(): PDO
     | // Calls or declares db with the shown arguments. Different inputs can change its result, selection or side effects.
  21 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  22 |     static $connection;
     | // Continues the surrounding declaration or expression near {. This value or token is interpreted with the adjacent lines.
  23 |     if ($connection instanceof PDO) {
     | // Runs the following branch when $connection instanceof PDO is satisfied. Changing the test changes when this path runs.
  24 |         return $connection;
     | // Exits this function or callback with $connection. Its caller uses this return value or depends on the early exit.
  25 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  26 |     $path = __DIR__ . '/config.php';
     | // Updates $path using __DIR__ . '/config.php'. Later reads see this changed value.
  27 |     $config = is_file($path) ? require $path : [];
     | // Updates $config using is_file($path) ? require $path : []. Later reads see this changed value.
  28 |     date_default_timezone_set($config['timezone'] ?? 'Asia/Jakarta');
     | // Calls or declares date_default_timezone_set with the shown arguments. Different inputs can change its result, selection or side effects.
  29 |     $dsn = getenv('JASTIPGO_DSN') ?: ($config['dsn'] ?? '');
     | // Updates $dsn using getenv('JASTIPGO_DSN') ?: ($config['dsn'] ?? ''). Later reads see this changed value.
  30 |     if ($dsn === '') {
     | // Runs the following branch when $dsn === '' is satisfied. Changing the test changes when this path runs.
  31 |         fail('Backend database belum dikonfigurasi.', 503);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  32 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  33 |     $connection = new PDO(
     | // Updates $connection using new PDO(. Later reads see this changed value.
  34 |         $dsn,
     | // Continues the surrounding declaration or expression near $connection = new PDO(. This value or token is interpreted with the adjacent lines.
  35 |         getenv('JASTIPGO_DB_USER') ?: ($config['user'] ?? ''),
     | // Calls or declares getenv with the shown arguments. Different inputs can change its result, selection or side effects.
  36 |         getenv('JASTIPGO_DB_PASSWORD') ?: ($config['password'] ?? ''),
     | // Calls or declares getenv with the shown arguments. Different inputs can change its result, selection or side effects.
  37 |         [
     | // Opens a list. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  38 |             PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
     | // Continues the surrounding declaration or expression near [. This value or token is interpreted with the adjacent lines.
  39 |             PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
     | // Continues the surrounding declaration or expression near PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,. This value or token is interpreted with the adjacent lines.
  40 |             PDO::ATTR_EMULATE_PREPARES => false,
     | // Continues the surrounding declaration or expression near PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,. This value or token is interpreted with the adjacent lines.
  41 |         ]
     | // Closes a list or index expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  42 |     );
     | // Closes a call or grouped expression. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  43 |     $connection->exec('SET time_zone = ' . $connection->quote(date('P')));
     | // Continues the surrounding declaration or expression near );. This value or token is interpreted with the adjacent lines.
  44 |     return $connection;
     | // Exits this function or callback with $connection. Its caller uses this return value or depends on the early exit.
  45 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  46 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  47 | // Prepares SQL and binds values separately. Keep user input in parameters instead of interpolating it.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  48 | function query(string $sql, array $params = []): PDOStatement
     | // Calls or declares query with the shown arguments. Different inputs can change its result, selection or side effects.
  49 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  50 |     $statement = db()->prepare($sql);
     | // Updates $statement using db()->prepare($sql). Later reads see this changed value.
  51 |     $statement->execute($params);
     | // Continues the surrounding declaration or expression near $statement = db()->prepare($sql);. This value or token is interpreted with the adjacent lines.
  52 |     return $statement;
     | // Exits this function or callback with $statement. Its caller uses this return value or depends on the early exit.
  53 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  54 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  55 | // Reads the first matched row or the helper's empty-row value.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  56 | function one(string $sql, array $params = []): array
     | // Calls or declares one with the shown arguments. Different inputs can change its result, selection or side effects.
  57 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  58 |     return query($sql, $params)->fetch() ?: [];
     | // Exits this function or callback with query($sql, $params)->fetch() ?: []. Its caller uses this return value or depends on the early exit.
  59 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  60 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  61 | // Commits grouped writes together or rolls them back when any statement fails.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  62 | function transaction(callable $work): mixed
     | // Calls or declares transaction with the shown arguments. Different inputs can change its result, selection or side effects.
  63 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  64 |     db()->beginTransaction();
     | // Calls or declares db with the shown arguments. Different inputs can change its result, selection or side effects.
  65 |     try {
     | // Continues the surrounding declaration or expression near db()->beginTransaction();. This value or token is interpreted with the adjacent lines.
  66 |         $result = $work();
     | // Updates $result using $work(). Later reads see this changed value.
  67 |         db()->commit();
     | // Calls or declares db with the shown arguments. Different inputs can change its result, selection or side effects.
  68 |         return $result;
     | // Exits this function or callback with $result. Its caller uses this return value or depends on the early exit.
  69 |     } catch (Throwable $error) {
     | // Starts the alternate, error or cleanup branch of the preceding block. Changing it changes what happens after a failed or skipped operation.
  70 |         if (db()->inTransaction()) {
     | // Runs the following branch when db()->inTransaction() is satisfied. Changing the test changes when this path runs.
  71 |             db()->rollBack();
     | // Calls or declares db with the shown arguments. Different inputs can change its result, selection or side effects.
  72 |         }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  73 |         throw $error;
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  74 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  75 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  76 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  77 | // Validates text input by name and maximum length. Match schema limits when changing it.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  78 | function text(array $data, string $key, int $max = 150, bool $required = true): string
     | // Calls or declares text with the shown arguments. Different inputs can change its result, selection or side effects.
  79 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  80 |     $value = $data[$key] ?? '';
     | // Updates $value using $data[$key] ?? ''. Later reads see this changed value.
  81 |     if (!is_string($value)) {
     | // Runs the following branch when !is_string($value) is satisfied. Changing the test changes when this path runs.
  82 |         fail("Isian $key tidak valid.");
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  83 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  84 |     $value = trim($value);
     | // Updates $value using trim($value). Later reads see this changed value.
  85 |     if (($required && $value === '') || strlen($value) > $max) {
     | // Runs the following branch when ($required && $value === '') || strlen($value) > $max is satisfied. Changing the test changes when this path runs.
  86 |         fail("Periksa isian $key.");
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  87 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  88 |     return $value;
     | // Exits this function or callback with $value. Its caller uses this return value or depends on the early exit.
  89 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  90 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
  91 | // Validates an integer within its declared range. Raising it changes what the server accepts.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  92 | function integer(array $data, string $key, int $min = 1, int $max = 1000000000): int
     | // Calls or declares integer with the shown arguments. Different inputs can change its result, selection or side effects.
  93 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  94 |     $value = filter_var($data[$key] ?? null, FILTER_VALIDATE_INT);
     | // Updates $value using filter_var($data[$key] ?? null, FILTER_VALIDATE_INT). Later reads see this changed value.
  95 |     if ($value === false || $value < $min || $value > $max) {
     | // Runs the following branch when $value === false || $value < $min || $value > $max is satisfied. Changing the test changes when this path runs.
  96 |         fail("Periksa angka $key.");
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
  97 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
  98 |     return $value;
     | // Exits this function or callback with $value. Its caller uses this return value or depends on the early exit.
  99 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 100 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 101 | // Checks the stored date format before SQL receives it.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 102 | function dateValue(array $data, string $key): string
     | // Calls or declares dateValue with the shown arguments. Different inputs can change its result, selection or side effects.
 103 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 104 |     $value = text($data, $key, 10);
     | // Updates $value using text($data, $key, 10). Later reads see this changed value.
 105 |     $parsed = DateTimeImmutable::createFromFormat('!Y-m-d', $value);
     | // Updates $parsed using DateTimeImmutable::createFromFormat('!Y-m-d', $value). Later reads see this changed value.
 106 |     if (!$parsed || $parsed->format('Y-m-d') !== $value) {
     | // Runs the following branch when !$parsed || $parsed->format('Y-m-d') !== $value is satisfied. Changing the test changes when this path runs.
 107 |         fail('Tanggal tidak valid.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 108 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 109 |     return $value;
     | // Exits this function or callback with $value. Its caller uses this return value or depends on the early exit.
 110 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 111 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 112 | // Looks up the hashed bearer token and checks expiry. Removing these checks would expose authenticated actions.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 113 | function currentUser(): array
     | // Calls or declares currentUser with the shown arguments. Different inputs can change its result, selection or side effects.
 114 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 115 |     $header = $_SERVER['HTTP_AUTHORIZATION'] ?? '';
     | // Updates $header using $_SERVER['HTTP_AUTHORIZATION'] ?? ''. Later reads see this changed value.
 116 |     if (!preg_match('/^Bearer ([a-f0-9]{64})$/', $header, $match)) {
     | // Runs the following branch when !preg_match('/^Bearer ([a-f0-9]{64})$/', $header, $match) is satisfied. Changing the test changes when this path runs.
 117 |         fail('Silakan masuk kembali.', 401);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 118 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 119 |     $user = one('SELECT u.id,u.name,u.email,u.balance FROM sessions s JOIN users u ON u.id=s.user_id WHERE s.token_hash=? AND s.expires_at>NOW()', [hash('sha256', $match[1])]);
     | // Runs SQL SELECT on sessions, users. Changing the WHERE clause or bound parameters changes which rows are affected.
 120 |     if (!$user) {
     | // Runs the following branch when !$user is satisfied. Changing the test changes when this path runs.
 121 |         fail('Sesi berakhir. Silakan masuk kembali.', 401);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 122 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 123 |     return $user;
     | // Exits this function or callback with $user. Its caller uses this return value or depends on the early exit.
 124 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 125 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 126 | // Rejects actions that do not match the requested role. Ownership checks are separate.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 127 | function requireRole(string $role): void
     | // Calls or declares requireRole with the shown arguments. Different inputs can change its result, selection or side effects.
 128 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 129 |     if (($_SERVER['HTTP_X_ROLE'] ?? '') !== $role) {
     | // Runs the following branch when ($_SERVER['HTTP_X_ROLE'] ?? '') !== $role is satisfied. Changing the test changes when this path runs.
 130 |         fail("Beralih ke peran $role untuk tindakan ini.", 403);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 131 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 132 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 133 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 134 | // Finds a trip owned by this user and can lock the row during a transaction.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 135 | function ownTrip(int $id, int $userId, bool $lock = false): array
     | // Calls or declares ownTrip with the shown arguments. Different inputs can change its result, selection or side effects.
 136 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 137 |     $trip = one('SELECT * FROM trips WHERE id=?' . ($lock ? ' FOR UPDATE' : ''), [$id]);
     | // Reads the selected rows and holds locks on selected rows until commit or rollback; removing it can allow concurrent writes to race. The bound values decide which rows are locked.
 138 |     if (!$trip || (int)$trip['owner_id'] !== $userId) {
     | // Runs the following branch when !$trip || (int)$trip['owner_id'] !== $userId is satisfied. Changing the test changes when this path runs.
 139 |         fail('Trip tidak dapat diakses.', 403);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 140 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 141 |     return $trip;
     | // Exits this function or callback with $trip. Its caller uses this return value or depends on the early exit.
 142 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 143 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 144 | // Rejects trips that cannot accept new shopping activity.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 145 | function activeTrip(array $trip): void
     | // Calls or declares activeTrip with the shown arguments. Different inputs can change its result, selection or side effects.
 146 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 147 |     if (!in_array($trip['status'], ['open', 'live'], true) || $trip['return_date'] < date('Y-m-d')) {
     | // Runs the following branch when !in_array($trip['status'], ['open', 'live'], true) || $trip['return_date'] < date('Y-m-d') is satisfied. Changing the test changes when this path runs.
 148 |         fail('Trip sudah tidak menerima pesanan.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 149 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 150 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 151 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 152 | // Writes an inbox item to the specified user's account.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 153 | function notify(int $userId, string $message): void
     | // Calls or declares notify with the shown arguments. Different inputs can change its result, selection or side effects.
 154 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 155 |     query('INSERT INTO notifications(user_id,message) VALUES(?,?)', [$userId, $message]);
     | // Runs SQL INSERT on notifications. Changing the WHERE clause or bound parameters changes which rows are affected.
 156 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 157 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 158 | // Replaces the product's category links with the validated ID set.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 159 | function productCategories(int $productId, mixed $ids): void
     | // Calls or declares productCategories with the shown arguments. Different inputs can change its result, selection or side effects.
 160 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 161 |     if (!is_array($ids) || !$ids || count($ids) > 6) {
     | // Runs the following branch when !is_array($ids) || !$ids || count($ids) > 6 is satisfied. Changing the test changes when this path runs.
 162 |         fail('Pilih minimal satu kategori.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 163 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 164 |     $categories = [];
     | // Updates $categories using []. Later reads see this changed value.
 165 |     foreach ($ids as $id) {
     | // Iterates according to $ids as $id. Changing bounds or the source changes which entries are visited.
 166 |         $categories[] = integer(['id' => $id], 'id', 1, 6);
     | // Continues the surrounding declaration or expression near foreach ($ids as $id) {. This value or token is interpreted with the adjacent lines.
 167 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 168 |     query('DELETE FROM product_categories WHERE product_id=?', [$productId]);
     | // Runs SQL DELETE on product_categories. Changing the WHERE clause or bound parameters changes which rows are affected.
 169 |     foreach (array_unique($categories) as $id) {
     | // Iterates according to array_unique($categories) as $id. Changing bounds or the source changes which entries are visited.
 170 |         query('INSERT INTO product_categories(product_id,category_id) VALUES(?,?)', [$productId, $id]);
     | // Runs SQL INSERT on product_categories. Changing the WHERE clause or bound parameters changes which rows are affected.
 171 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 172 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 173 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 174 | // Returns product rows and related display data for an internally constructed query.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 175 | function productRows(string $where, array $params, int $userId): array
     | // Calls or declares productRows with the shown arguments. Different inputs can change its result, selection or side effects.
 176 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 177 |     $rows = query('SELECT p.*,t.name AS trip_name,t.destination,t.departure,t.return_date,t.status AS trip_status,t.owner_id,u.name AS owner_name,
     | // Runs SQL SELECT on the referenced table. Changing the WHERE clause or bound parameters changes which rows are affected.
 178 |         EXISTS(SELECT 1 FROM favorites f WHERE f.product_id=p.id AND f.user_id=?) AS favorite
     | // Calls or declares EXISTS with the shown arguments. Different inputs can change its result, selection or side effects.
 179 |         FROM products p JOIN trips t ON t.id=p.trip_id JOIN users u ON u.id=t.owner_id WHERE ' . $where . ' ORDER BY p.id DESC', [$userId, ...$params])->fetchAll();
     | // Continues the surrounding declaration or expression near EXISTS(SELECT 1 FROM favorites f WHERE f.product_id=p.id AND f.user_id=?) AS favorite. This value or token is interpreted with the adjacent lines.
 180 |     foreach ($rows as &$row) {
     | // Iterates according to $rows as &$row. Changing bounds or the source changes which entries are visited.
 181 |         $row['categories'] = query('SELECT c.* FROM categories c JOIN product_categories pc ON pc.category_id=c.id WHERE pc.product_id=?', [$row['id']])->fetchAll();
     | // Runs SQL SELECT on categories, product_categories. Changing the WHERE clause or bound parameters changes which rows are affected.
 182 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 183 |     return $rows;
     | // Exits this function or callback with $rows. Its caller uses this return value or depends on the early exit.
 184 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 185 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 186 | // Validates base64, checks file type and dimensions, and re-encodes the upload as PNG.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 187 | function saveImage(string $encoded, int $userId): string
     | // Calls or declares saveImage with the shown arguments. Different inputs can change its result, selection or side effects.
 188 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 189 |     // Limits base64 text before decoding. Any increase must fit the request limit and server memory budget.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 190 |     if (strlen($encoded) > 8000000) {
     | // Runs the following branch when strlen($encoded) > 8000000 is satisfied. Changing the test changes when this path runs.
 191 |         fail('Foto maksimal 6 MB.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 192 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 193 |     // Strict decoding rejects invalid input. Decoded bytes have their own separate size cap.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 194 |     $bytes = base64_decode($encoded, true);
     | // Updates $bytes using base64_decode($encoded, true). Later reads see this changed value.
 195 |     if ($bytes === false || strlen($bytes) > 6000000) {
     | // Runs the following branch when $bytes === false || strlen($bytes) > 6000000 is satisfied. Changing the test changes when this path runs.
 196 |         fail('Foto tidak valid.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 197 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 198 |     $image = @getimagesizefromstring($bytes);
     | // Updates $image using @getimagesizefromstring($bytes). Later reads see this changed value.
 199 |     if (!$image || !in_array($image['mime'], ['image/jpeg','image/png'], true)
     | // Runs the following branch when !$image || !in_array($image['mime'], ['image/jpeg','image/png'], true is satisfied. Changing the test changes when this path runs.
 200 |         || $image[0] > 4096 || $image[1] > 4096 || $image[0] * $image[1] > 16000000) {
     | // Continues the surrounding expression with this member, branch, condition or spread. Read the line with the preceding expression before changing it.
 201 |         fail('Gunakan foto JPG/PNG maksimal 4096 piksel dan 16 megapiksel.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 202 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 203 |     if (!function_exists('imagecreatefromstring')) {
     | // Runs the following branch when !function_exists('imagecreatefromstring') is satisfied. Changing the test changes when this path runs.
 204 |         fail('Server memerlukan ekstensi GD untuk menyimpan PNG.', 503);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 205 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 206 |     $decoded = @imagecreatefromstring($bytes);
     | // Updates $decoded using @imagecreatefromstring($bytes). Later reads see this changed value.
 207 |     if (!$decoded) {
     | // Runs the following branch when !$decoded is satisfied. Changing the test changes when this path runs.
 208 |         fail('Foto tidak dapat dibaca.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 209 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 210 |     $folder = __DIR__ . '/images/' . $userId;
     | // Updates $folder using __DIR__ . '/images/' . $userId. Later reads see this changed value.
 211 |     if (!is_dir($folder) && !mkdir($folder, 0775, true) && !is_dir($folder)) {
     | // Runs the following branch when !is_dir($folder) && !mkdir($folder, 0775, true) && !is_dir($folder) is satisfied. Changing the test changes when this path runs.
 212 |         fail('Folder foto tidak dapat dibuat.', 500);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 213 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 214 |     // Combines the user directory, timestamp and random suffix to prevent overwrite. Keep the path format in sync with image.php.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 215 |     $path = 'images/' . $userId . '/' . date('YmdHis') . '_' . bin2hex(random_bytes(8)) . '.png';
     | // Updates $path using 'images/' . $userId . '/' . date('YmdHis') . '_' . bin2hex(random_bytes(8)) . '.png'. Later reads see this changed value.
 216 |     if (!imagepng($decoded, __DIR__ . '/' . $path)) {
     | // Runs the following branch when !imagepng($decoded, __DIR__ . '/' . $path) is satisfied. Changing the test changes when this path runs.
 217 |         fail('Foto gagal disimpan.', 500);
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 218 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 219 |     return $path;
     | // Exits this function or callback with $path. Its caller uses this return value or depends on the early exit.
 220 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 221 |
     | // Blank separator for readability. Removing it has no effect outside a multiline string or markup text.
 222 | // Accepts empty optional photos or verifies that a stored path belongs to the uploader.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 223 | function ownedImage(string $path, int $userId): string
     | // Calls or declares ownedImage with the shown arguments. Different inputs can change its result, selection or side effects.
 224 | {
     | // Opens a block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 225 |     if ($path === '') {
     | // Runs the following branch when $path === '' is satisfied. Changing the test changes when this path runs.
 226 |         return '';
     | // Exits this function or callback with ''. Its caller uses this return value or depends on the early exit.
 227 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 228 |     if (!preg_match('#^images/' . $userId . '/[a-zA-Z0-9_]+\.png$#', $path) || !is_file(__DIR__ . '/' . $path)) {
     | // Runs the following branch when !preg_match('#^images/' . $userId . '/[a-zA-Z0-9_]+\.png$#', $path) || !is_file(__DIR__ . '/' . $path) is satisfied. Changing the test changes when this path runs.
 229 |         fail('Unggah foto terlebih dahulu.');
     | // Stops the current operation and reports this error to the caller. Changing the condition or status changes which failures the UI sees.
 230 |     }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
 231 |     return $path;
     | // Exits this function or callback with $path. Its caller uses this return value or depends on the early exit.
 232 | }
     | // Closes the current block. Moving or removing this delimiter changes how surrounding expressions are grouped or can cause a syntax error.
````
