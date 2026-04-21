---
stepsCompleted: ["step-01-init.md", "step-02-discovery.md", "step-02b-vision.md", "step-02c-executive-summary.md", "step-03-success.md", "step-04-journeys.md", "step-06-innovation.md", "step-07-project-type.md", "step-08-scoping.md", "step-09-functional.md", "step-10-nonfunctional.md", "step-11-polish.md"]
inputDocuments: ["C:\\DATA\\AI\\websitethietbimangbmadver\\input\\cnttshop-feature-list-full-origin.md"]
workflowType: 'prd'
classification:
  projectType: web_app
  domain: b2b_ecommerce
  complexity: medium-high
  projectContext: brownfield
vision:
  summary: "Nền tảng phân phối thiết bị mạng B2B hàng đầu cho doanh nghiệp Việt Nam"
  differentiators:
    - "Độ sâu kỹ thuật — thông số chi tiết phục vụ kỹ thuật viên/procurement"
    - "Đa hãng — 25+ hãng, 150K+ SKU trong một platform"
    - "Giải pháp thay vì sản phẩm — theo use case (wifi khách sạn, doanh nghiệp, khu công nghiệp...)"
    - "Mô hình B2B — Giá Liên hệ, tư vấn chuyên sâu theo bộ phận"
---
# Product Requirements Document - websitethietbimangbmadver

**Author:** user
**Date:** 2026-04-09

## Executive Summary

**CNTTSHOP** là nền tảng phân phối thiết bị mạng B2B hàng đầu tại Việt Nam, kết nối doanh nghiệp với 25+ hãng công nghệ và 150,000+ SKU thiết bị mạng. Khác với các sàn thương mại điện tử thông thường, CNTTSHOP cung cấp **thiết bị mạng toàn diện** từ các hãng hàng đầu với thông số kỹ thuật chi tiết và đội ngũ tư vấn chuyên sâu.

**Đối tượng mục tiêu:**

- Kỹ thuật viên mạng (network engineer) — tra cứu thông số, so sánh thiết bị
- Đội ngũ procurement — tìm giải pháp tối ưu theo nhu cầu và ngân sách
- Quản trị viên IT doanh nghiệp — đánh giá và lựa chọn hạ tầng

### What Makes This Special

1. **Độ sâu kỹ thuật B2B** — Mỗi sản phẩm hiển thị đầy đủ Part Number, thông số chi tiết, datasheet. Phục vụ kỹ thuật viên cần đặc biệt chính xác khi đặt hàng.
2. **Đa hãng đa dạng** — Tích hợp 25+ hãng (Cisco, HPE, Fortinet, MikroTik...) với cập nhật liên tục theo quan hệ đối tác. Mô hình franchise-phân phối ủy quyền.
3. **Giải pháp thay vì sản phẩm** — Website có chuyên mục "Giải pháp" theo use case (SMB 50/100/200 user, khách sạn, khu công nghiệp, hội nghị...). Bán tư vấn, không chỉ bán hàng.
4. **Tư vấn chuyên sâu theo bộ phận** — Hệ thống hotline phân theo chuyên môn (Switch, Firewall, Wifi...) thể hiện năng lực tư vấn chuyên sâu.

## Project Classification

| Thông số                | Giá trị                                             |
| ------------------------- | ----------------------------------------------------- |
| **Project Type**    | Web App (E-commerce Platform)                         |
| **Domain**          | B2B E-commerce — Thiết bị mạng                    |
| **Complexity**      | Medium-High                                           |
| **Project Context** | Brownfield (tái xây dựng từ hệ thống hiện có) |

## Success Criteria

### User Success

- Kỹ thuật viên tìm và so sánh thiết bị nhanh chóng qua Part Number hoặc thông số kỹ thuật
- Procurement tìm giải pháp phù hợp với ngân sách và quy mô doanh nghiệp
- User hoàn thành hành trình từ tìm kiếm sản phẩm → xem chi tiết → liên hệ tư vấn trong < 5 phút

### Business Success

- Tăng trưởng conversion rate visitor → lead (liên hệ/gọi điện) sau 3 tháng
- Thời gian xử lý yêu cầu tư vấn nhanh hơn 30%
- SEO ranking top 3 cho từ khóa thiết bị mạng chính (Cisco Switch, Firewall...)
- 3 tháng: đạt 500 lead/tháng; 12 tháng: 2000 lead/tháng

### Technical Success

- Page load time < 3 giây trên mobile
- SEO on-page đầy đủ: meta tags, alt text, internal linking, structured data
- Responsive design hoàn chỉnh cho mobile/tablet
- SSL certificate, HTTPS enabled

### Measurable Outcomes

| Metric              | MVP Target        | 6-Month Target   |
| ------------------- | ----------------- | ---------------- |
| Monthly Visitors    | 5,000             | 15,000           |
| Lead Conversion     | 1%                | 3%               |
| Bounce Rate         | < 60%             | < 45%            |
| Page Speed (Mobile) | < 4s              | < 3s             |
| SKU Coverage        | 80% core products | 95% full catalog |

## Product Scope

### MVP - Minimum Viable Product

- Trang chủ với sản phẩm nổi bật theo danh mục
- Mega menu danh mục sản phẩm (12 danh mục chính)
- Trang danh mục và sub-category theo hãng
- Trang chi tiết sản phẩm (PDP) với thông số kỹ thuật đầy đủ
- Trang giới thiệu công ty
- Trang liên hệ với form
- Blog nâng cao (phân loại: Tin tức, Ưu đãi, Hoạt động công ty)
- Chính sách (bảo hành, vận chuyển, thanh toán)
- Responsive mobile

### Future Phases

**Chưa xác định** — sẽ được định nghĩa sau khi MVP hoàn thành

## User Journeys

### 1. Network Engineer — Tìm thiết bị chính xác

**Persona:** Minh, 28 tuổi, kỹ thuật viên mạng tại công ty ABC
**Mục tiêu:** Tìm Cisco Switch C9300 với thông số cụ thể cho dự án nâng cấp hạ tầng
**Rào cản:** Không biết chính xác part number, cần so sánh nhiều hãng

**Hành trình:**

1. Search "Cisco Switch enterprise" → vào CNTTSHOP
2. Filter theo danh mục Switch → switch thương hiệu Cisco
3. Xem so sánh 3 model C9300, C9500, C9200
4. Đọc thông số chi tiết (ports, throughput, PoE...)
5. Gọi hotline phân loại Switch để xác nhận tư vấn
6. Nhận báo giá qua email

**Emotional Arc:** Bực bội (tìm kiếm Google không ra) → Thích thú (tìm thấy đầy đủ) → Tin tưởng (tư vấn chuyên sâu)

---

### 2. Admin — Quản lý nội dung website

**Persona:** Tuấn, 30 tuổi, IT Admin tại CNTTSHOP
**Mục tiêu:** Cập nhật banner, quản lý sản phẩm, xem báo cáo inquiry, import 150K+ sản phẩm từ Excel
**Rào cản:** Hệ thống quản trị phức tạp, nhiều thao tác lặp đi lặp lại

**Hành trình tổng quát:**

1. Login vào trang quản trị `/admin` (JWT + httpOnly cookie)
2. Xem Dashboard thống kê: tổng sản phẩm, danh mục, inquiry mới
3. Quản lý nội dung: Banner, Sản phẩm, Danh mục, Hãng, Blog, Trang tĩnh
4. Quản lý Inquiry: xem, cập nhật trạng thái, export Excel
5. Import/Export: cập nhật 150K+ sản phẩm từ file Excel
6. Cấu hình: Settings, User Management

---

#### 2.1 Authentication & Authorization

- **FR-A1:** Admin login với email + password (JWT token, httpOnly cookie)
- **FR-A2:** Session timeout tự động logout sau 8 giờ không hoạt động
- **FR-A3:** Phân quyền theo vai trò: Super Admin, Content Admin, Viewer
- **FR-A4:** Chỉ Super Admin mới có quyền User Management

#### 2.2 Admin Dashboard

- **FR-A5:** Dashboard hiển thị: tổng sản phẩm, tổng danh mục, tổng yêu cầu báo giá mới
- **FR-A6:** Biểu đồ cột/yêu cầu báo giá theo tháng (12 tháng gần nhất)
- **FR-A7:** Danh sách 5 inquiry mới nhất chưa xử lý
- **FR-A8:** Quick stats: sản phẩm hết hàng, bài viết draft, thêm sản phẩm mới

#### 2.3 Product Management (CRUD)

- **FR-A9:** Danh sách sản phẩm với pagination, search, filter theo danh mục/hãng/trạng thái
- **FR-A10:** Thêm mới sản phẩm: tên, SKU/Part Number, danh mục, hãng, mô tả ngắn, mô tả chi tiết (Rich Text TipTap bbcode hỗ trợ copy bảng), thông số kỹ thuật dạng key-value, upload nhiều ảnh sản phẩm, thiết lập ảnh chính, SEO meta (title, description).
  - Sản phẩm có thể theo danh mục,(cha hoặc con). Trường hợp thuộc danh mục con . Khi User lọc theo danh mục cha vẫn thấy được sản phẩm
- **FR-A11:** Chỉnh sửa sản phẩm: toàn bộ trường như thêm mới
- **FR-A12:** Xóa sản phẩm (soft delete hoặc confirm dialog)
- **FR-A13:** Bulk actions: chọn nhiều sản phẩm để ẩn/hiện/xóa
- **FR-A14:** Toggle trạng thái: Active / Draft / Hidden
- **FR-A15:** Rich Text Editor: TipTap với các tính năng Bold, Italic, Heading, List, Link, Image embed
- **FR-A16:** Thông số kỹ thuật: dynamic key-value pairs (ví dụ: "Số cổng": "24", "Công suất": "250W")
- **FR-A17:** Upload ảnh: drag & drop, preview trước khi lưu, đánh dấu ảnh chính

#### 2.4 Category Management

- **FR-A18:** Danh sách danh mục dạng flat list với indent
- **FR-A19:** Thêm/sửa/xóa danh mục: tên, slug, mô tả, icon (Lucide icon name), danh mục cha (parent), thứ tự sort, SEO meta
- **FR-A20:** Sắp xếp thứ tự danh mục bằng drag & drop
- **FR-A21:** Nested categories: hỗ trợ danh mục con (VD: Switch → Cisco Switch, HPE Switch)

#### 2.5 Brand Management

- **FR-A22:** Danh sách hãng với logo, tên, website, trạng thái
- **FR-A23:** Thêm/sửa/xóa hãng: tên, slug, logo (upload file), mô tả, website, featured flag, sort order
- **FR-A24:** Toggle featured: hiển thị hãng trên trang chủ hoặc không

#### 2.6 Banner / Carousel Management

- **FR-A25:** Danh sách banner với preview thumbnail, tiêu đề, trạng thái
- **FR-A26:** Thêm/sửa banner: tiêu đề, hình ảnh (upload), link đích (URL hoặc internal route), mở tab mới hay không, ngày bắt đầu/kết thúc hiển thị, thứ tự sort
- **FR-A27:** Toggle trạng thái: Active / Inactive
- **FR-A28:** Sắp xếp banner bằng drag & drop hoặc số thứ tự

#### 2.7 Blog / Posts Management

- **FR-A29:** Danh sách bài viết với tiêu đề, chuyên mục, tác giả, trạng thái, ngày xuất bản / Filter theo chuyên mục, trạng thái (bản nháp, đã đăng, lưu trữ)
- **FR-A30:** Thêm/sửa bài viết: tiêu đề, slug, chuyên mục blog, nội dung (TipTap Rich Text), ảnh đại diện, tác giả, tags, SEO meta
- **FR-A31:** Trạng thái: Draft / Published / Scheduled
- **FR-A32:** Preview bài viết trước khi xuất bản
- **FR-A33:** Lên lịch xuất bản (scheduled publishing)
- **FR-A34:** Blog Categories: quản lý chuyên mục blog (Thêm , sửa xóa chuyên mục )

#### 2.8 Static Pages Management

- **FR-A35:** Danh sách trang tĩnh: About Us, Chính sách bảo hành, Chính sách vận chuyển, Chính sách thanh toán, Giới thiệu, Liên hệ
- **FR-A36:** Thêm/sửa trang tĩnh: tiêu đề, slug, nội dung (TipTap Rich Text), SEO meta
- **FR-A37:** Preview trước khi lưu

#### 2.9 Inquiry / RFQ Management

- **FR-A38:** Danh sách yêu cầu báo giá với: tên khách hàng, email, số điện thoại, ngày tạo, trạng thái, tổng số sản phẩm
- **FR-A39:** Chi tiết yêu cầu: thông tin khách hàng, danh sách sản phẩm yêu cầu báo giá (Part Number, số lượng)
- **FR-A40:** Workflow trạng thái: Mới → Đang xử lý → Đã phản hồi → Hoàn tất (với timestamp + ghi chú mỗi lần thay đổi)
- **FR-A41:** Ghi chú/xử lý: textarea để admin ghi nhận nội dung tư vấn, báo giá
- **FR-A42:** Export to Excel: tải danh sách inquiry (đã filter) ra file `.xlsx`
- **FR-A43:** Filter: theo trạng thái, khoảng ngày, tìm kiếm theo tên/email
- **FR-A44:** Liên hệ submissions (form public): xem danh sách + chi tiết

#### 2.10 Settings

- **FR-A45:** Cấu hình thông tin công ty: tên, hotline, email, địa chỉ (2 văn phòng), mạng xã hội
- **FR-A46:** Cấu hình SEO toàn site: meta title, meta description mặc định, Google Analytics ID, Facebook Pixel ID
- **FR-A47:** Cấu hình homepage: số sản phẩm hiển thị mỗi section, chọn danh mục hiển thị trên homepage

#### 2.11 Import / Export

- **FR-A48:** Import sản phẩm từ Excel/CSV: upload file `.xlsx`/`.csv`, map columns với fields (SKU, tên, danh mục, hãng, mô tả, giá...), xử lý batch 1000-5000 rows, báo lỗi row không hợp lệ để fix và import lại
- **FR-A49:** Export sản phẩm ra Excel: chọn filter (danh mục, hãng, status), tải file `.xlsx`
- **FR-A50:** Export inquiries ra Excel với đầy đủ thông tin

#### 2.12 User Management (Super Admin only)

- **FR-A51:** Danh sách admin users với: tên, email, vai trò, trạng thái, last login
- **FR-A52:** Thêm/sửa/xóa admin user: tên, email, password, vai trò (Super Admin, Content Admin, Viewer)
- **FR-A53:** Toggle active/inactive user
- **FR-A54:** Activity Log: xem lịch sử thao tác của từng admin (ai đã làm gì, lúc nào)

#### 2.13 Activity Log

- **FR-A55:** Ghi log toàn bộ thao tác CRUD: ai (user ID), làm gì (action), trên bảng nào (resource), thời gian, IP address
- **FR-A56:** Xem Activity Log với filter: theo user, action type, resource, khoảng ngày
- FR-A57: Cho phép cấu hình bật tắt chức năng activity Log

---

### 3. Guest Visitor — Khám phá sản phẩm

**Persona:** Hùng, 40 tuổi, chủ khách sạn nhỏ
**Mục tiêu:** Tìm hiểu thiết bị Wifi cho khách sạn 30 phòng
**Rào cản:** Không có kiến thức kỹ thuật, cần tư vấn đơn giản

**Hành trình:**

1. Search Google "wifi access point khách sạn" → thấy website CNTTSHOP
2. Đọc blog về 10 yếu tố thiết kế mạng Wifi
3. Xem danh mục Wifi → Access Points → filter theo hãng
4. Gọi hotline để được tư vấn miễn phí
5. Nhận đề xuất thiết bị qua email

### Journey Requirements Summary

| Capability                                  | Revealed By      |
| ------------------------------------------- | ---------------- |
| Advanced search với filter theo thông số | FR1, FR2, FR3    |
| Hotline phân loại chuyên môn            | FR20             |
| Form liên hệ + email response             | FR19             |
| Admin panel cho banner/content              | FR23             |
| Blog/content marketing                      | FR15, FR16, FR17 |

## Web App Specific Requirements

### Technical Architecture

- **Architecture Type:** MPA (Multi-page Application) — Traditional website with separate pages
- **Rendering:** Server-side rendering for SEO optimization
- **Framework:** Modern stack (Next.js/React or similar SSG/SSR framework)

### Browser Matrix

| Browser           | Version           | Support          |
| ----------------- | ----------------- | ---------------- |
| Chrome            | Latest 2 versions | ✅ Primary       |
| Firefox           | Latest 2 versions | ✅ Full          |
| Safari            | Latest 2 versions | ✅ Full          |
| Edge              | Latest 2 versions | ✅ Full          |
| Internet Explorer | Any               | ❌ Not supported |

### Performance Targets

| Metric                   | Target |
| ------------------------ | ------ |
| Page Load Time (Mobile)  | < 3s   |
| First Contentful Paint   | < 1.5s |
| Time to Interactive      | < 3.5s |
| Largest Contentful Paint | < 2.5s |

### SEO Strategy

- **URL Structure:** SEO-friendly slugs (e.g., `/switch-cisco-c9300-24t`)
- **Meta Tags:** Title, description, keywords per page
- **Structured Data:** Product schema, Organization schema
- **Technical SEO:** XML sitemap, robots.txt, canonical URLs
- **Content SEO:** Alt text for images, semantic HTML, internal linking

### Accessibility Level

- WCAG 2.1 Level A compliance minimum
- Alt text for all images
- Semantic HTML structure
- Keyboard navigation support
- Color contrast ratio 4.5:1 minimum

## Functional Requirements

### Khám phá Nội dung

- FR1: Người dùng có thể tìm kiếm sản phẩm theo từ khóa (tên, một phần trong tên)
- FR2: Người dùng có thể lọc sản phẩm theo danh mục  (số lượng danh mục có thể tăng giảm tùy theo cấu hình quản trị)
- FR3: Người dùng có thể lọc sản phẩm theo các cấp danh mục (danh mục cha, danh mục con (hãng theo danh mục)
- FR4: Người dùng có thể  sản phẩm theo danh mục trên mega menu
- FR5: Người dùng có thể xem sản phẩm dạng lưới trên trang danh mục

### Thông tin Sản phẩm

- FR6: Người dùng có thể xem chi tiết thông số sản phẩm (Part Number, thông số kỹ thuật, mô tả)
- FR7: Người dùng có thể xem hình ảnh sản phẩm dạng bộ sưu tập
- FR8: Người dùng có thể xem sản phẩm liên quan cùng danh mục (danh mục con nếu sản phẩm thuộc danh mục con, danh mục cha nếu sản phẩm thuộc danh mục cha)
- FR9: Người dùng có thể xem giá sản phẩm dạng "Liên hệ" với CTA liên hệ
- FR10: Người dùng có thể xem breadcrumb để hiểu vị trí trong cấu trúc site

### Điều hướng & Cấu trúc

- FR11: Người dùng có thể điều hướng qua main menu (Hãng, Tin tức, Giải Pháp)
- FR12: Người dùng có thể truy cập mega menu với tất cả danh mục 
- FR13: Người dùng có thể xem trang hãng hiển thị tất cả sản phẩm 
- FR14: Người dùng có thể xem trang danh mục với bộ lọc sub-category

### Blog & Nội dung

- FR15: Người dùng có thể xem blog được tổ chức theo danh mục (Tin tức, Ưu đãi, Hoạt động công ty)
- FR16: Người dùng có thể đọc bài viết blog chi tiết với nội dung SEO
- FR17: Người dùng có thể di chuyển giữa các danh mục blog

### Liên hệ & Thu thập Lead

- FR19: Người dùng có thể gửi form liên hệ với tên, email, điện thoại, tin nhắn, mục đích mua hàng (công ty, dự án)
- FR20: Người dùng có thể gọi điện trực tiếp qua hotline trên thiết bị di động
- FR21: Người dùng có thể xem thông tin liên hệ công ty (địa chỉ, điện thoại, email)
- FR22: Người dùng có thể xem trang giới thiệu công ty và năng lực


### Hiển thị Responsive

- FR31: Người dùng có thể truy cập website trên thiết bị di động với giao diện tối ưu
- FR32: Người dùng có thể truy cập website trên máy tính bảng
- FR33: Người dùng có thể điều hướng qua menu tối ưu cho di động

### Hiển thị Thông tin

- FR34: Người dùng có thể xem các chính sách công ty (bảo hành, vận chuyển, thanh toán)
- FR35: Người dùng có thể xem trang About Us với lịch sử và năng lực công ty

## Non-Functional Requirements

### Performance

- Thời gian tải trang < 3 giây trên thiết bị di động
- First Contentful Paint < 1.5 giây
- Time to Interactive < 3.5 giây
- Largest Contentful Paint < 2.5 giây
- Hệ thống search phản hồi kết quả trong < 500ms

### Security

- SSL certificate và HTTPS cho toàn bộ trang
- Dữ liệu form liên hệ được bảo vệ
- Admin panel yêu cầu authentication

### Scalability

- Hỗ trợ 10,000+ visitors/tháng
- Có thể mở rộng khi lượng SKU tăng (150K+ products)
- Database design cho phép mở rộng danh mục và hãng mới

### Accessibility

- WCAG 2.1 Level A compliance minimum
- Alt text cho tất cả hình ảnh
- Semantic HTML structure
- Keyboard navigation support
- Color contrast ratio 4.5:1 minimum

### SEO

- URL-friendly slug structure
- Meta tags (title, description) cho mỗi trang
- Structured data (Product schema, Organization schema)
- XML sitemap và robots.txt
