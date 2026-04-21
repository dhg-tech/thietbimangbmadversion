# Theo dõi câu hỏi: Website CNTTSHOP - Công Ty TNHH Lâm Trường Vinh
**Ngày tạo:** 2026-04-13 | **Nguồn:** BA Research + AI Domain Knowledge + Feature List cnttshop

## 🔎 Phân tích sơ bộ
> **Vấn đề cốt lõi:** Xây dựng mới website thương mại điện tử B2B/B2C bán thiết bị mạng (switch, router, firewall, AP wifi...) — thuộc dự án **Greenfield** (chưa rõ hệ thống cũ đang dùng).
> **Ambiguity Zones:** (1) Chưa xác nhận có hệ thống quản lý tồn kho/CRM/ERP nội bộ không — cần tích hợp hay xây mới toàn bộ? (2) Quy trình đặt hàng, thanh toán, giao hàng hiện tại chưa mô tả rõ. (3) Chưa rõ đối thủ cạnh tranh trực tiếp trên thị trường Việt Nam.
> **Rủi ro bỏ sót:** Quy trình báo giá B2B (RFQ), tích hợp kho vận/đối tác giao hàng, yêu cầu xuất hóa đơn GTGT, quản lý công nợ — các bước này có trong thực tế nhưng chưa thấy mô tả.
> *(Rebuild/Greenfield: **Chưa xác định** — cần hỏi để phân loại; nếu có hệ thống cũ → kích hoạt PHẦN 1.2B)*

---

## PHẦN 1.1 — Vấn đề & Mục đích
| ID | Mục | Câu hỏi | Loại | Status |
|:--|:--|:--|:--|:--:|
| 1.1-01 | Mục đích | Website cnttshop.vn mới được xây dựng với mục tiêu chính là gì — để thay thế website cũ, mở rộng kênh bán, hay phục vụ truyền thông thương hiệu? | KHÁM PHÁ | ⬜ |
| 1.1-02 | Mô hình kinh doanh | Công ty TNHH Lâm Trường Vinh hiện tại bán hàng chủ yếu qua kênh nào — trực tiếp (cửa hàng/call center), qua đại lý, hay qua website? Tỷ trọng doanh thu từng kênh? | KHÁM PHÁ | ⬜ |
| 1.1-03 | Đặc điểm sản phẩm | Các sản phẩm chính là thiết bị mạng (switch, router, firewall, AP wifi, load balancer…) — khách hàng mua với mục đích gì chủ yếu: dự án mới, mở rộng hệ thống hiện có, hay thay thế thiết bị cũ? | KHÁM PHÁ | ⬜ |
| 1.1-04 | Vấn đề high level | Thách thức lớn nhất hiện nay khi bán thiết bị mạng là gì — khách hàng không tìm được sản phẩm, không biết tư vấn kỹ thuật, hay quy trình đặt hàng/báo giá quá chậm? | KHÁM PHÁ | ⬜ |
| 1.1-05 | KPI | Ban lãnh đạo kỳ vọng website mới cải thiện chỉ số nào cụ thể — số đơn hàng online, tỷ lệ chuyển đổi, thời gian phục vụ khách, hay doanh thu? | KHÁM PHÁ | ⬜ |

---

## PHẦN 1.2 — Hệ thống hiện tại *(chưa xác nhận — hỏi để phân loại)*
| ID | Mục | Câu hỏi | Loại | Status |
|:--|:--|:--|:--|:--:|
| 1.2-01 | Hệ thống đang dùng | Ngoài website cnttshop.vn hiện tại, công ty có đang dùng phần mềm quản lý nào khác không — CRM, ERP, phần mềm kế toán, hay phần mềm quản lý kho hàng? | KHÁM PHÁ | ⬜ |
| 1.2-02 | Tính năng hiện có | Website hiện tại có những tính năng nào — xem sản phẩm, giỏ hàng, đặt hàng online, thanh toán trực tuyến, hay chỉ là trang giới thiệu (catalog)? | KHÁM PHÁ | ⬜ |
| 1.2-03 | Người dùng | Ai là người dùng chính của website — khách hàng B2B (doanh nghiệp, kỹ thuật viên mạng), khách hàng B2C (cá nhân), hay cả hai? Tỷ lệ ước tính? | KHÁM PHÁ | ⬜ |
| 1.2-04 | Bất cập | Website hiện tại có vấn đề gì — tốc độ chậm, không hiển thị đúng tồn kho, không tương thích mobile, hay thiếu tính năng nào đó mà khách hàng thường phàn nàn? | KHÁM PHÁ | ⬜ |

---

## PHẦN 1.2B — Hệ thống hiện tại (Deepdive) *(KÍCH HOẠT KHI xác nhận có hệ thống cũ / phần mềm đang dùng)*
> ⚠️ **Chưa kích hoạt** — cần xác nhận ở PHẦN 1.2 trước. Nếu có hệ thống cũ → đọc `resources/ba-existing-system-deepdive.md` và bổ sung nhóm A–F.

---

## PHẦN 1.3 — Quy trình & Công việc

### A — Stakeholder đủ chưa
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 1.3A-01 | Ai là người ra quyết định cuối cùng cho dự án website này — Giám đốc, Trưởng phòng kinh doanh, hay ai khác? | KHÁM PHÁ | ⬜ |
| 1.3A-02 | Ai sẽ là người quản lý vận hành website sau khi go-live — nhân viên marketing, IT, hay bộ phận nào? | KHÁM PHÁ | ⬜ |
| 1.3A-03 | Ai trực tiếp tư vấn bán hàng cho khách trên website — nhân viên sales, kỹ thuật viên, hay chatbot tự động? | KHÁM PHÁ | ⬜ |

### B — Vòng đời thực thể chính
| ID | Thực thể | Câu hỏi | Loại | Status |
|:--|:--|:--|:--|:--:|
| 1.3B-01 | **Sản phẩm** — Vòng đời sản phẩm (từ lúc thêm vào danh mục → ngừng kinh doanh) có những trạng thái nào? VD: Đang bán, Hết hàng, Ngừng sản xuất, Sắp ra mắt? | KHÁM PHÁ | ⬜ |
| 1.3B-02 | **Đơn hàng** — Đơn hàng từ website trải qua những trạng thái nào (Chờ xác nhận → Đang xử lý → Đang giao → Đã giao → Hoàn thành/Hủy)? Có trạng thái nào đặc biệt không — chờ đặt hàng, chờ báo giá? | KHÁM PHÁ | ⬜ |
| 1.3B-03 | **Khách hàng** — Có phân loại khách hàng không — khách lẻ (B2C) vs. khách doanh nghiệp (B2B) với chính sách giá khác nhau? | KHÁM PHÁ | ⬜ |

### C — Chi tiết quy trình từng bước *(theo feature list cnttshop)*
| ID | Quy trình | Câu hỏi | Loại | Status |
|:--|:--|:--|:--|:--:|
| 1.3C-01 | **Tìm kiếm sản phẩm** | Khách hàng hiện tại tìm sản phẩm thiết bị mạng như thế nào — qua tên hãng (Cisco, HPE…), qua loại thiết bị (switch 48 port, router VPN…), hay qua nhu cầu (wifi cho văn phòng 50 người)? | KHÁM PHÁ | ⬜ |
| 1.3C-02 | **So sánh sản phẩm** | Tính năng so sánh sản phẩm cạnh nhau (Compare) — có cần thiết không? Khách hàng thường so sánh những thông số kỹ thuật nào — port count, throughput, PoE, Layer 2/3? | KHÁM PHÁ | ⬜ |
| 1.3C-03 | **Yêu cầu báo giá (RFQ)** | Khách B2B thường không mua ngay mà yêu cầu báo giá. Quy trình báo giá hiện tại như thế nào — khách gửi email/call, nhân viên tạo báo giá thủ công trên Excel? Có cần tính năng tạo Quote tự động không? | KHÁM PHÁ | ⬜ |
| 1.3C-04 | **Giỏ hàng & Đặt hàng** | Khách có thể đặt hàng trực tiếp trên website với thanh toán online không, hay chỉ gửi yêu cầu để nhân viên gọi lại xác nhận? Nếu có thanh toán online — dùng cổng thanh toán nào (VNPay, MoMo, chuyển khoản)? | KHÁM PHÁ | ⬜ |
| 1.3C-05 | **Quản lý tồn kho** | Hệ thống có tự động cập nhật tồn kho khi có đơn đặt hàng không — hay nhân viên cập nhật thủ công? Sản phẩm "sắp hết hàng" thì ngưỡng là bao nhiêu? | KHÁM PHÁ | ⬜ |
| 1.3C-06 | **Giao hàng** | Đơn hàng được giao như thế nào — công ty tự giao, dùng đơn vị vận chuyển (GHTK, Viettel Post, GHN), hay khách nhận tại kho? Ai chịu phí ship? | KHÁM PHÁ | ⬜ |
| 1.3C-07 | **Hóa đơn GTGT** | Khách hàng có yêu cầu xuất hóa đơn GTGT không? Quy trình xuất hóa đơn hiện tại thế nào — tự động từ website hay nhân viên tạo thủ công? | KHÁM PHÁ | ⬜ |
| 1.3C-08 | **Tư vấn kỹ thuật** | Khi khách hàng cần tư vấn kỹ thuật (ví dụ: chọn switch nào cho hệ thống 100 AP), hiện tại làm như thế nào — hotline, Zalo, hay form liên hệ? | KHÁM PHÁ | ⬜ |
| 1.3C-09 | **Templates & Biểu mẫu** | Công ty có mẫu báo giá, mẫu hợp đồng, hay mẫu đề xuất kỹ thuật nào đang dùng không? **Xin mẫu** các biểu mẫu này. | XÁC NHẬN | ⬜ |
| 1.3C-10 | **Báo cáo** | Hiện tại có những báo cáo nào — doanh thu theo sản phẩm, tồn kho, khách hàng? **Xin mẫu** các báo cáo này. | XÁC NHẬN | ⬜ |

---

## PHẦN 1.4 — Tác động thay đổi
| Chiều | Câu hỏi | Ghi chú | Status |
|:--|:--|:--|:--:|
| **Quy trình** | Website mới có thay đổi hoàn toàn cách nhân viên sales đang tư vấn và xử lý đơn hàng không? Hay họ vẫn xử lý thủ công và website chỉ là kênh tiếp cận? | As-is vs To-be | ⬜ |
| **Tích hợp** | Website mới có cần kết nối với phần mềm kế toán, kho hàng, hay CRM hiện tại không? Hay đây là hệ thống độc lập? | Touchpoints | ⬜ |
| **Dữ liệu** | Dữ liệu sản phẩm hiện tại (tên, giá, mô tả, hình ảnh) đang ở đâu — trong website cũ, file Excel, hay nhà cung cấp cung cấp? Cần migrate không? | Xin schema/mẫu | ⬜ |
| **Con người** | Ai trong tổ chức sẽ gặp khó khăn nhất khi chuyển sang website mới — nhân viên sales, kỹ thuật viên, hay admin quản lý nội dung? | Stakeholder mgmt | ⬜ |
| **Pháp lý** | Có quy định nào liên quan đến website thương mại điện tử cần tuân thủ không — thông tin công ty trên website, bảo mật dữ liệu khách hàng, hay hợp đồng điện tử? | Compliance | ⬜ |

---

## PHẦN 2 — Hiện trạng bên ngoài (Đối thủ & Thị trường)
> ⚠️ **Research trước (web) rồi mới hỏi — không hỏi chung chung.**

### 2.1 Có đối thủ *(xác nhận từ stakeholder)*
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 2.1-01 | Theo anh/chị, các website bán thiết bị mạng cạnh tranh trực tiếp với CNTTSHOP là những trang nào trên thị trường Việt Nam? (Ví dụ: anchamay.vn, sieuthimang.vn, vntek.vn…)? | KHÁM PHÁ | ⬜ |
| 2.1-02 | *[Sau khi research]* Tôi thấy [đối thủ X] có tính năng [Y] — cho phép so sánh sản phẩm kỹ thuật cạnh nhau / tích hợp báo giá tự động. Anh/chị có biết không? Có muốn có tương tự không? | XÁC NHẬN | ⬜ |
| 2.1-03 | *[Sau khi research]* [Đối thủ X] được khách hàng đánh giá tốt về [điểm A] nhưng phàn nàn về [điểm B]. Anh/chị có thấy điều này không? Đây có phải cơ hội cho CNTTSHOP không? | XÁC NHẬN | ⬜ |
| 2.1-04 | Khách hàng khi so sánh CNTTSHOP với đối thủ thường nói gì — giá cao hơn, giao hàng chậm, hay ít sản phẩm hơn? Anh/chị muốn cải thiện điểm nào? | KHÁM PHÁ | ⬜ |

### 2.2 Thị trường *(nếu chưa xác định đối thủ rõ)*
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 2.2-01 | Tại sao thời điểm này là thời điểm phù hợp để đầu tư website mới — thị trường thiết bị mạng đang tăng trưởng, công ty mở rộng kênh bán, hay đối thủ đang chiếm thị phần? | KHÁM PHÁ | ⬜ |
| 2.2-02 | Tôi thấy trên thị trường có xu hướng khách hàng B2B muốn tra cứu kỹ thuật và báo giá online trước khi gặp nhân viên. Anh/chị có thấy điều này không? | XÁC NHẬN | ⬜ |
| 2.2-03 | Các PM thương mại điện tử tương tự (Shopee/Lazada cho B2B, các trang chuyên trái) có tính năng nào mà anh/chị ấn tượng và muốn có trên CNTTSHOP không? | KHÁM PHÁ | ⬜ |

---

## PHẦN 3 — Nhu cầu tương lai
| ID | Mục | Câu hỏi | Loại | Status |
|:--|:--|:--|:--|:--:|
| 3.1-01 | Kế hoạch phát triển | Trong 1–3 năm tới, công ty có kế hoạch mở thêm chi nhánh, mở rộng dòng sản phẩm (VD: camera, server, cloud), hay phân phối qua thêm kênh (Shopee, Lazada) không? Website cần hỗ trợ điều này sẵn không? | KHÁM PHÁ | ⬜ |
| 3.1-02 | Khách hàng mục tiêu | KH mục tiêu có thay đổi không — hiện chủ yếu khách HN/TP.HCM, sau có muốn vươn ra khách tỉnh, khách nước ngoài (dự án overseas) không? | KHÁM PHÁ | ⬜ |
| 3.2-01 | Ưu tiên MVP | Trong tất cả các tính năng website mới, nếu chỉ chọn 3 tính năng cho giai đoạn đầu (MVP), anh/chị sẽ chọn gì? Vấn đề nào cần giải quyết trước nhất? | KHÁM PHÁ | ⬜ |
| 3.2-02 | Must-have vs Nice-to-have | Tính năng nào là "bắt buộc phải có" so với "có thì tốt nhưng không ảnh hưởng đến thành công"? VD: thanh toán online, so sánh sản phẩm, báo giá tự động? | KHÁM PHÁ | ⬜ |

---

## PHẦN 4 — Tính năng cần thiết
> **Nguyên tắc:** Hỏi hiện trạng & pain points → Suy ra tính năng. Không hỏi trực tiếp "có cần không".

### 4.1 Module Quản lý sản phẩm (Catalog)
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.1-01 | Hiện trạng | Danh sách sản phẩm (tên, giá, mô tả kỹ thuật, hình ảnh) hiện đang quản lý ở đâu — trong website cũ, file Excel, hay phần mềm khác? | KHÁM PHÁ | ⬜ |
| 4.1-02 | Pain point | Vấn đề lớn nhất khi quản lý danh mục sản phẩm là gì — cập nhật giá chậm khi nhà cung cấp thay đổi, hình ảnh thiếu/chất lượng kém, hay mô tả kỹ thuật quá ngắn? | KHÁM PHÁ | ⬜ |
| 4.1-03 | Số lượng | Hiện tại có khoảng bao nhiêu SKU (Stock Keeping Unit)? Dự kiến tăng trưởng bao nhiêu sản phẩm mới mỗi năm? | KHÁM PHÁ | ⬜ |
| 4.1-04 | Phân loại | Việc phân loại sản phẩm theo 2 chiều (Category + Brand) như website hiện tại có đáp ứng đủ chưa? Có cần thêm chiều phân loại nào khác không — theo tầng Layer (L2/L3), theo tính năng (PoE, managed/unmanaged)? | KHÁM PHÁ | ⬜ |

### 4.2 Module Tìm kiếm & Filter
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.2-01 | Hiện trạng | Khách hàng hiện tại tìm sản phẩm chủ yếu qua thanh tìm kiếm (text) hay qua danh mục cố định (category/brand sidebar)? Tỷ lệ? | KHÁM PHÁ | ⬜ |
| 4.2-02 | Pain point | Tính năng filter hiện tại có đủ không — VD: lọc theo giá, theo số port, theo hãng, theo tình trạng (còn hàng/hết hàng)? Khách thường phàn nàn gì? | KHÁM PHÁ | ⬜ |
| 4.2-03 | Search | Có cần tìm kiếm theo thông số kỹ thuật không — VD: "switch 48 port PoE gigabit" — tìm theo từ khóa kỹ thuật, không chỉ theo tên sản phẩm? | KHÁM PHÁ | ⬜ |

### 4.3 Module So sánh sản phẩm (Compare)
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.3-01 | Use case | Tính năng so sánh sản phẩm cạnh nhau (Compare) — khách hàng thường dùng để so sánh những thông số nào — số port, throughput, tính năng Layer, công suất PoE, bảo hành? | KHÁM PHÁ | ⬜ |
| 4.3-02 | Stakeholder | Ai là người cần xem kết quả so sánh — khách hàng tự so sánh online, hay nhân viên sales dùng để tư vấn khách? | KHÁM PHÁ | ⬜ |
| 4.3-03 | Edge case | Có khi nào khách muốn so sánh sản phẩm khác hãng nhưng cùng loại không (VD: Cisco vs HPE)? Có cần tính năng này không? | KHÁM PHÁ | ⬜ |

### 4.4 Module Giỏ hàng & Đặt hàng
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.4-01 | Happy path | Khi khách đặt hàng online thành công, quy trình tiếp theo là gì — nhân viên gọi xác nhận, gửi email báo giá, hay tự động tạo đơn? | KHÁM PHÁ | ⬜ |
| 4.4-02 | Negative path | Điều kiện nào khiến đơn hàng bị từ chối hoặc tạm ngưng — hết hàng, khách chưa đăng ký, đơn > ngưỡng giá trị cần phê duyệt, hay khách nợ công nợ? | KHÁM PHÁ | ⬜ |
| 4.4-03 | Validation | Dữ liệu đặt hàng có ràng buộc gì không — số điện thoại VN định dạng +84, email hợp lệ, địa chỉ giao hàng bắt buộc? | KHÁM PHÁ | ⬜ |
| 4.4-04 | Tracking | Khách hàng có cần theo dõi trạng thái đơn hàng không — trạng thái hiện tại (Chờ xác nhận → Đang xử lý → Đã giao)? | KHÁM PHÁ | ⬜ |

### 4.5 Module Báo giá (RFQ / Quote)
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.5-01 | Pain point | Với khách B2B mua sỉ, quy trình báo giá hiện tại là gì — khách gửi email/call, nhân viên báo giá thủ công bằng Excel? Mất bao lâu từ lúc khách hỏi đến lúc gửi báo giá? | KHÁM PHÁ | ⬜ |
| 4.5-02 | Tự động hóa | Có muốn tính năng tạo báo giá tự động từ giỏ hàng — khách chọn sản phẩm, hệ thống tính giá sỉ, gửi email báo giá cho khách không? | KHÁM PHÁ | ⬜ |
| 4.5-03 | Business rule | Giá báo giá B2B có khác giá bán lẻ không — có công thức tính giá sỉ theo số lượng, theo khách VIP, hay theo hợp đồng框架 không? | KHÁM PHÁ | ⬜ |

### 4.6 Module Thanh toán
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.6-01 | Cổng thanh toán | Anh/chị muốn tích hợp những cổng thanh toán nào — VNPay, MoMo, ZaloPay, chuyển khoản trực tiếp, hay COD? | KHÁM PHÁ | ⬜ |
| 4.6-02 | Khách B2B | Khách B2B (doanh nghiệp) có thường thanh toán qua chuyển khoản với thời hạn công nợ không — cần hỗ trợ thanh toán công nợ, ghi nhận công nợ trên hệ thống không? | KHÁM PHÁ | ⬜ |

### 4.7 Module Giao hàng & Vận chuyển
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.7-01 | Đơn vị vận chuyển | Công ty có đang dùng dịch vụ vận chuyển nào — GHTK, Viettel Post, GHN, Giao hàng nhanh, hay tự giao? Có muốn tích hợp API vận chuyển trên website không? | KHÁM PHÁ | ⬜ |
| 4.7-02 | Phí ship | Phí giao hàng hiện tại tính như thế nào — miễn phí khi đơn > X đồng, tính theo cân nặng/kích thước, hay khách tự trả? | KHÁM PHÁ | ⬜ |
| 4.7-03 | Tracking vận chuyển | Khách hàng có cần xem trạng thái giao hàng trên website không — kết nối với API tracking của đơn vị vận chuyển? | KHÁM PHÁ | ⬜ |

### 4.8 Module Hỗ trợ khách hàng
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 4.8-01 | Kênh hỗ trợ | Hiện tại khách hàng liên hệ hỗ trợ qua kênh nào — hotline, Zalo, email, hay form trên website? | KHÁM PHÁ | ⬜ |
| 4.8-02 | Tư vấn kỹ thuật | Khi khách cần tư vấn kỹ thuật (chọn thiết bị cho dự án), quy trình hiện tại là gì — gọi hotline, nhắn Zalo, hay gửi form? Có cần tính năng tạo ticket tư vấn kỹ thuật trên website không? | KHÁM PHÁ | ⬜ |
| 4.8-03 | Chat | Có cần tích hợp chat trực tuyến (Live chat, Zalo OA, Facebook Messenger) trên website không? | KHÁM PHÁ | ⬜ |

---

## PHẦN 5 — Tích hợp & Đồng bộ dữ liệu
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 5.1-01 | Hệ thống nội bộ | Ngoài website, công ty có dùng phần mềm nào để quản lý không — phần mềm kế toán (MISA, Fast, AccOnline), phần mềm kho hàng, CRM, hay ERP? | KHÁM PHÁ | ⬜ |
| 5.1-02 | Cần tích hợp | Website mới có cần kết nối với phần mềm nào để đồng bộ dữ liệu không — đồng bộ tồn kho, đồng bộ đơn hàng, đồng bộ khách hàng? | KHÁM PHÁ | ⬜ |
| 5.1-03 | Đối tác | Công ty có làm việc với đối tác nào cần tích hợp API không — nhà cung cấp thiết bị (để cập nhật giá/tồn kho tự động), đơn vị vận chuyển, hay cổng thanh toán? | KHÁM PHÁ | ⬜ |
| 5.2-01 | Import dữ liệu | Dữ liệu sản phẩm hiện tại có bao nhiêu sản phẩm? Định dạng hiện tại là gì — file Excel, database website cũ, hay JSON/XML? Chất lượng dữ liệu có vấn đề gì — trùng lặp, thiếu hình ảnh, mô tả ngắn? | KHÁM PHÁ | ⬜ |
| 5.2-02 | Xin mẫu | **Xin file mẫu** dữ liệu sản phẩm hiện tại (Excel, CSV, JSON) — để xác định schema và mapping cho migration. | XÁC NHẬN | ⬜ |

---

## PHẦN 6 — Yêu cầu kỹ thuật

### 6.1 Hạ tầng & Deployment
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 6.1-01 | Nơi triển khai | Mong muốn triển khai website ở đâu — hosting Việt Nam (VD: Vinahost, PAAS), cloud AWS/Azure/GCP, hay server riêng? | KHÁM PHÁ | ⬜ |
| 6.1-02 | Backup | Có yêu cầu backup dữ liệu không — tần suất, giữ lại bao lâu? | KHÁM PHÁ | ⬜ |
| 6.1-03 | Disaster recovery | Có yêu cầu khôi phục dịch vụ khi sự cố (RTO/RPO) không? | KHÁM PHÁ | ⬜ |

### 6.2 Người dùng & Quyền truy cập
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 6.2-01 | Số lượng user | Ước tính bao nhiêu người dùng đồng thời trên website — khách vãng lai (anonymous) và khách đã đăng ký (registered)? | KHÁM PHÁ | ⬜ |
| 6.2-02 | Phân quyền | Có cần phân quyền nội bộ không — admin quản lý nội dung, nhân viên sales xem đơn hàng, kỹ thuật viên quản lý sản phẩm? | KHÁM PHÁ | ⬜ |
| 6.2-03 | Mobile | Website có cần responsive đầy đủ trên mobile không? Có cần App native (iOS/Android) hay web mobile là đủ? | KHÁM PHÁ | ⬜ |

### 6.3 Giao diện & Branding
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 6.3-01 | Branding | Có logo, bộ màu thương hiệu, style guide hiện tại không? **Xin file logo, bộ màu** để áp dụng cho website mới. | XÁC NHẬN | ⬜ |
| 6.3-02 | Đa ngôn ngữ | Có cần hỗ trợ đa ngôn ngữ (tiếng Việt + tiếng Anh) không? | KHÁM PHÁ | ⬜ |

### 6.4 NFR — Yêu cầu phi chức năng *(theo checklist 6.4)*
> ⚠️ **Chỉ ghi chỉ số định lượng khi stakeholder đã xác nhận — không tự gán mặc định.**

| ID | Nhóm NFR | Câu hỏi | Loại | Status |
|:--|:--|:--|:--|:--:|
| NFR-01 | **Hiệu năng — Mức tải** | Số người dùng đồng thời / số giao dịch trên giờ ngày cao điểm dự kiến là bao nhiêu? Có mùa/sự kiện đặc biệt không (VD: đầu năm ngân sách dự án)? | KHÁM PHÁ | ⬜ |
| NFR-02 | **Hiệu năng — Phản hồi** | Với thao tác tìm kiếm sản phẩm hoặc thêm vào giỏ hàng, thời gian phản hồi tối đa chấp nhận được là bao lâu? | KHÁM PHÁ | ⬜ |
| NFR-03 | **Sẵn sàng** | Website cần sẵn sàng trong khung giờ nào — 24/7 hay giờ hành chính? Có cửa sổ bảo trì định kỳ không? | KHÁM PHÁ | ⬜ |
| NFR-04 | **Bảo mật** | Website có lưu trữ dữ liệu nhạy cảm nào (thông tin khách hàng, thanh toán) cần mã hóa không? Có yêu cầu bảo mật đặc biệt nào không? | KHÁM PHÁ | ⬜ |
| NFR-05 | **Mở rộng** | Trong 1–3 năm, quy mô sản phẩm, khách hàng, chi nhánh dự kiến tăng thế nào? Có cần thiết kế multi-tenant / đa chi nhánh không? | KHÁM PHÁ | ⬜ |
| NFR-06 | **Triển khai** | Tần suất release mong muốn — cập nhật nội dung sản phẩm mới, sửa lỗi? Có cần zero-downtime deploy không? | KHÁM PHÁ | ⬜ |
| NFR-07 | **Người dùng** | Người dùng website có cần đào tạo kỹ thuật không — website có phức tạp không, hay khách hàng tự dùng được? | KHÁM PHÁ | ⬜ |
| NFR-08 | **Ưu tiên NFR MVP** | Trong các nhóm NFR trên, nhóm nào là **Must-have** cho MVP, nhóm nào có thể hoãn lại sau? | KHÁM PHÁ | ⬜ |

---

## PHẦN 7 — Báo cáo & Thiết kế dữ liệu
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 7.1-01 | Danh sách báo cáo | Hiện tại công ty có những báo cáo nào — doanh thu theo sản phẩm/thương hiệu, tồn kho, báo cáo khách hàng mới? | KHÁM PHÁ | ⬜ |
| 7.1-02 | Mẫu báo cáo | **Xin mẫu** tất cả các báo cáo hiện tại (Excel, PDF). | XÁC NHẬN | ⬜ |
| 7.2-01 | Chi tiết báo cáo | Với báo cáo [tên], dữ liệu lấy từ đâu — từ website, từ phần mềm kế toán, hay file Excel? Báo cáo có những cột gì? **Xin file mẫu.** | XÁC NHẬN | ⬜ |
| 7.2-02 | Công thức tính | Các chỉ số trên báo cáo được tính như thế nào — VD: doanh thu = đơn hàng đã giao × giá bán, tỷ lệ chuyển đổi = đơn hàng / lượt truy cập? Ghi chi tiết công thức. | XÁC NHẬN | ⬜ |
| 7.3-01 | Entity chính | Từ góc nhìn nghiệp vụ, các thực thể chính cần quản lý là: **Sản phẩm (Product)**, **Khách hàng (Customer)**, **Đơn hàng (Order)** — đã đủ chưa? Có thực thể nào khác không — Nhà cung cấp, Nhân viên, Báo giá (Quote), Đơn vị vận chuyển? | KHÁM PHÁ | ⬜ |
| 7.3-02 | Entity chính | Mối quan hệ giữa các thực thể — VD: 1 Khách hàng có nhiều Đơn hàng, 1 Đơn hàng có nhiều Sản phẩm, 1 Sản phẩm thuộc nhiều Hãng (Brand)? | KHÁM PHÁ | ⬜ |
| 7.4-01 | Dashboard | Có cần dashboard tổng quan trên website không — hiển thị số đơn hàng hôm nay, tồn kho thấp, doanh thu? Đối tượng xem là ai — admin, ban lãnh đạo? | KHÁM PHÁ | ⬜ |

---

## PHẦN 8 — Ngân sách & Thời gian
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 8.1-01 | Ngân sách | Ngân sách dự kiến cho dự án website mới là bao nhiêu? Có bao gồm chi phí hosting/maintenance hàng năm không? | KHÁM PHÁ | ⬜ |
| 8.1-02 | Phân giai đoạn | Ngân sách có chia theo giai đoạn không — giai đoạn 1 (MVP website cơ bản), giai đoạn 2 (tích hợp thanh toán/kho)? | KHÁM PHÁ | ⬜ |
| 8.2-01 | Go-live | Khi nào công ty mong muốn website mới đi vào hoạt động? Có deadline cứng nào không — VD: trước mùa dự án cuối năm, khai trương chi nhánh mới? | KHÁM PHÁ | ⬜ |
| 8.2-02 | MVP | Giai đoạn 1 (MVP) cần có những tính năng cốt lõi nào — xem sản phẩm + đặt hàng cơ bản, hay đủ để thay thế website hiện tại? | KHÁM PHÁ | ⬜ |
| 8.3-01 | PM phía khách | Có người phụ trách chính dự án từ phía khách hàng không — người có quyền ra quyết định và sắp xếp thời gian họp? | KHÁM PHÁ | ⬜ |
| 8.3-02 | Kênh liên lạc | Kênh liên lạc chính trong quá trình dự án là gì — email, Zalo, Teams? Tần suất họp cập nhật tiến độ? | KHÁM PHÁ | ⬜ |

---

## PHẦN 9 — Bổ sung

### 9.1 Tính năng đặc thù ngành thiết bị mạng
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 9.1-01 | Thông số kỹ thuật | Các sản phẩm thiết bị mạng có thông số kỹ thuật phức tạp (số port, VLAN, throughput, PoE wattage…). Có cần tính năng cho khách tải datasheet PDF, xem spec sheet chi tiết không? | KHÁM PHÁ | ⬜ |
| 9.1-02 | Hỗ trợ sau bán | Sau khi bán thiết bị, có cần tính năng quản lý bảo hành, khai báo RMA (return merchandise authorization), hay theo dõi serial number không? | KHÁM PHÁ | ⬜ |
| 9.1-03 | Dự án & BOQ | Khách B2B (đặc biệt là các công ty IT, tích hợp) thường gửi BOQ (Bill of Quantities — danh sách thiết bị dự án). Website có cần hỗ trợ khách tải lên BOQ để báo giá nhanh không? | KHÁM PHÁ | ⬜ |
| 9.1-04 | Chứng chỉ | Công ty có cần hiển thị chứng chỉ đại lý (Authorized Reseller) của các hãng (Cisco, HPE, Fortinet…) trên website không — để tạo uy tín B2B? | KHÁM PHÁ | ⬜ |

### 9.2 Training & Hỗ trợ
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 9.2-01 | Training | Cần training cho nhân viên quản lý nội dung website (thêm sản phẩm, cập nhật giá) như thế nào — tài liệu hướng dẫn, video, hay buổi đào tạo trực tiếp? | KHÁM PHÁ | ⬜ |
| 9.2-02 | Hỗ trợ sau go-live | Sau khi website đi vào hoạt động, có cần bộ phận hỗ trợ kỹ thuật không — bảo trì, sửa lỗi, cập nhật tính năng mới? | KHÁM PHÁ | ⬜ |

### 9.3 Mở rộng tương lai
| ID | Câu hỏi | Loại | Status |
|:--|:--|:--|:--:|
| 9.3-01 | Kênh bán khác | Công ty có kế hoạch bán trên các sàn TMĐT (Shopee, Lazada, Tiki) không? Website có cần kết nối đồng bộ tồn kho/giá với các sàn này không? | KHÁM PHÁ | ⬜ |
| 9.3-02 | Multi-branch | Có kế hoạch mở chi nhánh khác không — mỗi chi nhánh có kho riêng, nhân viên riêng, cần quản lý tồn kho theo chi nhánh không? | KHÁM PHÁ | ⬜ |
| 9.3-03 | Scale | Dự kiến quy mô trong 1–3 năm tới — số lượng SKU, số khách hàng đăng ký, số đơn hàng/tháng? | KHÁM PHÁ | ⬜ |

---
⬜ Chờ xác nhận | ✅ Đã xác nhận

## 💡 Lưu ý khi phỏng vấn
> **Về domain thiết bị mạng:** Khách hàng B2B trong ngành này thường là kỹ thuật viên mạng hoặc quản lý IT của doanh nghiệp — họ quan tâm nhiều đến thông số kỹ thuật (spec sheet, datasheet), khả năng tương thích với hệ thống hiện có, và uy tín của nhà cung cấp (chứng chỉ đại lý). Giá không phải yếu tố duy nhất quyết định mua hàng.
>
> **Về pain point đặc thù:** (1) Tồn kho thiết bị mạng thường phức tạp — nhiều biến thể (PoE/non-PoE, SFP/copper, Lite/Licensed), cập nhật tồn kho chính xác rất khó. (2) Khách B2B cần báo giá chi tiết kèm spec và lead time — không mua "mù" online. (3) Quy trình bảo hành/thay thế thiết bị lỗi cần rõ ràng vì ảnh hưởng đến hệ thống mạng của khách.
>
> **Về đối thủ:** Trước khi phỏng vấn, cần research kỹ các website bán thiết bị mạng Việt Nam (anchamay.vn, sieuthimang.vn, vntek.vn, dataso.com…) để hỏi stakeholder cụ thể — không hỏi chung chung.

