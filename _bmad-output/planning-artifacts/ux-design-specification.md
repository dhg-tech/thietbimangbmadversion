---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
inputDocuments: ["_bmad-output/planning-artifacts/prd.md", "_bmad-output/planning-artifacts/screenshot-cnttshop.png"]
workflowType: 'ux-design'
partyModeInsights:
  - "Smart Search = #1 priority (Mary + Winston consensus)"
  - "Mega Menu thay sidebar (Sally)"
  - "Mobile-first + click-to-call (Winston)"
  - "Solution Pages cho SEO + lead gen (John)"
agentsParticipated: ["Mary (BA)", "John (PM)", "Winston (Architect)", "Sally (UX)"]
date: '2026-04-09'
---

# UX Design Specification websitethietbimangbmadver

**Author:** user
**Date:** 2026-04-09

---

## Executive Summary

### Project Vision

CNTTSHOP là nền tảng phân phối thiết bị mạng B2B hàng đầu Việt Nam, kết nối doanh nghiệp với 25+ hãng công nghệ và 150,000+ SKU thiết bị mạng. Platform không chỉ bán sản phẩm đơn lẻ mà cung cấp **giải pháp mạng toàn diện** theo từng use case cụ thể.

### Target Users

| User | Persona | Pain Point | Need |
|------|---------|------------|------|
| Network Engineer | Minh, 28 tuổi | Không biết chính xác Part Number, cần so sánh nhiều hãng | Tra cứu & so sánh thiết bị nhanh chóng |
| Procurement | Đội ngũ mua hàng | Tìm giải pháp tối ưu theo ngân sách | Thông tin đầy đủ để ra quyết định |
| IT Admin | Tuấn, 30 tuổi | Hệ thống quản trị phức tạp | Quản lý banner/content dễ dàng |
| Business Owner | Hùng, 40 tuổi | Không có kiến thức kỹ thuật | Được tư vấn giải pháp phù hợp |

### Key Design Challenges

1. **Information Density** — 150K+ SKUs với thông số kỹ thuật chi tiết cần trình bày rõ ràng, dễ quét
2. **Multi-vendor Navigation** — Duyệt theo 2 chiều: Category × Brand với 12 danh mục chính
3. **B2B Conversion** — Giá "Liên hệ" (không hiển thị giá), cần CTA rõ ràng để chuyển đổi lead
4. **Technical Depth** — Phục vụ kỹ thuật viên cần Part Number, specs đầy đủ

### Design Opportunities

1. **Smart Search** — Gợi ý Part Number khi đánh vần gần đúng, search-as-you-type
2. **Comparison Table** — So sánh specs giữa các model cùng danh mục (Switch Cisco C9300 vs C9500)
3. **Solution-focused Navigation** —入口 theo use case (WiFi khách sạn, SMB 50/100/200 user, KCN)
4. **Specialized Hotline Routing** — Click-to-call phân theo chuyên môn (Switch, Firewall, WiFi)

---

## Core User Experience

### Defining Experience

**ONE Thing Users Do Most:** Search & Compare — Kỹ thuật viên tìm thiết bị cụ thể bằng Part Number hoặc thông số, so sánh giữa các hãng/model

**Critical Action:** Find exact specs fast — Khách B2B cần độ chính xác cao, sai Part Number = đặt sai thiết bị

### Platform Strategy

- **Web-based MPA** (SEO SSR required for search engine indexing)
- Mouse/keyboard primary, touch-friendly for mobile
- Primary: Desktop (kỹ thuật viên văn phòng)
- Secondary: Mobile (field engineers tra cứu tại site khách hàng)

### Effortless Interactions

1. **Fuzzy Search** — Không cần đánh đúng 100% Part Number, hệ thống gợi ý
2. **Instant Filter** — Filter đa chiều (Category × Brand) cập nhật tức thì không reload trang
3. **Click-to-Call** — Hotline theo chuyên môn, click gọi ngay trên mobile

### Critical Success Moments

| Moment | UX Requirement |
|--------|----------------|
| Tìm đúng thiết bị | Search results chính xác trong <500ms |
| Xem đầy đủ specs | PDP hiển thị tất cả thông số Part Number |
| Liên hệ tư vấn | CTA "Liên hệ" nổi bật, click-to-call hoạt động |

### Experience Principles

1. **Spec-first** — Thông số kỹ thuật là thông tin quan trọng nhất, hiển thị nổi bật
2. **Zero-error search** — Fuzzy search không miss kết quả với Part Number gần đúng
3. **Instant confidence** — User biết họ đang ở đúng sản phẩm qua breadcrumb và specs rõ ràng
4. **B2B conversion** — CTA "Liên hệ" rõ ràng, không có giá gây confusion

---

## Desired Emotional Response

### Primary Emotional Goals

| Emotion | Why |
|---------|-----|
| **Confidence** | Kỹ thuật viên cần chắc chắn đặt đúng thiết bị - sai Part Number = dự án thất bại |
| **Trust** | Thông tin specs phải chính xác 100%, không sai lệch |
| **Efficiency** | Tiết kiệm thời gian tìm kiếm thiết bị phù hợp |

### Emotional Journey Mapping

| Stage | Feeling |
|-------|---------|
| First discover | Professional, authoritative — như tra cứu catalog kỹ thuật chuyên nghiệp |
| During search | Empowered, in control — tìm thấy chính xác what they need |
| After task | Accomplished, confident — đặt đúng thiết bị cho dự án |

### Micro-Emotions

- **Confidence vs confusion** — SPECS rõ ràng, format dễ quét = confidence
- **Trust vs Skepticism** — Part Number chính xác, thông tin đầy đủ = trust
- **Efficiency vs Frustration** — Fuzzy search nhanh, filter chính xác = efficiency

### Design Implications

| Emotion | UX Approach |
|---------|-------------|
| Confidence | Specs layout chuẩn bảng, Part Number nổi bật |
| Trust | Không có "estimated" specs, mọi thông số phải xác thực |
| Efficiency | Search-as-you-type, instant filter, keyboard shortcuts |

### Emotions to Avoid

- **Anxiety** — lo lắng sai thiết bị
- **Overwhelmed** — quá nhiều thông tin không struct
- **Confusion** — không biết đang ở đâu trong catalog

---

## UX Pattern Analysis & Inspiration

### Inspiring Products Analysis

| App | Why Inspiring | What to Learn |
|-----|---------------|---------------|
| **Distre.it** | Europe's leading B2B tech distributor | Specs table format, filter UX |
| **Monoprice B2B** | US B2B cabling/accessories | Clean product cards, Part Number focus |
| **Cisco Commerce** | Enterprise ordering | Multi-vendor navigation, quote workflow |

### Transferable UX Patterns

**Navigation:**
- **Facet Filter Sidebar** — Filter đồng thời theo Specs (Ports, PoE, Throughput) không chỉ Brand/Category
- **Mega Menu with Spec Preview** — Hover brand → show top 3 models với specs ngắn

**Interaction:**
- **Part Number Autocomplete** — Nhập "C93" → gợi ý "Cisco C9300-24T-A, C9300-48T-A..."
- **Compare Checkbox** — Tick checkbox trên product card → compare bar xuất hiện dưới cùng

**Visual:**
- **Specs-First Card Layout** — Ảnh nhỏ bên trái, specs nổi bật bên phải, giá "Liên hệ" CTA
- **Technical Iconography** — Icons cho port types (SFP+, RJ45, PoE+) giúp quick scanning

### Anti-Patterns to Avoid

- ❌ Amazon-style general e-commerce layout — quá nhiều促销, không đủ specs
- ❌ Consumer pricing display — không phù hợp B2B "Liên hệ" model
- ❌ Tiny spec tables — kỹ thuật viên cần quét nhanh, font nhỏ = frustration

### Design Inspiration Strategy

- **Adopt** Distre.it's spec table format
- **Adopt** Cisco's multi-vendor navigation hierarchy
- **Adapt** Monoprice's clean card layout for Vietnamese context

---

<!-- UX design content will be appended sequentially through collaborative workflow steps -->

---

## Core User Experience (Step 06)

### Defining Experience

**Core Actions:**
1. **Search & Discover** — Tìm thiết bị chính xác qua Part Number/thông số trong 150K+ SKU
2. **Explore Solutions** — Khám phá giải pháp phù hợp với use case (khách sạn, SMB, khu công nghiệp)

**Core Success Metric:** User hoàn thành hành trình tìm kiếm → xem chi tiết → liên hệ tư vấn TRONG 5 PHÚT

### Platform Strategy

- **Primary:** Desktop (60% traffic) — Full experience, comparison, specs
- **Secondary:** Mobile (35% traffic) — Quick access, search, click-to-call
- **Strategy:** Mobile-First với Desktop Excellence

### Effortless Interactions

| Interaction | Target State |
|-------------|-------------|
| Search | Autocomplete theo Part Number |
| Navigation | Mega Menu với thumbnails |
| Contact | Click-to-call nổi bật |
| Filter | Smart filters theo context |
| Breadcrumb | Always visible |

### Critical Success Moments

| Moment | Success = | Failure = |
|--------|-----------|-----------|
| Product Search | Stay on site | Bounce |
| Full Specs | Trust building | Leave to find datasheet |
| Hotline Contact | Lead conversion | Lost opportunity |
| Fast Load | Professional feel | Impatient exit |

### Experience Principles

1. **Search-First** — Tìm kiếm là cửa ngõ
2. **Solution-Driven** — Giải pháp trước, sản phẩm sau
3. **Technical Depth** — Đầy đủ specs cho kỹ thuật viên
4. **Trust Signals** — Credentials luôn hiển thị
5. **Frictionless Contact** — Liên hệ dễ như click một nút

---

## User Journey Flows

### Journey 1: Minh — Network Engineer tìm thiết bị

| Stage | Action | Feeling |
|-------|--------|---------|
| 1 | Search part number hoặc specs | 🔍 |
| 2 | Filter Brand + Category | 🔍 |
| 3 | Compare 2-3 models | 📊 |
| 4 | Xem full specs | ✅ |
| 5 | **Liên hệ:** Hotline hoặc Yêu cầu báo giá | 📞 |

### Journey 2: Hùng — Chủ khách sạn tìm giải pháp

| Stage | Action | Feeling |
|-------|--------|---------|
| 1 | Search Google → blog CNTTSHOP | 📚 |
| 2 | Xem trang "Wifi khách sạn" | 💡 |
| 3 | Xem sản phẩm gợi ý | 🎯 |
| 4 | Gọi hotline tư vấn | 📞 |

### Journey 3: Tuấn — Admin quản lý nội dung

| Stage | Action | Feeling |
|-------|--------|---------|
| 1 | Login admin panel | 🔐 |
| 2 | Dashboard tổng quan | 📊 |
| 3 | CRUD content (Banner/Blog/Products) | ✏️ |
| 4 | Review RFQ mới | 📥 |
| 5 | Publish | ✅ |

### Journey 4: Procurement — Yêu cầu báo giá

| Stage | Action | Feeling |
|-------|--------|---------|
| 1 | Chọn sản phẩm | 🛒 |
| 2 | Click "Yêu cầu báo giá" | 📝 |
| 3 | Điền form (tên, email, SL, ghi chú) | ✏️ |
| 4 | Submit | ✅ |
| 5 | Admin phản hồi | 📧 |

### Flow Diagram: Lead Generation

```mermaid
flowchart TD
    A[Visitor tìm sản phẩm] --> B[Xem chi tiết]
    B --> C{Lựa chọn contact}
    C -->|Nhanh| D[📞 Hotline]
    C -->|Chính thức| E[📝 Form báo giá]
    D --> F[Admin tư vấn]
    E --> G[Admin nhận RFQ]
    F --> H[Đặt hàng]
    G --> I[Báo giá qua email]
    I --> H
```

---

## Design System Foundation

### Design System Choice

**Selected: Tailwind CSS + Custom Components**

### Rationale for Selection

| Yếu tố | Lý do |
|--------|-------|
| **Performance** | Utility-first, tree-shaking tự động — tối ưu cho 150K+ pages |
| **Customization** | Không giới hạn như Material/Ant Design |
| **Consistency** | Design tokens cho colors, typography |
| **Learning curve** | Team có thể học nhanh |
| **Component-compatible** | Work well với Next.js/React |

### Implementation Approach

- **Framework:** Next.js (SSR for SEO)
- **Styling:** Tailwind CSS với custom config
- **Components:** Custom components cho B2B-specific UI
- **Icons:** Heroicons hoặc Phosphor Icons

### Component Strategy

| Priority | Component | Base |
|----------|-----------|------|
| 🔴 Cao | Product Card, Specs Table | Custom styled |
| 🔴 Cao | Mega Menu, Navigation | Tailwind + custom |
| 🟡 Trung | Forms, Buttons | Tailwind + custom |
| 🟢 Thấp | Admin Dashboard | Tailwind UI patterns |

### Color Palette Direction

| Role | Màu |
|------|-----|
| Primary | Xanh dương (hiện tại) |
| Secondary | White/Gray |
| Accent | Orange (CTA buttons) |
| Trust | Dark blue |

## Defining Experience

### 2.1 Defining Experience

**Core Action:** "Tìm thiết bị chính xác bằng Part Number hoặc thông số kỹ thuật trong 150K+ SKU"

**Tagline:** "Tìm đúng thiết bị trong 3 giây"

### 2.2 User Mental Model

| User | Mental Model |
|------|--------------|
| Minh (Engineer) | Gõ part number → có ngay kết quả chính xác |
| Hùng (Owner) | Vào Solution Page → có recommendation phù hợp |
| Procurement | Tick compare → so sánh specs trực tiếp |

### 2.3 Success Criteria

- Search time < 3s
- Accuracy > 95%
- Confidence thông qua Specs đầy đủ
- Completion: Liên hệ trong < 5 phút

### 2.4 Novel vs. Established Patterns

| Type | Patterns |
|------|----------|
| Established | Autocomplete, Spec-First Cards |
| Novel | Solution-First Navigation, Multi-vendor Comparison |

### 2.5 Experience Mechanics

```
1. Initiation → Search bar luôn visible, focus on load
2. Interaction → Type-ahead + fuzzy matching sau 2 ký tự
3. Feedback → Highlighting + Part Number preview
4. Completion → PDP + Compare + CTA "Liên hệ"

---

## Admin UX Design

### Admin Persona

**Tuấn** — IT Admin CNTTSHOP, 30 tuổi
- **Mục tiêu:** Cập nhật nội dung website nhanh chóng
- **Rào cản:** Hệ thống quản trị phức tạp, không quen thuộc
- **Device:** Desktop (văn phòng)

### Admin Features (FR23-FR30)

| FR | Feature | Priority | Status |
|----|---------|----------|--------|
| FR29 | Dashboard thống kê | 🔴 Cao | Mới |
| FR23 | Banner Management | 🔴 Cao | Mới |
| FR28 | RFQ Management | 🔴 Cao | Mới |
| FR24 | Blog Management | 🟡 Trung | Mới |
| FR26 | Category Management | 🟡 Trung | Mới |
| FR27 | Brand Management | 🟡 Trung | Mới |
| FR30 | Static Pages Config | 🟢 Thấp | Mới |
| FR25 | Content Preview | 🟢 Thấp | Mới |

### Admin Dashboard Layout

```
┌──────────────────────────────────────────────────────────┐
│ [Logo] Admin Panel          [User: Tuấn] [Logout]      │
├────────────┬───────────────────────────────────────────┤
│ Dashboard  │                                           │
│ ───────────│  CH�ào mừng Tuấn!                           │
│ 📊 Dashboard│  Tổng quan hoạt động tháng này           │
│ 📝 Content  │  ┌────────┐ ┌────────┐ ┌────────┐        │
│   Banner   │  │ 156    │ │ 23     │ │ 8      │        │
│   Blog     │  │ Sản phẩm│ │ Yêu cầu │ │ Bài viết│        │
│   Products │  └────────┘ └────────┘ └────────┘        │
│   Brands   │                                           │
│ 📥 RFQ     │  Yêu cầu báo giá mới: 5                  │
│ ⚙️ Settings│  [Xem chi tiết →]                        │
│            │                                           │
└────────────┴───────────────────────────────────────────┘
```

### Admin Navigation Structure

```
Admin Sidebar:
├── 📊 Dashboard (Tổng quan)
├── 📝 Nội dung
│   ├── Banner/Carousel
│   ├── Blog Posts
│   └── Categories
├── 🛒 Sản phẩm
│   ├── Danh sách sản phẩm
│   ├── Thêm sản phẩm
│   └── Categories
├── 🏢 Hãng
│   ├── Danh sách hãng
│   └── Thêm hãng
├── 📥 Yêu cầu báo giá
│   ├── Danh sách RFQ
│   └── Xuất Excel
├── ⚙️ Cài đặt
│   ├── Trang chính sách
│   ├── About Us
│   └── Liên hệ
└── 🔐 Tài khoản
```

### RFQ Management Flow

```mermaid
flowchart TD
    A[Khách gửi form báo giá] --> B[Notification: Admin]
    B --> C[Admin xem danh sách RFQ]
    C --> D{Review}
    D -->|Cần phản hồi| E[Tạo báo giá]
    E --> F[Gửi email cho khách]
    D -->|Đã xử lý| G[Update status: Đã báo giá]
    G --> H[Xuất Excel report]
```

### Admin CRUD Patterns

| Feature | List | Add | Edit | Delete |
|---------|------|-----|------|--------|
| Banner | ✅ Table + drag-sort | ✅ Upload image + link | ✅ Edit all fields | ✅ Confirm dialog |
| Blog | ✅ Table + filters | ✅ Rich editor + preview | ✅ Auto-save draft | ✅ Soft delete |
| Products | ✅ Table + pagination | ✅ Multi-step form | ✅ Inline edit | ✅ Confirm dialog |
| Brands | ✅ Grid view | ✅ Upload logo | ✅ Edit info | ✅ Cascade warning |
| RFQ | ✅ Table + filters | N/A | ✅ Update status | ✅ Archive |

### Admin UX Principles

1. **Simple & Fast** — Tuấn cần cập nhật nhanh, không phức tạp
2. **Visual Feedback** — Notifications khi có RFQ mới
3. **Smart Defaults** — Pre-fill từ previous entries
4. **Error Prevention** — Confirm dialogs cho destructive actions
5. **Preview First** — Xem trước trước khi publish

---

## Visual Design Foundation

### Color System

**Approach:** Giữ palette hiện tại (Blue + White) vì đã phù hợp B2B professional

| Role | Hex | Usage |
|------|-----|-------|
| **Primary** | `#1E40AF` (Xanh dương đậm) | Logo, nav, headings |
| **Primary Light** | `#3B82F6` | Links, buttons |
| **Secondary** | `#FFFFFF` | Backgrounds |
| **Accent** | `#F97316` (Cam) | CTA buttons, badges |
| **Text Primary** | `#1F2937` | Body text |
| **Text Secondary** | `#6B7280` | Subtitles, captions |
| **Border** | `#E5E7EB` | Dividers, card borders |
| **Success** | `#10B981` | Available status |
| **Background Alt** | `#F3F4F6` | Section backgrounds |

**Semantic Colors:**
- Primary action → Blue (#1E40AF)
- Secondary action → White/outline
- Warning → Yellow (#F59E0B)
- Error → Red (#EF4444)
- Success → Green (#10B981)

### Typography System

**Font Pairing:** Inter + Roboto Mono

| Element | Font | Size | Weight | Line Height |
|---------|------|------|--------|-------------|
| H1 | Inter | 32px | 700 | 1.2 |
| H2 | Inter | 24px | 600 | 1.3 |
| H3 | Inter | 20px | 600 | 1.4 |
| Body | Inter | 16px | 400 | 1.6 |
| Caption | Inter | 14px | 400 | 1.5 |
| **Part Number** | Roboto Mono | 14px | 500 | 1.4 |
| **Specs Data** | Roboto Mono | 13px | 400 | 1.4 |

**Tone:** Professional, clean, technical — phù hợp kỹ thuật viên

### Spacing & Layout Foundation

**Base Unit:** 8px

| Token | Value | Usage |
|-------|-------|-------|
| `--space-xs` | 4px | Icon spacing |
| `--space-sm` | 8px | Inline gaps |
| `--space-md` | 16px | Card padding |
| `--space-lg` | 24px | Section gaps |
| `--space-xl` | 32px | Page margins |

**Grid System:** 12-column, max-width 1280px

**Layout Feel:** Dense nhưng organized — spec-first information architecture

### Accessibility Considerations

- Color contrast ratio ≥ 4.5:1 (WCAG AA)
- Font size minimum 14px cho body
- Touch target minimum 44x44px cho mobile
- Focus indicators visible cho keyboard navigation
- Alt text cho tất cả images

---

## Design Directions

### 3.1 Design Direction Options

**Direction A: "Professional Catalog"** (Recommended)
- Phong cách: Clean, information-dense, spec-first
- Ưu điểm: Tối ưu cho kỹ thuật viên tra cứu nhanh
- Visual: Table-based specs, compact cards

**Direction B: "Solution-First"**
- Phong cách: Use case driven, educational
- Ưu điểm: Thu hút khách hàng B2B mới
- Visual: Hero sections với use case stories

**Direction C: "Hybrid"**
- Phong cách: Kết hợp A + B
- Ưu điểm: Cân bằng giữa technical depth và accessibility
- Visual: Dual navigation (Catalog + Solutions)

### 3.2 Recommended Direction

**Selected: Direction C — Hybrid**

- Homepage: Solution-first hero với quick access
- Category pages: Catalog với advanced filters
- Product pages: Full specs với comparison tool

### 3.3 Wireframe Concepts

**Homepage Layout:**
```
┌─────────────────────────────────────────────┐
│ Header: Logo | Mega Menu | Hotline | Search │
├─────────────────────────────────────────────┤
│ Hero: "Giải pháp mạng cho doanh nghiệp"     │
│ [Solution Cards: SMB | Hotel | Industrial] │
├─────────────────────────────────────────────┤
│ Featured Products (Switch, Firewall, WiFi) │
│ [Product Grid 4 columns]                   │
├─────────────────────────────────────────────┤
│ Trust Badges | Hotline | Footer            │
└─────────────────────────────────────────────┘
```

**Product Card Specs-First:**
```
┌─────────────────────────────────┐
│ [Image] │ Product Name          │
│         │ Part Number           │
│         │ ─────────────────    │
│         │ Ports: 24x RJ45      │
│         │ PoE: 370W           │
│         │ ─────────────────    │
│         │ [Liên hệ] CTA       │
└─────────────────────────────────┘
```
```
