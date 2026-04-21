-- ============================================================
-- CNTTSHOP Database Schema
-- MySQL 8.x
-- Generated: 2026-04-13
-- Project: websitethietbimangbmadver (CNTTSHOP)
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS contact_submissions;
DROP TABLE IF EXISTS admin_users;
DROP TABLE IF EXISTS static_pages;
DROP TABLE IF EXISTS banners;
DROP TABLE IF EXISTS blog_posts;
DROP TABLE IF EXISTS blog_categories;
DROP TABLE IF EXISTS rfq_request_products;
DROP TABLE IF EXISTS rfq_status_history;
DROP TABLE IF EXISTS rfq_requests;
DROP TABLE IF EXISTS product_images;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS brands;
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- 1. brands
-- ============================================================
CREATE TABLE `brands` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `logo_url` VARCHAR(500) NULL COMMENT 'Brand logo URL or path',
  `description` TEXT NULL,
  `website_url` VARCHAR(500) NULL,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_brands_slug` (`slug`),
  INDEX `idx_brands_active` (`is_active`, `deleted_at`),
  INDEX `idx_brands_deleted_at` (`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 2. categories (self-referencing hierarchy)
-- ============================================================
CREATE TABLE `categories` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` BIGINT UNSIGNED NULL DEFAULT NULL COMMENT 'Self-reference for hierarchy',
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_categories_slug` (`slug`),
  INDEX `idx_categories_parent_id` (`parent_id`),
  INDEX `idx_categories_deleted_at` (`deleted_at`),
  INDEX `idx_categories_active` (`is_active`, `deleted_at`),
  CONSTRAINT `fk_categories_parent` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 3. products (150K+ SKU, full-text search)
-- ============================================================
CREATE TABLE `products` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `brand_id` BIGINT UNSIGNED NOT NULL,
  `category_id` BIGINT UNSIGNED NOT NULL,
  `part_number` VARCHAR(100) NOT NULL COMMENT 'SKU / Part Number',
  `name` VARCHAR(500) NOT NULL,
  `slug` VARCHAR(500) NOT NULL,
  `description` TEXT NULL,
  `specifications` JSON NULL COMMENT 'Flexible specs: {key: value} pairs',
  `price_display` ENUM('contact', 'quote', 'published') NOT NULL DEFAULT 'contact' COMMENT 'contact=Gi Liên hệ, quote=yêu cầu báo giá',
  `stock_status` ENUM('in_stock', 'out_of_stock', 'discontinued') NOT NULL DEFAULT 'in_stock',
  `featured` TINYINT(1) NOT NULL DEFAULT 0,
  `sort_order` INT NOT NULL DEFAULT 0,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `meta_keywords` VARCHAR(500) NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_products_part_number` (`part_number`),
  UNIQUE KEY `uk_products_slug` (`slug`),
  INDEX `idx_products_brand_id` (`brand_id`),
  INDEX `idx_products_category_id` (`category_id`),
  INDEX `idx_products_deleted_at` (`deleted_at`),
  INDEX `idx_products_featured` (`featured`, `deleted_at`),
  INDEX `idx_products_search` (`name`(200), `part_number`(50), `description`(200)),
  FULLTEXT KEY `ft_products_search` (`name`, `part_number`, `description`),
  CONSTRAINT `fk_products_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 4. product_images (gallery with primary designation)
-- ============================================================
CREATE TABLE `product_images` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `image_url` VARCHAR(500) NOT NULL,
  `alt_text` VARCHAR(255) NULL,
  `is_primary` TINYINT(1) NOT NULL DEFAULT 0,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_product_images_product_id` (`product_id`),
  INDEX `idx_product_images_primary` (`product_id`, `is_primary`),
  CONSTRAINT `fk_product_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 5. rfq_requests (báo giá / yêu cầu báo giá)
-- ============================================================
CREATE TABLE `rfq_requests` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `request_number` VARCHAR(50) NOT NULL COMMENT 'Auto-generated: RFQ-YYYYMMDD-XXXX',
  `customer_name` VARCHAR(255) NOT NULL,
  `customer_email` VARCHAR(255) NOT NULL,
  `customer_phone` VARCHAR(50) NULL,
  `company_name` VARCHAR(255) NULL,
  `status` ENUM('submitted', 'pending_review', 'quoted', 'approved', 'rejected', 'expired', 'archived') NOT NULL DEFAULT 'submitted',
  `internal_notes` TEXT NULL,
  `assigned_to` BIGINT UNSIGNED NULL COMMENT 'Admin handling this RFQ',
  `total_estimated` DECIMAL(18,2) NULL COMMENT 'Estimated total in VND',
  `valid_until` DATE NULL COMMENT 'Quote validity date',
  `submitted_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_rfq_requests_number` (`request_number`),
  INDEX `idx_rfq_requests_status` (`status`, `deleted_at`),
  INDEX `idx_rfq_requests_created_at` (`submitted_at`),
  INDEX `idx_rfq_requests_customer_email` (`customer_email`),
  INDEX `idx_rfq_requests_assigned_to` (`assigned_to`),
  CONSTRAINT `fk_rfq_assigned` FOREIGN KEY (`assigned_to`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 6. rfq_status_history (audit trail for RFQ status transitions)
-- ============================================================
CREATE TABLE `rfq_status_history` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rfq_request_id` BIGINT UNSIGNED NOT NULL,
  `from_status` VARCHAR(50) NULL COMMENT 'NULL for initial submission',
  `to_status` VARCHAR(50) NOT NULL,
  `changed_by` BIGINT UNSIGNED NULL COMMENT 'Admin who made the change',
  `notes` TEXT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_rfq_status_history_request_id` (`rfq_request_id`),
  INDEX `idx_rfq_status_history_created_at` (`created_at`),
  CONSTRAINT `fk_rfq_status_history_request` FOREIGN KEY (`rfq_request_id`) REFERENCES `rfq_requests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfq_status_history_changed_by` FOREIGN KEY (`changed_by`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 7. rfq_request_products (junction: multi-product RFQ)
-- ============================================================
CREATE TABLE `rfq_request_products` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rfq_request_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NULL COMMENT 'NULL = free-text product entry',
  `product_name` VARCHAR(500) NULL COMMENT 'Used when product_id is NULL',
  `part_number` VARCHAR(100) NULL COMMENT 'Used when product_id is NULL',
  `quantity` INT NOT NULL DEFAULT 1,
  `unit_price` DECIMAL(18,2) NULL COMMENT 'Quoted unit price (NULL = pending)',
  `notes` TEXT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_rfq_request_products_request_id` (`rfq_request_id`),
  INDEX `idx_rfq_request_products_product_id` (`product_id`),
  CONSTRAINT `fk_rfq_request_products_request` FOREIGN KEY (`rfq_request_id`) REFERENCES `rfq_requests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfq_request_products_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 8. blog_categories
-- ============================================================
CREATE TABLE `blog_categories` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_blog_categories_slug` (`slug`),
  INDEX `idx_blog_categories_active` (`is_active`, `deleted_at`),
  INDEX `idx_blog_categories_deleted_at` (`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 9. blog_posts
-- ============================================================
CREATE TABLE `blog_posts` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `blog_category_id` BIGINT UNSIGNED NULL,
  `title` VARCHAR(500) NOT NULL,
  `slug` VARCHAR(500) NOT NULL,
  `excerpt` TEXT NULL,
  `content` LONGTEXT NOT NULL,
  `featured_image_url` VARCHAR(500) NULL,
  `author_name` VARCHAR(255) NOT NULL,
  `is_published` TINYINT(1) NOT NULL DEFAULT 0,
  `published_at` DATETIME NULL,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `meta_keywords` VARCHAR(500) NULL,
  `tags` VARCHAR(500) NULL COMMENT 'Comma-separated tags',
  `view_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_blog_posts_slug` (`slug`),
  INDEX `idx_blog_posts_category_id` (`blog_category_id`),
  INDEX `idx_blog_posts_published` (`is_published`, `deleted_at`),
  INDEX `idx_blog_posts_published_at` (`published_at`),
  INDEX `idx_blog_posts_deleted_at` (`deleted_at`),
  FULLTEXT KEY `ft_blog_posts_search` (`title`, `excerpt`, `content`),
  CONSTRAINT `fk_blog_posts_category` FOREIGN KEY (`blog_category_id`) REFERENCES `blog_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 10. banners (homepage carousel)
-- ============================================================
CREATE TABLE `banners` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `subtitle` VARCHAR(500) NULL,
  `image_url` VARCHAR(500) NOT NULL,
  `link_url` VARCHAR(500) NULL,
  `link_text` VARCHAR(100) NULL,
  `position` ENUM('hero', 'promo_top', 'promo_mid', 'promo_bottom') NOT NULL DEFAULT 'hero',
  `sort_order` INT NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `starts_at` DATETIME NULL COMMENT 'Show from this date',
  `ends_at` DATETIME NULL COMMENT 'Hide after this date',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_banners_active_position` (`is_active`, `position`, `starts_at`, `ends_at`),
  INDEX `idx_banners_sort_order` (`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 11. static_pages (policies, about, history — admin-editable)
-- ============================================================
CREATE TABLE `static_pages` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(500) NOT NULL,
  `slug` VARCHAR(255) NOT NULL COMMENT 'URL-safe identifier',
  `content` LONGTEXT NULL COMMENT 'Full HTML/markdown content',
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `is_published` TINYINT(1) NOT NULL DEFAULT 1,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_static_pages_slug` (`slug`),
  INDEX `idx_static_pages_published` (`is_published`, `deleted_at`),
  INDEX `idx_static_pages_deleted_at` (`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 12. admin_users (JWT-authenticated)
-- ============================================================
CREATE TABLE `admin_users` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL COMMENT 'bcrypt or argon2 hash',
  `role` ENUM('admin', 'editor', 'viewer') NOT NULL DEFAULT 'viewer',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `last_login_at` DATETIME NULL,
  `created_by` BIGINT UNSIGNED NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_admin_users_email` (`email`),
  INDEX `idx_admin_users_role_active` (`role`, `is_active`, `deleted_at`),
  INDEX `idx_admin_users_deleted_at` (`deleted_at`),
  CONSTRAINT `fk_admin_users_created_by` FOREIGN KEY (`created_by`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- 13. contact_submissions (lead capture)
-- ============================================================
CREATE TABLE `contact_submissions` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `phone` VARCHAR(50) NULL,
  `subject` VARCHAR(500) NULL,
  `message` TEXT NOT NULL,
  `status` ENUM('new', 'read', 'replied', 'archived') NOT NULL DEFAULT 'new',
  `assigned_to` BIGINT UNSIGNED NULL COMMENT 'Admin handling this submission',
  `admin_reply` TEXT NULL,
  `replied_at` DATETIME NULL,
  `source_page` VARCHAR(500) NULL COMMENT 'URL where form was submitted',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_contact_submissions_status` (`status`, `deleted_at`),
  INDEX `idx_contact_submissions_email` (`email`),
  INDEX `idx_contact_submissions_created_at` (`created_at`),
  INDEX `idx_contact_submissions_assigned_to` (`assigned_to`),
  CONSTRAINT `fk_contact_assigned` FOREIGN KEY (`assigned_to`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- SEED DATA
-- ============================================================

-- Categories (5 networking equipment categories)
INSERT INTO categories (name, slug, description, sort_order, is_active) VALUES
('Switch', 'switch', 'Managed and unmanaged network switches', 1, 1),
('Router', 'router', 'Enterprise and SMB routers', 2, 1),
('Firewall', 'firewall', 'Hardware and software firewalls', 3, 1),
('Wifi Access Point', 'wifi-access-point', 'Indoor and outdoor access points', 4, 1),
('Module & Transceiver', 'module-transceiver', 'SFP, QSFP, network modules', 5, 1);

-- Brands (3 sample)
INSERT INTO brands (name, slug, logo_url, description, website_url, is_active) VALUES
('Cisco', 'cisco', '/images/brands/cisco.png', 'Cisco Systems — global networking leader', 'https://www.cisco.com', 1),
('HPE Aruba', 'hpe-aruba', '/images/brands/hpe.png', 'Hewlett Packard Enterprise — Aruba networking solutions', 'https://www.arubanetworks.com', 1),
('Fortinet', 'fortinet', '/images/brands/fortinet.png', 'Fortinet — security-driven networking', 'https://www.fortinet.com', 1);

-- Admin user (super admin)
-- Password: admin123 — bcrypt hash (cost 10)
-- To generate: php -r "echo password_hash('admin123', PASSWORD_BCRYPT, ['cost' => 10]);"
INSERT INTO admin_users (name, email, password_hash, role, is_active, created_by) VALUES
('Admin', 'admin@cnttshop.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 1, NULL);
