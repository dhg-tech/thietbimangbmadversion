# DANH SÁCH CHỨC NĂNG WEBSITE CNTTSHOP.VN
## Mục tiêu: Mô tả chi tiết các chức năng hiện có để xây dựng website tương tự

---

## A. CẤU TRÚC LAYOUT TỔNG THỂ

Website sử dụng layout 2 cột: sidebar danh mục bên trái + nội dung chính bên phải.
 Cấu trúc trang gồm 4 phần chính: Top Bar → Header → Content → Footer.

---

## B. DANH SÁCH CHỨC NĂNG CHI TIẾT

---

### 1. TOP BAR (Thanh thông tin trên cùng)

Mô tả: Thanh ngang cố định trên cùng website, chứa thông tin doanh nghiệp và liên kết phụ.

Các thành phần:
- Hotline chính (click-to-call trên mobile)
Ý nghĩa: Tạo sự tin cậy ngay từ lần truy cập đầu tiên, cung cấp nhanh thông tin liên hệ và chính sách cho khách hàng B2B.

---

### 2. HEADER (Thanh điều hướng chính)

Mô tả: Khu vực header chính chứa logo, tìm kiếm, hotline theo bộ phận, và navigation chính.

Các thành phần:
- Logo công ty (có 2 phiên bản: desktop và mobile riêng, định dạng WebP/PNG)
- Thanh tìm kiếm sản phẩm: ô input với dropdown lọc theo danh mục (Tất cả sản phẩm / Switch / Wifi / Router / Firewall / Module quang / Load Balancing / Video Conferencing / Thiết bị IoT / Lưu trữ Storage / Máy chủ Server / Linh kiện Máy chủ / Phụ kiện mạng / Hướng dẫn cấu hình / Dịch vụ)

- Navigation chính (Main Menu): Hãng, Tin tức, Giải Pháp & Dịch Vụ, Hướng dẫn cấu hình, Kiến thức, Tài liệu, Check giá list

Ý nghĩa: Thanh tìm kiếm có dropdown lọc theo danh mục giúp khách B2B/kỹ thuật viên tìm nhanh sản phẩm trong 150K+ SKU. 

Hotline phân theo chuyên môn thể hiện năng lực tư vấn chuyên sâu.(cấu hình được ở quản trị 1 hay nhiều hotline)

---

### 3. MEGA MENU — DANH MỤC SẢN PHẨM (Sidebar trái)

Mô tả: Menu danh mục sản phẩm dạng mega menu, hiển thị dưới dạng sidebar bên trái trên trang chủ.
 Khi hover vào danh mục chính, mở ra panel hiển thị tất cả sub-category kèm icon/thumbnail của từng hãng.

Cấu trúc danh mục (Category → Sub-category theo hãng):

1. Switch (19 hãng): Cisco, HPE, Maipu, Aruba, Juniper, Allied Telesis, Meraki, Cambium, MikroTik, Arista, Fortinet, Ruckus, H3C, Unifi, Dell EMC, Teltonika, Nvidia, VSTek, DrayTek
2. Wifi - Access Point (16 hãng): Cisco, Cambium, HPE Aruba, Maipu, Fortinet, Unifi, Xirrus, Aerohive, Linksys, Ruckus, Meraki, Allied Telesis, MikroTik, Grandstream, H3C, Ruijie
3. Firewall (12 hãng): Cisco, Fortinet, Maipu, Juniper, Sophos, FortiWeb, Palo Alto, Checkpoint, Allied Telesis, FortiNAC, SonicWall, H3C
4. Router (11 hãng): Cisco, HPE, Maipu, BDCOM, Juniper, MikroTik, Allied Telesis, H3C, Teltonika, Cambium, DrayTek
5. Module Quang (24 hãng): Cisco, HPE, Maipu, Brocade, Mellanox, Fortinet, Innolight, Aruba, OEM, Juniper, Dell, Palo Alto, Huawei, Arista, F5, H3C, Allied Telesis, SonicWall, MikroTik, Handar, Inphi, Intel, Finisar, Ascent
6. Máy chủ (Server): phân theo 3 chiều:
   - Theo hãng (10): Dell, HPE, Cisco, H3C, ASUS, Lenovo, Supermicro, Intel, Fujitsu, NVIDIA
   - Theo Chassis (5): Rack 1U, Rack 2U, Rack 3U, Rack 4U, Tower
   - Theo cấu hình (5): 1 Socket, 2 Socket, 4 Socket, AMD, GPU
   - Máy trạm Workstation: Dell, ASUS
7. Thiết bị lưu trữ SAN/NAS (7): QNAP, Synology, Dell Storage, HPE Storage, IBM Storage, Cisco SAN Switch, Dell SAN Switch
8. Load Balancing (6): FortiADC, Peplink, Citrix ADC, A10 Networks, F5 Network, LoadBalancer.Org
9. Video Conferencing (3): Cisco Webex Room Kit, Cisco TelePresence SX, Polycom
10. Thiết bị IoT (7): Industrial Routers, LoRa, Industrial Computer, Industrial RTU, Zigbee, Industrial Switch, Cellular IP Modem
11. Phụ kiện máy chủ (16): Chassis, Main, RAID Controller, CPU, Heat Sink, RAM, Ổ cứng, Linh kiện HPE/Dell/IBM/Cisco/SUN, Tray, DVD, Network Module, Card HBA, GPU
12. Phụ kiện mạng (10): Vật tư cáp quang, Dây nhảy quang, Hộp phối quang ODF, Cáp quang, Converter quang, Hạt mạng RJ45, Tủ mạng/Tủ Rack, Cambium PON OLT, Maipu GPON OLT, Scodeno PON OLT

Ý nghĩa: Cho phép khách hàng duyệt sản phẩm theo 2 chiều: loại thiết bị (category) và hãng sản xuất (brand).
 Đây là mô hình navigation chuẩn cho website phân phối thiết bị B2B đa hãng. 
 Riêng danh mục Server còn phân theo chiều thứ 3 (chassis/cấu hình) vì đặc thù sản phẩm.

---

### 4. TRANG DANH MỤC HÃNG SẢN XUẤT (Brand Page)

Mô tả: Mục "Hãng" trên navigation chính liệt kê tất cả các thương hiệu đối tác, mỗi hãng có logo riêng và dẫn tới trang riêng của hãng đó.

Danh sách hãng hiển thị (25 hãng): Cisco, Cambium, MikroTik, Maipu, Allied Telesis, Teltonika, Meraki, Scodeno, Four-Faith, Poly/Polycom, Aruba, HPE, Juniper, Fortinet, H3C, Unifi, Peplink, Ruckus, Checkpoint, Palo Alto, Sophos, SonicWall, F5, LoadBalancer.Org, Nvidia

Ý nghĩa: Giúp khách hàng đã có sẵn preference về hãng truy cập nhanh toàn bộ sản phẩm của hãng đó.
 Đồng thời thể hiện tư cách đối tác chính hãng / nhà phân phối ủy quyền.

---

### 5. BANNER SLIDER (Carousel quảng cáo)

Mô tả: Khu vực banner trượt (carousel/slider) nằm trên cùng vùng content trang chủ, hiển thị các banner quảng bá.
Cần thiết kế to , rõ ràng 
Có chức năng quản trị để hiển thị 
Nội dung banner hiện tại:
- Banner quảng bá Máy chủ Server
- Banner tổng hợp sản phẩm
- Banner thông báo nhà phân phối chính thức MikroTik tại Việt Nam
- Banner Switch Cisco
- Banner Wifi Cambium
- Banner Firewall Cisco

Ý nghĩa: Đẩy mạnh các sản phẩm/dòng sản phẩm chiến lược, thông báo tin quan trọng (ví dụ trở thành nhà phân phối chính thức), và điều hướng traffic tới các danh mục trọng điểm.

---

### 6. TRANG CHỦ — HIỂN THỊ SẢN PHẨM THEO DANH MỤC

Mô tả: Trang chủ hiển thị sản phẩm theo từng danh mục (section), mỗi section gồm:
- Tiêu đề danh mục + link "Xem tất cả"
- Danh sách sub-category phía trên (dạng text link ngang)
- 1 banner quảng cáo riêng cho danh mục (bên trái hoặc bên phải)
- Grid sản phẩm: hiển thị 15-20 sản phẩm dạng card

Các section trên trang chủ (theo thứ tự): Switch → Wifi Access Point → Firewall → Router → Module Quang → Thiết bị lưu trữ SAN/NAS

Mỗi product card gồm:
- Ảnh sản phẩm (thumbnail)
- Tên sản phẩm (tiêu đề link)
- Giá: hiển thị "Liên hệ"
- Một số card có thêm tag mô tả ngắn (ví dụ: "Chịu tải 256 user, Cloud Free" hoặc "Wifi 6, hỗ trợ 512 client")

Ý nghĩa: Cho phép khách hàng xem nhanh sản phẩm nổi bật/bán chạy của từng danh mục ngay trên trang chủ mà không cần vào trang con. Banner riêng mỗi danh mục giúp highlight dòng sản phẩm chiến lược.

---

### 7. TRANG CHI TIẾT SẢN PHẨM (Product Detail Page - PDP)

Mô tả: Mỗi sản phẩm có trang riêng với URL SEO-friendly.

Các thành phần trên trang sản phẩm:
- Breadcrumb navigation (đường dẫn phân cấp)
- Ảnh sản phẩm (hỗ trợ nhiều ảnh)
- Tên sản phẩm đầy đủ (bao gồm mã Part Number)
- Giá: hiển thị "Liên hệ" (mô hình B2B, giá theo đàm phán)
- Mô tả ngắn / highlight tính năng
- Thông số kỹ thuật chi tiết (dạng bảng)
- Nội dung mô tả dài (bài viết chi tiết về sản phẩm)
- Sản phẩm liên quan / cùng danh mục

Cấu trúc URL: cnttshop.vn/{slug-san-pham}
Ví dụ: cnttshop.vn/cisco-cbs110-16t-eu, cnttshop.vn/switch-cisco-c9300-24t-a-1

Ý nghĩa: Trang sản phẩm tập trung vào thông tin kỹ thuật chi tiết — đây là nhu cầu chính của khách B2B (kỹ thuật viên, quản trị mạng, đội procurement). Mô hình giá "Liên hệ" phù hợp với B2B vì giá thay đổi theo số lượng, hợp đồng, và tier đối tác.

---

### 8. TRANG DANH MỤC SẢN PHẨM (Category Listing Page)

Mô tả: Trang liệt kê tất cả sản phẩm thuộc một danh mục hoặc sub-category.

Các thành phần:
- Tiêu đề danh mục
- Banner danh mục (nếu có)
- Bài viết giới thiệu danh mục (content SEO)
- Grid sản phẩm dạng card (ảnh + tên + giá)
- Phân trang (pagination)

Cấu trúc URL:
- Danh mục chính: cnttshop.vn/switch, cnttshop.vn/router, cnttshop.vn/firewall
- Sub-category theo hãng: cnttshop.vn/phan-phoi-switch-cisco-1111, cnttshop.vn/switch-hpe

Ý nghĩa: Trang listing là điểm đến chính từ mega menu. Bài viết giới thiệu danh mục vừa cung cấp context cho khách hàng, vừa phục vụ SEO cho các từ khóa ngành.

---

---

### 10. HỆ THỐNG BLOG / TIN TỨC

Mô tả: Hệ thống blog đa chuyên mục phục vụ content marketing.

Các chuyên mục blog:
- Tin tức: cập nhật xu hướng công nghệ mạng, sự kiện ngành
- Ưu đãi: chương trình khuyến mại, giảm giá
- Các hoạt động của công ty: team building, sự kiện nội bộ, CSR

URL: cnttshop.vn/blogs, cnttshop.vn/blogs/tin-tuc, cnttshop.vn/blogs/uu-dai

Ý nghĩa: Xây dựng authority thương hiệu, tăng trust với khách B2B, tạo nguồn traffic SEO organic từ các bài viết chuyên sâu. Mục "Hoạt động công ty" giúp nhân hóa thương hiệu và xây dựng employer branding.



### 14. GIẢI PHÁP & DỊCH VỤ (Solutions & Services)

Mô tả: Trang trình bày các giải pháp mạng trọn gói theo ngành/use case, không chỉ bán sản phẩm đơn lẻ.

URL: cnttshop.vn/dich-vu

Các giải pháp được trình bày:
- Giải pháp Wifi cho doanh nghiệp vừa và nhỏ (SMB): 50 user, 100 user, 200 user
- Giải pháp Wifi cho khách sạn, hotel, resort
- Giải pháp Wifi cho quán café, nhà hàng
- Giải pháp Wifi diện rộng cho khu công nghiệp, trường học
- Giải pháp Wifi chịu tải cao cho hội nghị, sự kiện
- Giải pháp Cisco SD-WAN
- Giải pháp Load Balancing (F5 Network)
- Giải pháp Mesh Wifi
- 10 yếu tố thiết kế mạng wifi diện rộng chuyên dụng

Ý nghĩa: Chuyển đổi từ "bán sản phẩm" sang "bán giải pháp". Khách hàng B2B thường mua theo nhu cầu (cần wifi cho 200 người trong khách sạn), không mua theo tên sản phẩm. Trang giải pháp kết nối nhu cầu thực tế với bộ sản phẩm phù hợp, rút ngắn quá trình ra quyết định.

---

### 15. TRANG GIỚI THIỆU CÔNG TY (About Us)

Mô tả: Trang chi tiết giới thiệu về công ty, lịch sử, năng lực, đối tác, và khách hàng.

URL: cnttshop.vn/gioi-thieu-cong-ty

Nội dung:
- Lịch sử thành lập (17/12/2004) và quá trình phát triển
- Tầm nhìn, sứ mệnh, slogan ("Chuyên Nghiệp - Thân Thiện")
- Ý nghĩa logo (màu xanh lá = thân thiện, công nghệ)
- Danh sách lĩnh vực chuyên môn: Network System, Security, Server, Storage, CCTV, Wifi, Conference
- Danh sách khách hàng tiêu biểu (tier-1): FPT, Viettel, VNPT, EVN, Bộ Quốc Phòng, Bộ Công An, ngân hàng, đại học...
- Mạng lưới đối tác: 50+ SI partner lớn, 600+ SMB resellers
- Hệ sinh thái sản phẩm - dịch vụ
- Con số ấn tượng: 20 năm, 150.000+ sản phẩm

Ý nghĩa: Trang About Us đặc biệt quan trọng trong B2B — khách hàng doanh nghiệp và chính phủ cần kiểm tra uy tín nhà cung cấp trước khi đặt hàng. Danh sách khách hàng tier-1 là social proof mạnh nhất.

---

### 16. CÁC TRANG CHÍNH SÁCH (Policy Pages)

Mô tả: Hệ thống 5 trang chính sách riêng biệt, mỗi trang là một bài viết chi tiết.

Các trang:
a) Hướng dẫn mua hàng: quy trình mua hàng, các bước đặt hàng
   URL: cnttshop.vn/blogs/ho-tro-khach-hang/huong-dan-mua-hang

b) Chính sách bảo hành: chính sách 12 tháng 1 đổi 1, điều kiện bảo hành
   URL: cnttshop.vn/blogs/ho-tro-khach-hang/chinh-sach-bao-hanh

c) Chính sách vận chuyển: phương thức giao hàng, phí vận chuyển, thời gian
   URL: cnttshop.vn/blogs/ho-tro-khach-hang/chinh-sach-van-chuyen

d) Chính sách thanh toán: các hình thức thanh toán chấp nhận
   URL: cnttshop.vn/blogs/ho-tro-khach-hang/chinh-sach-thanh-toan

e) Chính sách quyền riêng tư: bảo vệ dữ liệu khách hàng
   URL: cnttshop.vn/blogs/ho-tro-khach-hang/chinh-sach-ve-quyen-rieng-tu

Ý nghĩa: Đáp ứng yêu cầu pháp lý và xây dựng niềm tin. Trong B2B, chính sách bảo hành và thanh toán là yếu tố quyết định, đặc biệt với các đơn hàng giá trị lớn.

---

### 17. TRANG LIÊN HỆ (Contact Page)

Mô tả: Trang tập trung thông tin liên hệ đầy đủ.

URL: cnttshop.vn/lien-he

Nội dung:
- Địa chỉ văn phòng 
- Danh sách hotline theo bộ phận
- Form liên hệ để gửi yêu cầu
- Email, thông tin pháp lý công ty

Ý nghĩa: Điểm tiếp xúc cuối cùng trước khi khách hàng chuyển đổi (gọi điện hoặc gửi form). Việc có 2 văn phòng tại HN và HCM tạo sự yên tâm về khả năng hỗ trợ toàn quốc.
Các thông tin có thể cấu hình quản trị



### 20. RESPONSIVE DESIGN (Thiết kế đa thiết bị)

Mô tả: Website có thiết kế responsive với các yếu tố:
- Logo mobile riêng (nhỏ hơn, tối ưu cho màn hình nhỏ)
- Meta viewport tag cho mobile
- Layout tự điều chỉnh theo kích thước màn hình

Ý nghĩa: Đảm bảo trải nghiệm truy cập trên điện thoại và tablet — quan trọng vì sales field và kỹ thuật viên thường tra cứu sản phẩm khi đang ở site khách hàng.

---

### 21. SEO ON-PAGE

Mô tả: Website triển khai các kỹ thuật SEO on-page trên toàn bộ trang.

Các yếu tố SEO đã triển khai:
- URL SEO-friendly: slug tiếng Anh, không có ID số, có chứa từ khóa (ví dụ: /switch-cisco-c9300-24t-a-1)
- Title tag tối ưu cho từng trang sản phẩm (chứa Part Number + tên sản phẩm + thương hiệu)
- Alt text cho hình ảnh
- Nội dung mô tả dài trên trang danh mục (category description) phục vụ SEO
- Internal linking giữa các sản phẩm, danh mục, và bài blog
- Breadcrumb navigation trên trang sản phẩm

Ý nghĩa: SEO là kênh acquisition chính cho website B2B thiết bị mạng. Kỹ thuật viên thường Google mã sản phẩm (Part Number) khi cần mua — URL và title chứa Part Number giúp xếp hạng cao cho các từ khóa này.

---

### 22. TÍCH HỢP ĐA KÊNH (Omni-channel Integration)

Mô tả: Website liên kết tới các kênh truyền thông khác của công ty.

Các kênh:
- YouTube (@CNTTSHOP): video review sản phẩm, hướng dẫn cấu hình, unboxing
- LinkedIn (linkedin.com/in/cnttshop): content B2B, tuyển dụng, case study
- Facebook (facebook.com/CNTTShop): cộng đồng, tin tức, tương tác
- Twitter/X (@cnttshop_vn): cập nhật nhanh

Ý nghĩa: Mỗi kênh phục vụ một mục đích khác nhau trong customer journey. YouTube cho giai đoạn research, LinkedIn cho B2B decision makers, Facebook cho cộng đồng rộng.

---

### 23. CLICK-TO-CALL (Gọi điện trực tiếp)

Mô tả: Tất cả số hotline trên website đều sử dụng thẻ <a href="tel:..."> cho phép click để gọi trực tiếp trên mobile.

Ý nghĩa: Rút ngắn tối đa hành trình chuyển đổi trên mobile — khách hàng chỉ cần 1 chạm để gọi tư vấn. Đặc biệt hiệu quả với traffic mobile (ước tính 50-60% traffic).

---

## C. TỔNG HỢP CÁC TRANG CHÍNH CỦA WEBSITE

| STT | Trang | URL Pattern | Mục đích |
|-----|-------|-------------|----------|
| 1 | Trang chủ | / | Giới thiệu tổng quan, sản phẩm nổi bật theo danh mục |
| 2 | Trang danh mục | /switch, /router, /firewall... | Liệt kê sản phẩm theo loại |
| 3 | Trang sub-category | /phan-phoi-switch-cisco-1111 | Sản phẩm theo hãng trong danh mục |
| 4 | Trang sản phẩm | /{slug-san-pham} | Chi tiết sản phẩm, thông số kỹ thuật |
| 5 | Giới thiệu | /gioi-thieu-cong-ty | Thông tin công ty, khách hàng, đối tác |
| 6 | Blog/Tin tức | /blogs, /blogs/tin-tuc | Bài viết tin tức ngành |
| 7 | Giải pháp & Dịch vụ | /dich-vu | Giải pháp theo use case |
| 8 | Chính sách (5 trang) | /blogs/ho-tro-khach-hang/... | Bảo hành, vận chuyển, thanh toán... |
| 9 | Liên hệ | /lien-he | Form liên hệ, địa chỉ, hotline |

---

## D. CÁC THÀNH PHẦN KỸ THUẬT ĐÁNG CHÚ Ý

1. Hình ảnh: sử dụng WebP cho logo, JPG/PNG cho sản phẩm. Có ảnh placeholder mặc định (default-img-home.jpg) khi chưa có ảnh thực.
2. Tracking: Facebook Pixel (noscript + script).
3. Font/Branding: Màu chủ đạo xanh lá cây, logo 2 phiên bản (desktop/mobile).
4. URL: SEO-friendly, slug tiếng Anh, không có .html, cấu trúc phẳng (flat URL).
5. Hosting: Domain .vn, SSL (HTTPS).
6. Sitemap: Có tổ chức pages phân trang (/pages?id=1).

---

*Tài liệu phân tích tính năng — CNTTShop.vn — Phục vụ xây dựng website tương tự*
