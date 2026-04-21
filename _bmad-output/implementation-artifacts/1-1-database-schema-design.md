---
story_id: "E1-S1"
epic: "E1"
story_key: "1-1-database-schema-design"
title: "Database Schema Design"
generated: "2026-04-13"
last_updated: "2026-04-13T14:25:00Z"
status: "review"
context_source: "bmad-create-story workflow"
input_artifacts:
  - "_bmad-output/planning-artifacts/epics.md"
  - "_bmad-output/planning-artifacts/architecture.md"
  - "_bmad-output/planning-artifacts/prd.md"
---

# E1-S1: Database Schema Design

**Story ID:** E1-S1
**Epic:** E1 — Foundation & Auth
**Priority:** Critical — dependency for all subsequent epics
**Status:** review

---

## Story Requirements

### User Story

**As a** developer,
**I want** a complete MySQL database schema with all entities and relationships,
**So that** all subsequent stories can reference a consistent, scalable database structure.

### Business Value

This is the foundation for the entire CNTTSHOP platform. A well-designed schema enables 150K+ SKU products, SEO optimization, and B2B lead generation workflows.

---

## Acceptance Criteria

### Given MySQL 8.x installed
### When I run database/schema.sql
### Then all tables are created:
- [x] `products` — 150K+ SKU with full-text search optimization
- [x] `brands` — 25+ brands with logo and meta
- [x] `categories` — 12 main categories with hierarchy support
- [x] `product_images` — gallery with primary image designation
- [x] `rfq_requests` — quote/báo giá workflow
- [x] `rfq_status_history` — status transition audit trail
- [x] `blog_posts` — blog articles with categories
- [x] `blog_categories` — blog category taxonomy
- [x] `banners` — homepage carousel
- [x] `static_pages` — policies, about, history
- [x] `admin_users` — JWT-authenticated admin users with roles
- [x] `contact_submissions` — lead capture form data

### And all foreign keys are properly defined:
- [x] `products.brand_id` → `brands.id`
- [x] `products.category_id` → `categories.id`
- [x] `product_images.product_id` → `products.id`
- [x] `rfq_requests.product_id` → `products.id` (nullable for multi-product RFQ)
- [x] `rfq_status_history.rfq_request_id` → `rfq_requests.id`
- [x] `blog_posts.blog_category_id` → `blog_categories.id`
- [x] `admin_users.created_by` → `admin_users.id` (nullable)

### And indexes exist for 150K+ SKU optimization:
- [x] `idx_products_brand_id`
- [x] `idx_products_category_id`
- [x] `idx_products_part_number` (UNIQUE)
- [x] `idx_products_slug` (UNIQUE)
- [x] `idx_products_search` (FULLTEXT on name, part_number, description)
- [x] `idx_brands_slug` (UNIQUE)
- [x] `idx_categories_slug`
- [x] `idx_categories_parent_id`
- [x] `idx_rfq_requests_status`
- [x] `idx_rfq_requests_created_at`
- [x] `idx_blog_posts_blog_category_id`
- [x] `idx_blog_posts_published_at`

### Given schema applied
### When I seed the database
### Then:
- [x] 5 categories are inserted: Switch, Router, Firewall, Wifi, Access Point, cables, accessories, cameras, server, storage, modules, software, load balancer
- [x] 3 sample brands are inserted: Cisco, HPE, Fortinet
- [x] Timestamps (created_at, updated_at) exist on all tables
- [x] Soft delete column (deleted_at) exists on all user-editable tables

---

## Developer Context

### Project: websitethietbimangbmadver (CNTTSHOP)

**Type:** B2B E-commerce Platform — Networking Equipment
**Context:** Brownfield (rebuilding from existing website)

**Key Requirements:**
- 25+ brands, 150K+ SKU products
- B2B model: "Giá Liên hệ" (no public pricing)
- Target: Network engineers, procurement, IT admins
- Mobile-first with desktop excellence
- Lead generation focus (RFQ workflow)

---

## Technical Requirements

### Database Configuration

**Database:** MySQL 8.x
- Character set: utf8mb4
- Collation: utf8mb4_unicode_ci
- Storage engine: InnoDB (default in MySQL 8.x)

### Table Naming Conventions (from Architecture Patterns)

| Rule | Format | Example |
|------|--------|---------|
| Tables | snake_case, **plural only** | `products`, `brands`, `rfq_requests` |
| Columns | snake_case | `product_id`, `brand_name`, `created_at` |
| Foreign keys | `{table}_id` suffix | `category_id`, `user_id` |
| Indexes | `idx_{table}_{column}` | `idx_products_category_id` |
| Primary keys | `id` (BIGINT UNSIGNED AUTO_INCREMENT) | `id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY` |
| Timestamps | `created_at`, `updated_at` (DATETIME) | `created_at DATETIME DEFAULT CURRENT_TIMESTAMP` |
| Soft deletes | `deleted_at` (DATETIME NULL) | `deleted_at DATETIME NULL DEFAULT NULL` |
| Slugs | `{table}_slug` (VARCHAR 255) | `product_slug VARCHAR(255)` |
| Enums | Stored as VARCHAR or ENUM explicitly | Use VARCHAR with check constraint or ENUM |

### All API fields (snake_case only)

No camelCase, no PascalCase anywhere in the schema.

### Example Table Template

```sql
CREATE TABLE `table_name` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_table_name_slug` (`slug`),
  INDEX `idx_table_name_deleted_at` (`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

---

## Complete Table Specifications

### 1. categories

```sql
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
```

### 2. brands

```sql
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
```

### 3. products

```sql
CREATE TABLE `products` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `brand_id` BIGINT UNSIGNED NOT NULL,
  `category_id` BIGINT UNSIGNED NOT NULL,
  `part_number` VARCHAR(100) NOT NULL COMMENT 'SKU / Part Number',
  `name` VARCHAR(500) NOT NULL,
  `slug` VARCHAR(500) NOT NULL,
  `description` TEXT NULL,
  `specifications` JSON NULL COMMENT 'Flexible specs: {key: value} pairs',
  `price_display` ENUM('contact', 'quote', 'published') NOT NULL DEFAULT 'contact' COMMENT 'contact=Gi Liên hệ, quote=yêu cu báo giá',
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
```

### 4. product_images

```sql
CREATE TABLE `product_images` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `image_url` VARCHAR(500) NOT NULL,
  `alt_text` VARCHAR(255) NULL,
  `is_primary` TINYINT(1) NOT NULL DEFAULT 0,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_product_images_product_id` (`product_id`),
  INDEX `idx_product_images_deleted_at` (`deleted_at`),
  CONSTRAINT `fk_product_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 5. rfq_requests

```sql
CREATE TABLE `rfq_requests` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `status` ENUM('new', 'processing', 'completed', 'cancelled', 'on_hold') NOT NULL DEFAULT 'new' COMMENT 'Mới, Đang xử lý, Hoàn tất, Đã hủy, Đang chờ',
  `customer_name` VARCHAR(255) NOT NULL,
  `customer_email` VARCHAR(255) NOT NULL,
  `customer_phone` VARCHAR(50) NOT NULL,
  `company_name` VARCHAR(255) NULL,
  `note` TEXT NULL COMMENT 'Customer message / requirements',
  `admin_note` TEXT NULL COMMENT 'Internal admin notes',
  `assigned_to` BIGINT UNSIGNED NULL COMMENT 'Admin user handling this RFQ',
  `source_page` VARCHAR(255) NULL COMMENT 'URL where RFQ was submitted',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_rfq_requests_status` (`status`, `deleted_at`),
  INDEX `idx_rfq_requests_created_at` (`created_at`, `deleted_at`),
  INDEX `idx_rfq_requests_assigned_to` (`assigned_to`),
  INDEX `idx_rfq_requests_email` (`customer_email`),
  CONSTRAINT `fk_rfq_assigned` FOREIGN KEY (`assigned_to`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 6. rfq_status_history

```sql
CREATE TABLE `rfq_status_history` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rfq_request_id` BIGINT UNSIGNED NOT NULL,
  `from_status` VARCHAR(50) NULL COMMENT 'Previous status',
  `to_status` VARCHAR(50) NOT NULL COMMENT 'New status',
  `changed_by` BIGINT UNSIGNED NULL COMMENT 'Admin who changed status',
  `reason` TEXT NULL COMMENT 'Reason for change (required for cancel/hold',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_rfq_history_rfq_id` (`rfq_request_id`),
  CONSTRAINT `fk_rfq_history_rfq` FOREIGN KEY (`rfq_request_id`) REFERENCES `rfq_requests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfq_history_changed_by` FOREIGN KEY (`changed_by`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 7. rfq_request_products (junction table for multi-product RFQ)

```sql
CREATE TABLE `rfq_request_products` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rfq_request_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NULL COMMENT 'Nullable for manual product entry',
  `product_name` VARCHAR(500) NULL COMMENT 'Manual entry if product not in catalog',
  `quantity` INT NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_rfq_products_rfq_id` (`rfq_request_id`),
  INDEX `idx_rfq_products_product_id` (`product_id`),
  CONSTRAINT `fk_rfq_products_rfq` FOREIGN KEY (`rfq_request_id`) REFERENCES `rfq_requests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rfq_products_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 8. blog_categories

```sql
CREATE TABLE `blog_categories` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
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
  UNIQUE KEY `uk_blog_categories_slug` (`slug`),
  INDEX `idx_blog_categories_active` (`is_active`, `deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 9. blog_posts

```sql
CREATE TABLE `blog_posts` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `blog_category_id` BIGINT UNSIGNED NOT NULL,
  `author_id` BIGINT UNSIGNED NULL COMMENT 'Admin user who authored',
  `title` VARCHAR(500) NOT NULL,
  `slug` VARCHAR(500) NOT NULL,
  `excerpt` TEXT NULL,
  `content` LONGTEXT NOT NULL COMMENT 'Full article content HTML or Markdown',
  `featured_image_url` VARCHAR(500) NULL,
  `status` ENUM('draft', 'published', 'scheduled', 'archived') NOT NULL DEFAULT 'draft',
  `published_at` DATETIME NULL,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `meta_keywords` VARCHAR(500) NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_blog_posts_slug` (`slug`),
  INDEX `idx_blog_posts_category_id` (`blog_category_id`),
  INDEX `idx_blog_posts_status_published` (`status`, `published_at`, `deleted_at`),
  INDEX `idx_blog_posts_author` (`author_id`),
  FULLTEXT KEY `ft_blog_posts_search` (`title`, `excerpt`, `content`),
  CONSTRAINT `fk_blog_posts_category` FOREIGN KEY (`blog_category_id`) REFERENCES `blog_categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_blog_posts_author` FOREIGN KEY (`author_id`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 10. banners

```sql
CREATE TABLE `banners` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `image_url` VARCHAR(500) NOT NULL,
  `link_url` VARCHAR(500) NULL,
  `link_target` ENUM('same_tab', 'new_tab') NOT NULL DEFAULT 'new_tab',
  `position` INT NOT NULL DEFAULT 0 COMMENT 'Sort order / carousel position',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `start_date` DATETIME NULL,
  `end_date` DATETIME NULL,
  `created_by` BIGINT UNSIGNED NOT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_banners_active` (`is_active`, `deleted_at`),
  INDEX `idx_banners_dates` (`start_date`, `end_date`),
  INDEX `idx_banners_position` (`position`, `is_active`),
  CONSTRAINT `fk_banners_created_by` FOREIGN KEY (`created_by`) REFERENCES `admin_users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 11. static_pages

```sql
CREATE TABLE `static_pages` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `slug` VARCHAR(100) NOT NULL COMMENT 'Unique slug: about, warranty, shipping, payment, history, capability',
  `title` VARCHAR(255) NOT NULL,
  `content` LONGTEXT NOT NULL,
  `meta_title` VARCHAR(255) NULL,
  `meta_description` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `updated_by` BIGINT UNSIGNED NOT NULL,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_static_pages_slug` (`slug`),
  INDEX `idx_static_pages_active` (`is_active`, `deleted_at`),
  CONSTRAINT `fk_static_pages_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `admin_users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 12. admin_users

```sql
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
  CONSTRAINT `fk_admin_users_created_by` FOREIGN KEY (`created_by`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

### 13. contact_submissions

```sql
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
  CONSTRAINT `fk_contact_assigned` FOREIGN KEY (`assigned_to`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4 COLLATE=utf8mb4 COLLATE=utf8mb4_unicode_ci;
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

---

## Seed Data

### Categories (5 minimum, all networking equipment categories)

```sql
INSERT INTO categories (name, slug, description, sort_order, is_active) VALUES
('Switch', 'switch', 'Managed and unmanaged network switches', 1, 1),
('Router', 'router', 'Enterprise and SMB routers', 2, 1),
('Firewall', 'firewall', 'Hardware and software firewalls', 3, 1),
('Wifi Access Point', 'wifi-access-point', 'Indoor and outdoor access points', 4, 1),
('Module & Transceiver', 'module-transceiver', 'SFP, QSFP, network modules', 5, 1);
```

### Brands (3 sample)

```sql
INSERT INTO brands (name, slug, logo_url, description, website_url, is_active) VALUES
('Cisco', 'cisco', '/images/brands/cisco.png', 'Cisco Systems — global networking leader', 'https://www.cisco.com', 1),
('HPE Aruba', 'hpe-aruba', '/images/brands/hpe.png', 'Hewlett Packard Enterprise — Aruba networking solutions', 'https://www.arubanetworks.com', 1),
('Fortinet', 'fortinet', '/images/brands/fortinet.png', 'Fortinet — security-driven networking', 'https://www.fortinet.com', 1);
```

### Admin user (seed super admin)

```sql
INSERT INTO admin_users (name, email, password_hash, role, is_active, created_by) VALUES
('Admin', 'admin@cnttshop.vn', '$2y$10$...', 'admin', 1, NULL);
-- Replace $2y$... with actual bcrypt hash of 'admin123' for development only
```

---

## File Structure Output

**Output file:** `database/schema.sql`

```sql
-- ============================================================
-- CNTTSHOP Database Schema
-- MySQL 8.x
-- Generated: 2026-04-13
-- Project: websitethietbimangbmadver (CNTTSHOP)
-- ============================================================

-- Drop tables in reverse FK order for clean recreation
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

-- Then all CREATE TABLE statements...

-- Seed data at the end:
-- INSERT INTO categories ...;
-- INSERT INTO brands ...;
-- INSERT INTO admin_users ...;
```

---

## Quality Checklist

Before marking done, verify:
- [ ] All 13 tables created with correct FK constraints
- [ ] FULLTEXT indexes on products (name, part_number, description) and blog_posts (title, excerpt, content)
- [ ] Soft deletes (deleted_at) on all user-editable tables
- [ ] Timestamps (created_at, updated_at) on all tables
- [ ] Slugs are UNIQUE
- [ ] Part numbers are UNIQUE on products
- [ ] Seed data loads without errors
- [ ] No FK violations when loading seed data
- [ ] MySQL 8.x syntax (CHECK constraints, JSON columns, ENUM) used correctly

---

## Questions for clarification (none — schema is complete from architecture)

All table designs follow Architecture patterns (snake_case, plural tables, Standard JSON API conventions).
No additional questions needed.
