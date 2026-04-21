-----
stepsCompleted: ["step-01-validate-prerequisites.md", "step-02-design-epics.md", "step-03-create-stories.md"]
inputDocuments:
  - "_bmad-output/planning-artifacts/prd.md"
  - "_bmad-output/planning-artifacts/architecture.md"
  - "_bmad-output/planning-artifacts/ux-design-specification.md"
workflowType: 'epics-and-stories'
project_name: 'websitethietbimangbmadver'
date: '2026-04-12'
last_restructured: '2026-04-13'
restructuring_note: 'Restructured by user type: SYSTEM (infrastructure) | USER (public UI) | ADMIN (admin UI) | SHARED (responsive/a11y)'
---

---

# websitethietbimangbmadver - CNTTSHOP - Epic Breakdown (Restructured)

## Overview

This document provides the complete epic and story breakdown for websitethietbimangbmadver - CNTTSHOP.
**Restructured by user type** to enable story-by-story screen generation workflow.

## Epic Organization by User Type

### SYSTEM (Hạ tầng - Infrastructure)
Phục vụ backend và system-level functionality. Làm trước hoặc song song với USER.

### USER (Người dùng - Public UI)
Giao diện công khai cho khách hàng. Mỗi story = 1 màn hình.

### ADMIN (Quản trị - Admin UI)
Giao diện backend cho admin. Mỗi story = 1 màn hình.

### SHARED (Dùng chung)
Làm sau cùng khi USER + ADMIN hoàn thành.

---

## Epic List by User Type

### SYSTEM (E1 - E3)

---

### E1: Database & Schema

**User Type:** SYSTEM  
**User Outcome:** Database schema ready, all entities and relationships defined

**Stories:** 1

#### E1-S1: Database Schema Design

**Story ID:** E1-S1  
**User Type:** SYSTEM  
**Priority:** Critical - dependency for all other epics

**Acceptance Criteria:**
- [ ] MySQL 8.x with utf8mb4 collation
- [ ] Tables: products, brands, categories, product_images, rfq_requests, rfq_status_history, blog_posts, blog_categories, banners, static_pages, admin_users, contact_submissions
- [ ] FK relationships properly defined
- [ ] Indexes for 150K+ SKU optimization
- [ ] Timestamps (created_at, updated_at) on all tables
- [ ] Soft delete column (deleted_at) on all user-editable tables
- [ ] Seed data: 5 categories, 3 brands

**Technical Notes:**
- Table names: snake_case, plural
- MySQL 8.x, utf8mb4_unicode_ci collation

---

### E2: VPS Setup & Infrastructure

**User Type:** SYSTEM  
**User Outcome:** Production-ready server environment configured

**Stories:** 1

#### E2-S1: VPS Setup + Infrastructure

**Story ID:** E2-S1  
**User Type:** SYSTEM  
**Priority:** Critical

**Acceptance Criteria:**
- [ ] VPS Ubuntu 22.04 LTS provisioned
- [ ] Nginx + PHP 8.x + PHP-FPM installed and configured
- [ ] MySQL 8.x installed and configured
- [ ] docker-compose.yml for dev environment
- [ ] nginx.conf configured for PHP-FPM
- [ ] SSL/HTTPS enabled
- [ ] Database cnttshop created + schema.sql applied

---

### E3: JWT Authentication & Authorization

**User Type:** SYSTEM  
**User Outcome:** Secure authentication with role-based access control

**Stories:** 1

#### E3-S1: JWT Authentication System

**Story ID:** E3-S1  
**User Type:** SYSTEM  
**Priority:** Critical

**Acceptance Criteria:**
- [ ] Admin login at /admin/login.html
- [ ] JWT access token (1h) + refresh token (7d) with httpOnly cookie
- [ ] Token payload: { sub: user_id, role: admin/editor/viewer }
- [ ] Auth middleware on protected routes
- [ ] Logout clears httpOnly cookie
- [ ] Role-based access: admin (full), editor (CRUD), viewer (read)

---

### USER (E4 - E8)

---

### E4: Product Discovery

**User Type:** USER  
**User Outcome:** User tìm, duyệt, xem chi tiết sản phẩm

**Stories:** 4

#### E4-S1: Mega Menu Navigation

**Story ID:** E4-S1  
**User Type:** USER  
**Priority:** High

**Acceptance Criteria:**
- [ ] Mega menu on hover showing all categories + brands
- [ ] SEO-friendly URLs: /danh-muc/{category-slug}, /hang/{brand-slug}
- [ ] Mobile: full-screen hamburger menu with accordion categories

---

#### E4-S2: Product Listing + Pagination

**Story ID:** E4-S2  
**User Type:** USER  
**Priority:** High

**Acceptance Criteria:**
- [ ] 20 products per page with pagination
- [ ] Filter by brand and/or category
- [ ] Filter persists on pagination
- [ ] Infinite scroll or "Load More" option
- [ ] Empty state message when no results

---

#### E4-S3: Smart Search

**Story ID:** E4-S3  
**User Type:** USER  
**Priority:** 🔴 Critical - #1 UX Priority

**Acceptance Criteria:**
- [ ] Search-as-you-type with ≥2 characters
- [ ] Fuzzy matching for typos (1-2 character error)
- [ ] Search response <500ms
- [ ] "Did you mean?" suggestion for significant corrections
- [ ] Search term highlighted in results
- [ ] Mobile: keyboard auto-focus in search modal

---

#### E4-S4: Product Detail Page

**Story ID:** E4-S4  
**User Type:** USER  
**Priority:** High

**Acceptance Criteria:**
- [ ] Full specs: Part Number, Brand, Category, images gallery
- [ ] Technical specifications table
- [ ] Image lightbox on click
- [ ] Price display: "Giá: Liên hệ" with CTA
- [ ] Hotline click-to-call button prominent
- [ ] Breadcrumb: Home > {Category} > {Brand} > {Product}

---

### E5: Brand & Category Pages

**User Type:** USER  
**User Outcome:** User duyệt sản phẩm theo brand hoặc category

**Stories:** 1

#### E5-S1: Brand & Category Pages

**Story ID:** E5-S1  
**User Type:** USER  
**Priority:** Medium

**Acceptance Criteria:**
- [ ] Brand page: /hang/{brand-slug} with logo, description, products
- [ ] Category page: /danh-muc/{category-slug} with sub-category filter
- [ ] Pagination respects filters

---

### E6: Blog & Content

**User Type:** USER  
**User Outcome:** User đọc blog theo danh mục

**Stories:** 1

#### E6-S1: Blog Listing & Article Detail

**Story ID:** E6-S1  
**User Type:** USER  
**Priority:** Medium

**Acceptance Criteria:**
- [ ] Blog listing at /blog.html with category organization
- [ ] Article cards: featured image, title, excerpt, date, category
- [ ] Article detail: /blog/{slug} with full content
- [ ] SEO meta tags and Article schema structured data
- [ ] Related articles sidebar

---

### E7: Contact & Lead Generation

**User Type:** USER  
**User Outcome:** User liên hệ tư vấn qua form và hotline

**Stories:** 2

#### E7-S1: Contact Form & Company Info

**Story ID:** E7-S1  
**User Type:** USER  
**Priority:** High

**Acceptance Criteria:**
- [ ] Contact form: Name, Email, Phone, Message
- [ ] Company info: Address, Phone, Email, Map
- [ ] Success message: "Cảm ơn bạn đã liên hệ. Chúng tôi sẽ phản hồi trong 24h"
- [ ] Client-side validation with inline error messages

---

#### E7-S2: Click-to-Call Hotline

**Story ID:** E7-S2  
**User Type:** USER  
**Priority:** High

**Acceptance Criteria:**
- [ ] Prominent "Call Now" button in header and footer on mobile
- [ ] Hotlines grouped by specialty: Switch, Firewall, Wifi
- [ ] Product detail page: "Gọi tư vấn" calls relevant department

---

### E8: Static Pages & Policies

**User Type:** USER  
**User Outcome:** User xem policies, company info

**Stories:** 1

#### E8-S1: Static Pages

**Story ID:** E8-S1  
**User Type:** USER  
**Priority:** Medium

**Acceptance Criteria:**
- [ ] /about.html: Company history, capabilities, team
- [ ] /policies.html: Warranty, Shipping, Payment in collapsible sections
- [ ] SEO meta tags populated
- [ ] Public pages (no auth required)

---

### ADMIN (E9 - E13)

---

### E9: Content Management - Banners & Reference Data

**User Type:** ADMIN  
**User Outcome:** Admin quản lý banners, brands, categories

**Stories:** 2

#### E9-S1: Banner Management

**Story ID:** E9-S1  
**User Type:** ADMIN  
**Priority:** High

**Acceptance Criteria:**
- [ ] Admin banner list at /admin/banners.html
- [ ] CRUD operations: Create, Edit, Delete, Reorder
- [ ] Drag-and-drop reordering
- [ ] Status toggle (active/inactive)
- [ ] Soft delete with confirmation dialog

---

#### E9-S2: Brand & Category Management

**Story ID:** E9-S2  
**User Type:** ADMIN  
**Priority:** High

**Acceptance Criteria:**
- [ ] Admin brand list: Name, Logo, Status, Product Count
- [ ] Admin category list with hierarchy support
- [ ] Create/Edit/Delete with slug auto-generation
- [ ] Parent category selection for sub-categories

---

### E10: Product Management

**User Type:** ADMIN  
**User Outcome:** Admin quản lý product catalog

**Stories:** 2

#### E10-S1: Admin Product Management

**Story ID:** E10-S1  
**User Type:** ADMIN  
**Priority:** High

**Acceptance Criteria:**
- [ ] Product list at /admin/products.html with pagination
- [ ] Search and filter by brand/category
- [ ] Product form: all fields including status: Draft/Published
- [ ] Image upload via /api/v1/admin/upload (jpg/png, <5MB)
- [ ] Primary image designation
- [ ] Auto-generate slug from name

---

#### E10-S2: Content Preview

**Story ID:** E10-S2  
**User Type:** ADMIN  
**Priority:** Medium

**Acceptance Criteria:**
- [ ] Preview button opens new tab with full site styling
- [ ] Preview banner: "Preview Mode - Not Published"
- [ ] Preview refreshes with latest edits
- [ ] No public database changes until Publish

---

### E11: Blog Management

**User Type:** ADMIN  
**User Outcome:** Admin tạo/sửa/xuất bản blog articles

**Stories:** 1

#### E11-S1: Admin Blog CRUD

**Story ID:** E11-S1  
**User Type:** ADMIN  
**Priority:** Medium

**Acceptance Criteria:**
- [ ] Blog list at /admin/blog.html
- [ ] Create/Edit form: Title, Category, Featured Image, Content (rich text), SEO fields
- [ ] Save as Draft and Publish buttons
- [ ] Soft delete with confirmation
- [ ] Standard JSON response: { success: true, data: { article_id } }

---

### E12: RFQ Workflow & Exception Handling

**User Type:** ADMIN  
**User Outcome:** Admin xử lý báo giá và exception cases

**Stories:** 2

#### E12-S1: RFQ List & Status Workflow

**Story ID:** E12-S1  
**User Type:** ADMIN  
**Priority:** High

**Acceptance Criteria:**
- [ ] RFQ list at /admin/rfq.html with filters
- [ ] Status badges: Mới, Đang xử lý, Hoàn tất
- [ ] Detail panel with full request info
- [ ] Status transitions with history logging
- [ ] Excel export respecting status filter

---

#### E12-S2: RFQ Exception Handling

**Story ID:** E12-S2  
**User Type:** ADMIN  
**Priority:** Medium

**Acceptance Criteria:**
- [ ] "Hủy" button with required reason field
- [ ] "Hoãn" (Hold) status with customer notification
- [ ] Status history records all transitions with reasons
- [ ] Exception cases tracked properly

---

### E13: Admin Dashboard & Reports

**User Type:** ADMIN  
**User Outcome:** Admin xem thống kê kinh doanh

**Stories:** 1

#### E13-S1: Admin Dashboard & Reports

**Story ID:** E13-S1  
**User Type:** ADMIN  
**Priority:** High

**Acceptance Criteria:**
- [ ] Dashboard at /admin/ with KPI cards
- [ ] KPIs: Total Products, Total Categories, New RFQs this month
- [ ] RFQ by Month bar chart (last 6 months)
- [ ] Today's contact submissions count with recent leads list

---

### SHARED (E14)

---

### E14: Responsive & Accessibility

**User Type:** SHARED  
**User Outcome:** Website hoạt động tối ưu trên mobile và đạt WCAG 2.1

**Stories:** 2

#### E14-S1: Mobile Responsive & Navigation

**Story ID:** E14-S1  
**User Type:** SHARED  
**Priority:** High

**Acceptance Criteria:**
- [ ] Mobile (320px-480px): single column, stacked cards
- [ ] Touch targets minimum 44x44px
- [ ] Full-screen hamburger menu on mobile
- [ ] Mobile product grid: 1 column
- [ ] Forms: inline validation, data preserved on error

---

#### E14-S2: Accessibility Audit & Optimization

**Story ID:** E14-S2  
**User Type:** SHARED  
**Priority:** Medium

**Acceptance Criteria:**
- [ ] Keyboard navigation with visible focus indicators
- [ ] Skip link to main content
- [ ] Screen reader: alt text, heading hierarchy, form labels
- [ ] WCAG 2.1 Level A compliance
- [ ] Color contrast ratio ≥4.5:1
- [ ] Lighthouse mobile performance >80
- [ ] Page load <3s on 3G, FCP <1.5s

---

## Epic Dependency Flow

```
SYSTEM (E1-E3) — Infrastructure
    │
    ├── E1: Database Schema
    ├── E2: VPS + Infrastructure
    └── E3: JWT Authentication

USER (E4-E8) — Public UI
    │
    ├── E4: Product Discovery
    ├── E5: Brand & Category Pages
    ├── E6: Blog
    ├── E7: Contact & Lead Gen
    └── E8: Static Pages

ADMIN (E9-E13) — Admin UI
    │
    ├── E9: Banner & Reference Data Management
    ├── E10: Product Management
    ├── E11: Blog Management
    ├── E12: RFQ Workflow & Exceptions
    └── E13: Dashboard & Reports

SHARED (E14) — Responsive + A11y
    │
    └── E14: Mobile + Accessibility
```

---

## Epic Summary by User Type

| Epic | Tên | User Type | Stories |
|------|-----|----------|---------|
| E1 | Database & Schema | SYSTEM | 1 |
| E2 | VPS Setup & Infrastructure | SYSTEM | 1 |
| E3 | JWT Authentication | SYSTEM | 1 |
| E4 | Product Discovery | USER | 4 |
| E5 | Brand & Category Pages | USER | 1 |
| E6 | Blog & Content | USER | 1 |
| E7 | Contact & Lead Generation | USER | 2 |
| E8 | Static Pages & Policies | USER | 1 |
| E9 | Banner & Reference Data Mgmt | ADMIN | 2 |
| E10 | Product Management | ADMIN | 2 |
| E11 | Blog Management | ADMIN | 1 |
| E12 | RFQ Workflow & Exceptions | ADMIN | 2 |
| E13 | Admin Dashboard & Reports | ADMIN | 1 |
| E14 | Responsive & Accessibility | SHARED | 2 |

**Total: 14 Epics, ~22 Stories**

---

## Story ID Reference

| Story ID | Epic | Story Name | User Type |
|----------|------|------------|-----------|
| E1-S1 | E1 | Database Schema Design | SYSTEM |
| E2-S1 | E2 | VPS Setup + Infrastructure | SYSTEM |
| E3-S1 | E3 | JWT Authentication System | SYSTEM |
| E4-S1 | E4 | Mega Menu Navigation | USER |
| E4-S2 | E4 | Product Listing + Pagination | USER |
| E4-S3 | E4 | Smart Search | USER |
| E4-S4 | E4 | Product Detail Page | USER |
| E5-S1 | E5 | Brand & Category Pages | USER |
| E6-S1 | E6 | Blog Listing & Article Detail | USER |
| E7-S1 | E7 | Contact Form & Company Info | USER |
| E7-S2 | E7 | Click-to-Call Hotline | USER |
| E8-S1 | E8 | Static Pages | USER |
| E9-S1 | E9 | Banner Management | ADMIN |
| E9-S2 | E9 | Brand & Category Management | ADMIN |
| E10-S1 | E10 | Admin Product Management | ADMIN |
| E10-S2 | E10 | Content Preview | ADMIN |
| E11-S1 | E11 | Admin Blog CRUD | ADMIN |
| E12-S1 | E12 | RFQ List & Status Workflow | ADMIN |
| E12-S2 | E12 | RFQ Exception Handling | ADMIN |
| E13-S1 | E13 | Admin Dashboard & Reports | ADMIN |
| E14-S1 | E14 | Mobile Responsive & Navigation | SHARED |
| E14-S2 | E14 | Accessibility Audit & Optimization | SHARED |

---

_(Epic list complete — stories ready for sprint planning)_
