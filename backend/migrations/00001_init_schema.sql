-- +goose Up
-- Skema awal Ruang Serasi, mengikuti model data di PRD.md §7.
-- Semua nominal uang disimpan dalam Rupiah utuh (BIGINT, tanpa desimal).

CREATE TABLE admins (
    id            BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(191) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_admins_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------- katalog
CREATE TABLE categories (
    id         BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    slug       VARCHAR(120) NOT NULL,
    sort_order INT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_categories_slug (slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- "Model" baju di PRD. Dinamai products agar tidak rancu dengan istilah model data.
CREATE TABLE products (
    id            BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id   BIGINT UNSIGNED NOT NULL,
    name          VARCHAR(150) NOT NULL,
    slug          VARCHAR(170) NOT NULL,
    description   TEXT NULL,
    price_package BIGINT UNSIGNED NULL COMMENT 'Harga sewa per paket',
    package_days  SMALLINT UNSIGNED NULL COMMENT 'Lama sewa dalam satu paket',
    price_daily   BIGINT UNSIGNED NULL COMMENT 'Harga sewa per hari',
    is_visible    BOOLEAN NOT NULL DEFAULT TRUE COMMENT 'FALSE = disembunyikan dari katalog',
    created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_products_slug (slug),
    KEY idx_products_category (category_id, is_visible),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE product_photos (
    id         BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT UNSIGNED NOT NULL,
    path       VARCHAR(255) NOT NULL,
    sort_order INT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY idx_product_photos_product (product_id, sort_order),
    CONSTRAINT fk_product_photos_product FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Unit fisik per ukuran. Ketersediaan per tanggal dihitung per unit.
CREATE TABLE units (
    id            BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    product_id    BIGINT UNSIGNED NOT NULL,
    code          VARCHAR(50) NOT NULL,
    size          VARCHAR(20) NOT NULL COMMENT 'S, M, L, XL, custom',
    status        ENUM('available','rented','laundry','inactive') NOT NULL DEFAULT 'available',
    laundry_until DATE NULL,
    created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_units_code (code),
    KEY idx_units_product (product_id, status),
    CONSTRAINT fk_units_product FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------- order
CREATE TABLE customers (
    id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(150) NOT NULL,
    social_media VARCHAR(150) NULL,
    whatsapp     VARCHAR(20) NOT NULL COMMENT 'Format 628xxxxxxxxxx',
    created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_customers_whatsapp (whatsapp)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE orders (
    id             BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_no       VARCHAR(30) NOT NULL,
    customer_id    BIGINT UNSIGNED NOT NULL,
    event_location VARCHAR(255) NULL,
    event_at       DATETIME NULL,
    pickup_date    DATE NOT NULL,
    return_date    DATE NOT NULL,
    subtotal       BIGINT UNSIGNED NOT NULL DEFAULT 0,
    total          BIGINT UNSIGNED NOT NULL DEFAULT 0,
    status         ENUM('new','awaiting_payment','dp_paid','paid','picked_up','returned','completed','cancelled')
                   NOT NULL DEFAULT 'new',
    source         ENUM('web','admin') NOT NULL DEFAULT 'web',
    notes          TEXT NULL,
    expires_at     DATETIME NULL COMMENT 'Batas bayar sebelum tanggal dilepas',
    created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_orders_order_no (order_no),
    KEY idx_orders_status (status),
    KEY idx_orders_pickup (pickup_date),
    KEY idx_orders_return (return_date),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (id),
    CONSTRAINT chk_orders_dates CHECK (return_date >= pickup_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE order_items (
    id         BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id   BIGINT UNSIGNED NOT NULL,
    product_id BIGINT UNSIGNED NOT NULL,
    unit_id    BIGINT UNSIGNED NOT NULL,
    price      BIGINT UNSIGNED NOT NULL,
    KEY idx_order_items_order (order_id),
    KEY idx_order_items_unit (unit_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (id),
    CONSTRAINT fk_order_items_unit FOREIGN KEY (unit_id) REFERENCES units (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE payments (
    id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id    BIGINT UNSIGNED NOT NULL,
    type        ENUM('dp','full','settlement') NOT NULL,
    method      ENUM('manual','va','qris') NOT NULL DEFAULT 'manual',
    amount      BIGINT UNSIGNED NOT NULL,
    proof_path  VARCHAR(255) NULL,
    status      ENUM('pending','paid','failed','expired') NOT NULL DEFAULT 'pending',
    gateway_ref VARCHAR(100) NULL,
    paid_at     DATETIME NULL,
    created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_payments_order (order_id),
    KEY idx_payments_paid_at (status, paid_at),
    UNIQUE KEY uq_payments_gateway_ref (gateway_ref),
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------- serah terima
CREATE TABLE handovers (
    id         BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id   BIGINT UNSIGNED NOT NULL,
    type       ENUM('pickup','return') NOT NULL,
    notes      TEXT NULL,
    penalty    BIGINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Denda keterlambatan/kerusakan',
    admin_id   BIGINT UNSIGNED NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_handovers_order_type (order_id, type),
    CONSTRAINT fk_handovers_order FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE,
    CONSTRAINT fk_handovers_admin FOREIGN KEY (admin_id) REFERENCES admins (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE handover_photos (
    id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    handover_id BIGINT UNSIGNED NOT NULL,
    path        VARCHAR(255) NOT NULL,
    created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY idx_handover_photos_handover (handover_id),
    CONSTRAINT fk_handover_photos_handover FOREIGN KEY (handover_id) REFERENCES handovers (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------- pengeluaran
CREATE TABLE expense_categories (
    id         BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_expense_categories_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE expenses (
    id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id  BIGINT UNSIGNED NOT NULL,
    spent_on     DATE NOT NULL,
    description  VARCHAR(255) NOT NULL,
    amount       BIGINT UNSIGNED NOT NULL,
    receipt_path VARCHAR(255) NULL,
    created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_expenses_spent_on (spent_on),
    CONSTRAINT fk_expenses_category FOREIGN KEY (category_id) REFERENCES expense_categories (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------- pengaturan & WA
CREATE TABLE settings (
    `key`      VARCHAR(100) NOT NULL PRIMARY KEY,
    value      TEXT NOT NULL,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE message_templates (
    code       VARCHAR(50) NOT NULL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    recipient  ENUM('customer','admin') NOT NULL,
    body       TEXT NOT NULL,
    is_active  BOOLEAN NOT NULL DEFAULT TRUE,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE notification_logs (
    id            BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id      BIGINT UNSIGNED NULL,
    template_code VARCHAR(50) NOT NULL,
    recipient     VARCHAR(20) NOT NULL,
    status        ENUM('queued','sent','failed') NOT NULL DEFAULT 'queued',
    error         TEXT NULL,
    created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY idx_notification_logs_order (order_id),
    CONSTRAINT fk_notification_logs_order FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- +goose Down
DROP TABLE IF EXISTS notification_logs;
DROP TABLE IF EXISTS message_templates;
DROP TABLE IF EXISTS settings;
DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS expense_categories;
DROP TABLE IF EXISTS handover_photos;
DROP TABLE IF EXISTS handovers;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS units;
DROP TABLE IF EXISTS product_photos;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS admins;
