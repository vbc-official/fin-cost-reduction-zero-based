---
name: fin-cost-reduction-zero-based
description: >-
  Kích hoạt khi: Doanh nghiệp gặp áp lực suy giảm biên lợi nhuận, chi phí vận hành phình to nhanh hơn tốc độ tăng trưởng doanh thu. Triển khai tái cấu trúc và tối ưu hóa chi phí doanh nghiệp theo phương pháp Lập ngân sách từ gốc (Zero-Based Budgeting - ZBB), rà soát từng khoản chi từ con số 0 để cắt bỏ lãng phí mà không làm tổn hại năng lực cốt lõi. Đầu ra: Bảng phân rã chi phí từ gốc (ZBB Cost Baseline & Decision Packages) toàn công ty.
---

# Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting

> **Nhóm chuyên môn:** Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn | **Repository:** `vbc-official/fin-cost-reduction-zero-based`

## 1. Khi nào kích hoạt
- Doanh nghiệp gặp áp lực suy giảm biên lợi nhuận, chi phí vận hành phình to nhanh hơn tốc độ tăng trưởng doanh thu.
- Phương pháp cắt giảm đồng loạt (ví dụ: 'mỗi phòng cắt 10%') không hiệu quả vì cắt nhầm bộ phận tạo tiền và bỏ sót bộ phận lãng phí.
- Cần tái phân bổ nguồn lực từ các hoạt động kém hiệu quả sang các dự án tăng trưởng trọng tâm.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Phương pháp Zero-Based Budgeting (ZBB) chuẩn quản trị chi phí doanh nghiệp (tái thẩm định 100% khoản chi mỗi chu kỳ thay vì lấy năm trước + X%).
- Kỹ thuật phân loại chi phí theo giá trị tạo ra: Chiến lược (Strategic), Thiết yếu vận hành (Keep-the-lights-on) và Không thiết yếu (Discretionary).
- Bộ luật Lao động 2019 (nếu tái cấu trúc liên quan đến sắp xếp lại lao động hoặc cắt giảm nhân sự theo Điều 42).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sổ chi tiết chi phí 12 tháng qua** | Toàn bộ các khoản chi (OpEx, giá vốn, mua ngoài) chi tiết đến từng nhà cung cấp, hợp đồng phần mềm, định mức. |
| **Danh sách hợp đồng dịch vụ & Thuê ngoài** | Hợp đồng thuê văn phòng, SaaS/IT, bảo vệ, vệ sinh, agency marketing, tư vấn, logistics. |
| **Bản đồ quy trình & Nhân sự** | Cơ cấu nhân sự theo phòng ban, khối lượng công việc và các vị trí kiêm nhiệm/trùng lặp. |
| **Mục tiêu tiết kiệm chi phí** | Số tiền hoặc tỷ lệ % chi phí cần cắt giảm ròng trong 3-6 tháng tới. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Minh bạch hóa 100% chi phí theo gói quyết định (Decision Packages)
  - Phá vỡ cách nhìn theo phòng ban truyền thống, gom toàn bộ chi phí theo từng hạng mục cụ thể (ví dụ: Phần mềm SaaS, Thuê ngoài Marketing, Di chuyển, VPP).
  - Đặt giả định ngân sách mọi hạng mục về 0 đồng; mọi khoản chi muốn được cấp lại phải chứng minh được mục đích và ROI.

### Bước 2: Phân loại chi phí theo 3 nhóm ưu tiên và lọc lãng phí
  - Phân loại từng khoản chi vào 3 nhóm: Bắt buộc để tồn tại/tuân thủ pháp luật (Must-have), Tạo ra doanh thu trực tiếp (Growth-driving), và Tùy chọn/Lãng phí (Nice-to-have).
  - Rà soát các 'chi phí thây ma' (Zombie Costs): phần mềm trả phí định kỳ không ai dùng, thuê mặt bằng dư thừa, dịch vụ trùng lặp giữa các phòng.

### Bước 3: Đánh giá và lựa chọn phương án thay thế chi phí thấp hơn
  - Với các hạng mục Must-have, đàm phán lại đơn giá với nhà cung cấp, gom đầu mối mua sắm (Consolidation) hoặc chuyển sang gói dịch vụ linh hoạt hơn.
  - Áp dụng quy tắc 'Make vs Buy' hoặc tự động hóa quy trình thủ công để giảm chi phí nhân công lặp lại.

### Bước 4: Xây dựng Kế hoạch cắt giảm theo lộ trình và Chủ sở hữu (Cost Owner)
  - Chỉ định một 'Cost Owner' chịu trách nhiệm cho từng nhóm chi phí lớn (không chỉ phòng Tài chính) để đảm bảo cam kết thực thi.
  - Lập lộ trình cắt giảm theo 2 sóng: Sóng 1 (Quick Wins 30 ngày: hủy dịch vụ thừa, đóng băng chi tùy chọn) và Sóng 2 (60-90 ngày: đàm phán hợp đồng dài hạn, tối ưu quy trình).

### Bước 5: Thiết lập cơ chế khóa ngân sách chống tái phình chi phí
  - Cập nhật ngay các định mức mới vào Quy chế chi tiêu nội bộ và khóa hạn mức trên phần mềm duyệt chi.
  - Theo dõi số tiền tiết kiệm thực tế (Realized Savings) hàng tháng so với đường cơ sở trước ZBB.

## 5. Công thức & Quy tắc kiểm soát
- Tiết kiệm ròng (Net Savings) = Chi phí đường cơ sở (Baseline) - Chi phí sau ZBB - Chi phí chuyển đổi/phạt hủy hợp đồng (nếu có).
- Quy tắc 80/20 trong ZBB: Tập trung kiểm toán sâu 20% hạng mục chi phí chiếm 80% tổng OpEx trước khi đi vào tiểu tiết.
- Bảo vệ 'Cơ bắp' (Muscle vs Fat): Không cắt giảm chi phí bảo trì thiết bị cốt lõi, R&D trọng điểm hay kênh bán hàng đang có ROI dương cao.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Cắt giảm mù quáng các khoản chi tạo doanh thu (ví dụ cắt sạch ngân sách chăm sóc khách hàng hoặc thưởng hiệu suất sales) khiến doanh thu sụt mạnh hơn chi phí tiết kiệm được.
- [!] Chỉ cắt trên giấy lúc lập ngân sách nhưng không hủy hợp đồng thực tế hoặc không khóa quyền duyệt chi, khiến chi phí lại phình to sau 2 tháng.
- [!] Gây tâm lý hoang mang, mất tinh thần cho nhân viên do thiếu truyền thông minh bạch về mục tiêu tái cấu trúc.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân rã chi phí từ gốc (ZBB Cost Baseline & Decision Packages) toàn công ty.
- [ ] Danh mục các sáng kiến cắt giảm chi phí (Cost Reduction Initiatives) kèm mức tiết kiệm dự kiến và thời gian hoàn thành.
- [ ] Bảng phân công Cost Owner theo từng nhóm chi phí và Lịch theo dõi tiết kiệm thực tế (Savings Tracker).
- [ ] Bản cập nhật định mức chi tiêu mới vào Quy chế tài chính nội bộ.
