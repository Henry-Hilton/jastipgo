# backend/schema.sql

[Original file](https://github.com/Henry-Hilton/jastipgo/blob/1ae4d3296741ff2cd111d5c345779a2920b82c51/backend/schema.sql)

198 original lines, including separators. Line numbers refer to the linked revision.

````text
   1 | -- Import into the existing student database. All money values use whole rupiah.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   2 | SET NAMES utf8mb4;
     | // Sets connection text encoding for the import. Keep UTF-8 for Indonesian text and other Unicode data.
   3 | -- Stores accounts, password hashes and integer rupiah balances. Existing tables need migrations for column changes.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
   4 | CREATE TABLE IF NOT EXISTS users (
     | // Defines the users table if absent. Editing this statement does not update a table already installed.
   5 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
   6 |  name VARCHAR(100) NOT NULL,
     | // Stores display name in column name with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
   7 |  email VARCHAR(190) NOT NULL UNIQUE,
     | // Stores sign-in email in column email with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
   8 |  password_hash VARCHAR(255) NOT NULL,
     | // Stores password digest used to verify sign-in in column password_hash with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
   9 |  balance BIGINT NOT NULL DEFAULT 0,
     | // Stores available rupiah in column balance with the declared type. NOT NULL requires a value. New inserts use 0 when this field is omitted. Changing its type or constraints requires an existing-database migration.
  10 |  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     | // Stores creation timestamp in column created_at with the declared type. NOT NULL requires a value. New inserts use CURRENT_TIMESTAMP when this field is omitted. Changing its type or constraints requires an existing-database migration.
  11 |  -- Enforces this constraint even when data is written outside the app.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  12 |  CHECK (balance >= 0)
     | // Rejects writes that fail the expression even when made outside the app.
  13 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
  14 | -- Stores token digests with expiry; the raw bearer token lives on the client.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  15 | CREATE TABLE IF NOT EXISTS sessions (
     | // Defines the sessions table if absent. Editing this statement does not update a table already installed.
  16 |  token_hash CHAR(64) PRIMARY KEY,
     | // Stores digest of the bearer token in column token_hash with the declared type. Changing its type or constraints requires an existing-database migration.
  17 |  user_id BIGINT UNSIGNED NOT NULL,
     | // Stores account reference in column user_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  18 |  expires_at DATETIME NOT NULL,
     | // Stores time after which the session is rejected in column expires_at with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  19 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  20 |  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  21 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
  22 | -- Stores the available product categories and their display names.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  23 | CREATE TABLE IF NOT EXISTS categories (
     | // Defines the categories table if absent. Editing this statement does not update a table already installed.
  24 |  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
  25 |  name VARCHAR(80) NOT NULL UNIQUE
     | // Stores display name in column name with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  26 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
  27 | INSERT IGNORE INTO categories (id,name) VALUES
     | // Seeds listed database rows. Changing IDs can affect references, even if the displayed labels still look right.
  28 |  (1,'Kuliner'),(2,'Oleh-oleh'),(3,'Fashion'),(4,'Kecantikan'),(5,'Elektronik'),(6,'Hobi');
     | // Continues the surrounding declaration or expression near INSERT IGNORE INTO categories (id,name) VALUES. This value or token is interpreted with the adjacent lines.
  29 | -- Stores each seller's destination, schedule and shopping status.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  30 | CREATE TABLE IF NOT EXISTS trips (
     | // Defines the trips table if absent. Editing this statement does not update a table already installed.
  31 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
  32 |  owner_id BIGINT UNSIGNED NOT NULL,
     | // Stores seller account reference in column owner_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  33 |  name VARCHAR(150) NOT NULL,
     | // Stores display name in column name with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  34 |  destination VARCHAR(150) NOT NULL,
     | // Stores destination in column destination with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  35 |  departure DATE NOT NULL,
     | // Stores first trip date in column departure with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  36 |  return_date DATE NOT NULL,
     | // Stores last trip date in column return_date with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  37 |  -- Restricts status values. Keep any new values aligned with PHP transitions and Flutter labels.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  38 |  status ENUM('open','live','finished') NOT NULL DEFAULT 'open',
     | // Stores stored lifecycle state in column status with the declared type. NOT NULL requires a value. New inserts use 'open' when this field is omitted. Changing its type or constraints requires an existing-database migration.
  39 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  40 |  FOREIGN KEY (owner_id) REFERENCES users(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  41 |  -- Enforces this constraint even when data is written outside the app.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  42 |  CHECK (return_date >= departure)
     | // Rejects writes that fail the expression even when made outside the app.
  43 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
  44 | -- Stores buyer requests and the seller's approval status for each trip.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  45 | CREATE TABLE IF NOT EXISTS requests (
     | // Defines the requests table if absent. Editing this statement does not update a table already installed.
  46 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
  47 |  trip_id BIGINT UNSIGNED NOT NULL,
     | // Stores trip reference in column trip_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  48 |  buyer_id BIGINT UNSIGNED NOT NULL,
     | // Stores buyer account reference in column buyer_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  49 |  name VARCHAR(150) NOT NULL,
     | // Stores display name in column name with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  50 |  description TEXT NOT NULL,
     | // Stores description in column description with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  51 |  -- Restricts status values. Keep any new values aligned with PHP transitions and Flutter labels.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  52 |  status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
     | // Stores stored lifecycle state in column status with the declared type. NOT NULL requires a value. New inserts use 'pending' when this field is omitted. Changing its type or constraints requires an existing-database migration.
  53 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  54 |  FOREIGN KEY (trip_id) REFERENCES trips(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  55 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  56 |  FOREIGN KEY (buyer_id) REFERENCES users(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  57 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
  58 | -- Stores stock and the current price. Previous orders use separate snapshots.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  59 | CREATE TABLE IF NOT EXISTS products (
     | // Defines the products table if absent. Editing this statement does not update a table already installed.
  60 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
  61 |  trip_id BIGINT UNSIGNED NOT NULL,
     | // Stores trip reference in column trip_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  62 |  source_request_id BIGINT UNSIGNED NULL UNIQUE,
     | // Stores source request id in column source_request_id with the declared type. NULL is allowed. Changing its type or constraints requires an existing-database migration.
  63 |  name VARCHAR(150) NOT NULL,
     | // Stores display name in column name with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  64 |  description TEXT NOT NULL,
     | // Stores description in column description with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  65 |  price BIGINT NOT NULL,
     | // Stores price in column price with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  66 |  stock INT NOT NULL,
     | // Stores stock in column stock with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  67 |  photo VARCHAR(255) NOT NULL DEFAULT '',
     | // Stores relative uploaded image path in column photo with the declared type. NOT NULL requires a value. New inserts use '' when this field is omitted. Changing its type or constraints requires an existing-database migration.
  68 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  69 |  FOREIGN KEY (trip_id) REFERENCES trips(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  70 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  71 |  FOREIGN KEY (source_request_id) REFERENCES requests(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  72 |  -- Enforces this constraint even when data is written outside the app.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  73 |  CHECK (price > 0), CHECK (stock >= 0)
     | // Rejects writes that fail the expression even when made outside the app.
  74 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
  75 | -- Links products and categories without duplicating product data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  76 | CREATE TABLE IF NOT EXISTS product_categories (
     | // Defines the product_categories table if absent. Editing this statement does not update a table already installed.
  77 |  product_id BIGINT UNSIGNED NOT NULL,
     | // Stores product reference in column product_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  78 |  category_id INT UNSIGNED NOT NULL,
     | // Stores category reference in column category_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  79 |  -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  80 |  PRIMARY KEY(product_id,category_id),
     | // Defines which values identify a row; changing it changes identity and references.
  81 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  82 |  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  83 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  84 |  FOREIGN KEY (category_id) REFERENCES categories(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  85 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
  86 | -- Stores current desired quantities per buyer and product before checkout.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  87 | CREATE TABLE IF NOT EXISTS cart (
     | // Defines the cart table if absent. Editing this statement does not update a table already installed.
  88 |  user_id BIGINT UNSIGNED NOT NULL,
     | // Stores account reference in column user_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  89 |  product_id BIGINT UNSIGNED NOT NULL,
     | // Stores product reference in column product_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  90 |  quantity INT NOT NULL,
     | // Stores quantity in column quantity with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
  91 |  -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  92 |  PRIMARY KEY(user_id,product_id),
     | // Defines which values identify a row; changing it changes identity and references.
  93 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  94 |  FOREIGN KEY (user_id) REFERENCES users(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  95 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  96 |  FOREIGN KEY (product_id) REFERENCES products(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
  97 |  -- Enforces this constraint even when data is written outside the app.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
  98 |  CHECK (quantity > 0)
     | // Rejects writes that fail the expression even when made outside the app.
  99 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 100 | -- Records operation keys so an HTTP retry returns the original checkout instead of buying twice.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 101 | CREATE TABLE IF NOT EXISTS checkouts (
     | // Defines the checkouts table if absent. Editing this statement does not update a table already installed.
 102 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
 103 |  buyer_id BIGINT UNSIGNED NOT NULL,
     | // Stores buyer account reference in column buyer_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 104 |  operation_key VARCHAR(80) NOT NULL,
     | // Stores retry identifier in column operation_key with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 105 |  -- Rejects duplicate values for this column combination.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 106 |  UNIQUE(buyer_id,operation_key),
     | // Prevents duplicate values for these columns; removing it permits duplicates.
 107 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 108 |  FOREIGN KEY (buyer_id) REFERENCES users(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 109 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 110 | -- Stores the buyer, trip, cost and fulfillment status for each order.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 111 | CREATE TABLE IF NOT EXISTS orders (
     | // Defines the orders table if absent. Editing this statement does not update a table already installed.
 112 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
 113 |  checkout_id BIGINT UNSIGNED NOT NULL,
     | // Stores checkout id in column checkout_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 114 |  buyer_id BIGINT UNSIGNED NOT NULL,
     | // Stores buyer account reference in column buyer_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 115 |  trip_id BIGINT UNSIGNED NOT NULL,
     | // Stores trip reference in column trip_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 116 |  total BIGINT NOT NULL,
     | // Stores order total in whole rupiah in column total with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 117 |  -- Restricts status values. Keep any new values aligned with PHP transitions and Flutter labels.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 118 |  status ENUM('paid','purchased','delivered','completed') NOT NULL DEFAULT 'paid',
     | // Stores stored lifecycle state in column status with the declared type. NOT NULL requires a value. New inserts use 'paid' when this field is omitted. Changing its type or constraints requires an existing-database migration.
 119 |  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     | // Stores creation timestamp in column created_at with the declared type. NOT NULL requires a value. New inserts use CURRENT_TIMESTAMP when this field is omitted. Changing its type or constraints requires an existing-database migration.
 120 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 121 |  FOREIGN KEY (checkout_id) REFERENCES checkouts(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 122 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 123 |  FOREIGN KEY (buyer_id) REFERENCES users(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 124 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 125 |  FOREIGN KEY (trip_id) REFERENCES trips(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 126 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 127 | -- Copies the purchased name, price and quantity at checkout.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 128 | CREATE TABLE IF NOT EXISTS order_items (
     | // Defines the order_items table if absent. Editing this statement does not update a table already installed.
 129 |  order_id BIGINT UNSIGNED NOT NULL,
     | // Stores order reference in column order_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 130 |  product_id BIGINT UNSIGNED NOT NULL,
     | // Stores product reference in column product_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 131 |  name VARCHAR(150) NOT NULL,
     | // Stores display name in column name with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 132 |  price BIGINT NOT NULL,
     | // Stores price in column price with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 133 |  quantity INT NOT NULL,
     | // Stores quantity in column quantity with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 134 |  -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 135 |  PRIMARY KEY(order_id,product_id),
     | // Defines which values identify a row; changing it changes identity and references.
 136 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 137 |  FOREIGN KEY (order_id) REFERENCES orders(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 138 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 139 |  FOREIGN KEY (product_id) REFERENCES products(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 140 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 141 | -- Stores balance changes and protects repeat operations with unique keys.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 142 | CREATE TABLE IF NOT EXISTS ledger (
     | // Defines the ledger table if absent. Editing this statement does not update a table already installed.
 143 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
 144 |  user_id BIGINT UNSIGNED NOT NULL,
     | // Stores account reference in column user_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 145 |  amount BIGINT NOT NULL,
     | // Stores signed rupiah ledger entry in column amount with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 146 |  description VARCHAR(200) NOT NULL,
     | // Stores description in column description with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 147 |  operation_key VARCHAR(100) NOT NULL,
     | // Stores retry identifier in column operation_key with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 148 |  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     | // Stores creation timestamp in column created_at with the declared type. NOT NULL requires a value. New inserts use CURRENT_TIMESTAMP when this field is omitted. Changing its type or constraints requires an existing-database migration.
 149 |  -- Rejects duplicate values for this column combination.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 150 |  UNIQUE(user_id,operation_key),
     | // Prevents duplicate values for these columns; removing it permits duplicates.
 151 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 152 |  FOREIGN KEY (user_id) REFERENCES users(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 153 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 154 | -- Stores trip locations, reported accuracy, photo and timestamps.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 155 | CREATE TABLE IF NOT EXISTS checkins (
     | // Defines the checkins table if absent. Editing this statement does not update a table already installed.
 156 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
 157 |  trip_id BIGINT UNSIGNED NOT NULL,
     | // Stores trip reference in column trip_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 158 |  latitude DECIMAL(10,7) NOT NULL,
     | // Continues the surrounding declaration or expression near trip_id BIGINT UNSIGNED NOT NULL,. This value or token is interpreted with the adjacent lines.
 159 |  longitude DECIMAL(10,7) NOT NULL,
     | // Continues the surrounding declaration or expression near latitude DECIMAL(10,7) NOT NULL,. This value or token is interpreted with the adjacent lines.
 160 |  accuracy DOUBLE NOT NULL,
     | // Stores accuracy in column accuracy with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 161 |  note VARCHAR(200) NOT NULL,
     | // Stores optional user-facing note in column note with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 162 |  photo VARCHAR(255) NOT NULL,
     | // Stores relative uploaded image path in column photo with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 163 |  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     | // Stores creation timestamp in column created_at with the declared type. NOT NULL requires a value. New inserts use CURRENT_TIMESTAMP when this field is omitted. Changing its type or constraints requires an existing-database migration.
 164 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 165 |  FOREIGN KEY (trip_id) REFERENCES trips(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 166 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 167 | -- Stores one favorite link per buyer and product.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 168 | CREATE TABLE IF NOT EXISTS favorites (
     | // Defines the favorites table if absent. Editing this statement does not update a table already installed.
 169 |  user_id BIGINT UNSIGNED NOT NULL,
     | // Stores account reference in column user_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 170 |  product_id BIGINT UNSIGNED NOT NULL,
     | // Stores product reference in column product_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 171 |  -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 172 |  PRIMARY KEY(user_id,product_id),
     | // Defines which values identify a row; changing it changes identity and references.
 173 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 174 |  FOREIGN KEY (user_id) REFERENCES users(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 175 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 176 |  FOREIGN KEY (product_id) REFERENCES products(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 177 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 178 | -- Stores completed-purchase feedback with a bounded rating.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 179 | CREATE TABLE IF NOT EXISTS reviews (
     | // Defines the reviews table if absent. Editing this statement does not update a table already installed.
 180 |  order_id BIGINT UNSIGNED PRIMARY KEY,
     | // Stores order reference in column order_id with the declared type. Changing its type or constraints requires an existing-database migration.
 181 |  rating INT NOT NULL,
     | // Stores number of review stars in column rating with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 182 |  comment VARCHAR(1000) NOT NULL,
     | // Stores comment in column comment with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 183 |  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     | // Stores creation timestamp in column created_at with the declared type. NOT NULL requires a value. New inserts use CURRENT_TIMESTAMP when this field is omitted. Changing its type or constraints requires an existing-database migration.
 184 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 185 |  FOREIGN KEY (order_id) REFERENCES orders(id),
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 186 |  -- Enforces this constraint even when data is written outside the app.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 187 |  CHECK (rating BETWEEN 1 AND 5)
     | // Rejects writes that fail the expression even when made outside the app.
 188 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
 189 | -- Stores per-user inbox messages and read status.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 190 | CREATE TABLE IF NOT EXISTS notifications (
     | // Defines the notifications table if absent. Editing this statement does not update a table already installed.
 191 |  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
     | // Stores primary identifier in column id with the declared type. Changing its type or constraints requires an existing-database migration.
 192 |  user_id BIGINT UNSIGNED NOT NULL,
     | // Stores account reference in column user_id with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 193 |  message VARCHAR(255) NOT NULL,
     | // Stores message in column message with the declared type. NOT NULL requires a value. Changing its type or constraints requires an existing-database migration.
 194 |  is_read BOOLEAN NOT NULL DEFAULT FALSE,
     | // Continues the surrounding declaration or expression near message VARCHAR(255) NOT NULL,. This value or token is interpreted with the adjacent lines.
 195 |  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     | // Stores creation timestamp in column created_at with the declared type. NOT NULL requires a value. New inserts use CURRENT_TIMESTAMP when this field is omitted. Changing its type or constraints requires an existing-database migration.
 196 |  -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
     | // Source comment or heading. It explains the nearby material; revising its wording does not change the executable statement.
 197 |  FOREIGN KEY (user_id) REFERENCES users(id)
     | // Requires the referenced row to exist; changing cascade behavior affects related records.
 198 | ) ENGINE=InnoDB;
     | // Uses InnoDB for transactions and foreign keys. Changing engines can remove those guarantees.
````
