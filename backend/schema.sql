-- Import into the existing student database. All money values use whole rupiah.
SET NAMES utf8mb4;
-- Stores accounts, password hashes and integer rupiah balances. Existing tables need migrations for column changes.
CREATE TABLE IF NOT EXISTS users (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 balance BIGINT NOT NULL DEFAULT 0,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 -- Enforces this constraint even when data is written outside the app.
 CHECK (balance >= 0)
) ENGINE=InnoDB;
-- Stores token digests with expiry; the raw bearer token lives on the client.
CREATE TABLE IF NOT EXISTS sessions (
 token_hash CHAR(64) PRIMARY KEY,
 user_id BIGINT UNSIGNED NOT NULL,
 expires_at DATETIME NOT NULL,
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;
-- Stores the available product categories and their display names.
CREATE TABLE IF NOT EXISTS categories (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;
INSERT IGNORE INTO categories (id,name) VALUES
 (1,'Kuliner'),(2,'Oleh-oleh'),(3,'Fashion'),(4,'Kecantikan'),(5,'Elektronik'),(6,'Hobi');
-- Stores each seller's destination, schedule and shopping status.
CREATE TABLE IF NOT EXISTS trips (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 owner_id BIGINT UNSIGNED NOT NULL,
 name VARCHAR(150) NOT NULL,
 destination VARCHAR(150) NOT NULL,
 departure DATE NOT NULL,
 return_date DATE NOT NULL,
 -- Restricts status values. Keep any new values aligned with PHP transitions and Flutter labels.
 status ENUM('open','live','finished') NOT NULL DEFAULT 'open',
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (owner_id) REFERENCES users(id),
 -- Enforces this constraint even when data is written outside the app.
 CHECK (return_date >= departure)
) ENGINE=InnoDB;
-- Stores buyer requests and the seller's approval status for each trip.
CREATE TABLE IF NOT EXISTS requests (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 trip_id BIGINT UNSIGNED NOT NULL,
 buyer_id BIGINT UNSIGNED NOT NULL,
 name VARCHAR(150) NOT NULL,
 description TEXT NOT NULL,
 -- Restricts status values. Keep any new values aligned with PHP transitions and Flutter labels.
 status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (trip_id) REFERENCES trips(id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (buyer_id) REFERENCES users(id)
) ENGINE=InnoDB;
-- Stores stock and the current price. Previous orders use separate snapshots.
CREATE TABLE IF NOT EXISTS products (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 trip_id BIGINT UNSIGNED NOT NULL,
 source_request_id BIGINT UNSIGNED NULL UNIQUE,
 name VARCHAR(150) NOT NULL,
 description TEXT NOT NULL,
 price BIGINT NOT NULL,
 stock INT NOT NULL,
 photo VARCHAR(255) NOT NULL DEFAULT '',
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (trip_id) REFERENCES trips(id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (source_request_id) REFERENCES requests(id),
 -- Enforces this constraint even when data is written outside the app.
 CHECK (price > 0), CHECK (stock >= 0)
) ENGINE=InnoDB;
-- Links products and categories without duplicating product data.
CREATE TABLE IF NOT EXISTS product_categories (
 product_id BIGINT UNSIGNED NOT NULL,
 category_id INT UNSIGNED NOT NULL,
 -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
 PRIMARY KEY(product_id,category_id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (category_id) REFERENCES categories(id)
) ENGINE=InnoDB;
-- Stores current desired quantities per buyer and product before checkout.
CREATE TABLE IF NOT EXISTS cart (
 user_id BIGINT UNSIGNED NOT NULL,
 product_id BIGINT UNSIGNED NOT NULL,
 quantity INT NOT NULL,
 -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
 PRIMARY KEY(user_id,product_id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (user_id) REFERENCES users(id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (product_id) REFERENCES products(id),
 -- Enforces this constraint even when data is written outside the app.
 CHECK (quantity > 0)
) ENGINE=InnoDB;
-- Records operation keys so an HTTP retry returns the original checkout instead of buying twice.
CREATE TABLE IF NOT EXISTS checkouts (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 buyer_id BIGINT UNSIGNED NOT NULL,
 operation_key VARCHAR(80) NOT NULL,
 -- Rejects duplicate values for this column combination.
 UNIQUE(buyer_id,operation_key),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (buyer_id) REFERENCES users(id)
) ENGINE=InnoDB;
-- Stores the buyer, trip, cost and fulfillment status for each order.
CREATE TABLE IF NOT EXISTS orders (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 checkout_id BIGINT UNSIGNED NOT NULL,
 buyer_id BIGINT UNSIGNED NOT NULL,
 trip_id BIGINT UNSIGNED NOT NULL,
 total BIGINT NOT NULL,
 -- Restricts status values. Keep any new values aligned with PHP transitions and Flutter labels.
 status ENUM('paid','purchased','delivered','completed') NOT NULL DEFAULT 'paid',
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (checkout_id) REFERENCES checkouts(id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (buyer_id) REFERENCES users(id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (trip_id) REFERENCES trips(id)
) ENGINE=InnoDB;
-- Copies the purchased name, price and quantity at checkout.
CREATE TABLE IF NOT EXISTS order_items (
 order_id BIGINT UNSIGNED NOT NULL,
 product_id BIGINT UNSIGNED NOT NULL,
 name VARCHAR(150) NOT NULL,
 price BIGINT NOT NULL,
 quantity INT NOT NULL,
 -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
 PRIMARY KEY(order_id,product_id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (order_id) REFERENCES orders(id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB;
-- Stores balance changes and protects repeat operations with unique keys.
CREATE TABLE IF NOT EXISTS ledger (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id BIGINT UNSIGNED NOT NULL,
 amount BIGINT NOT NULL,
 description VARCHAR(200) NOT NULL,
 operation_key VARCHAR(100) NOT NULL,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 -- Rejects duplicate values for this column combination.
 UNIQUE(user_id,operation_key),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;
-- Stores trip locations, reported accuracy, photo and timestamps.
CREATE TABLE IF NOT EXISTS checkins (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 trip_id BIGINT UNSIGNED NOT NULL,
 latitude DECIMAL(10,7) NOT NULL,
 longitude DECIMAL(10,7) NOT NULL,
 accuracy DOUBLE NOT NULL,
 note VARCHAR(200) NOT NULL,
 photo VARCHAR(255) NOT NULL,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (trip_id) REFERENCES trips(id)
) ENGINE=InnoDB;
-- Stores one favorite link per buyer and product.
CREATE TABLE IF NOT EXISTS favorites (
 user_id BIGINT UNSIGNED NOT NULL,
 product_id BIGINT UNSIGNED NOT NULL,
 -- Defines row identity. Changing its columns changes which rows the database considers duplicates.
 PRIMARY KEY(user_id,product_id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (user_id) REFERENCES users(id),
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB;
-- Stores completed-purchase feedback with a bounded rating.
CREATE TABLE IF NOT EXISTS reviews (
 order_id BIGINT UNSIGNED PRIMARY KEY,
 rating INT NOT NULL,
 comment VARCHAR(1000) NOT NULL,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (order_id) REFERENCES orders(id),
 -- Enforces this constraint even when data is written outside the app.
 CHECK (rating BETWEEN 1 AND 5)
) ENGINE=InnoDB;
-- Stores per-user inbox messages and read status.
CREATE TABLE IF NOT EXISTS notifications (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id BIGINT UNSIGNED NOT NULL,
 message VARCHAR(255) NOT NULL,
 is_read BOOLEAN NOT NULL DEFAULT FALSE,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 -- Requires the referenced row to exist. Changing delete behavior changes what happens to related data.
 FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;
