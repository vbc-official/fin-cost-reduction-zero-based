# Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting

> **Nhóm chuyên môn:** Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn | **Kho độc lập:** `vbc-official/fin-cost-reduction-zero-based` | **Giấy phép:** MIT

Triển khai tái cấu trúc và tối ưu hóa chi phí doanh nghiệp theo phương pháp Lập ngân sách từ gốc (Zero-Based Budgeting - ZBB), rà soát từng khoản chi từ con số 0 để cắt bỏ lãng phí mà không làm tổn hại năng lực cốt lõi.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp gặp áp lực suy giảm biên lợi nhuận, chi phí vận hành phình to nhanh hơn tốc độ tăng trưởng doanh thu.
- Phương pháp cắt giảm đồng loạt (ví dụ: 'mỗi phòng cắt 10%') không hiệu quả vì cắt nhầm bộ phận tạo tiền và bỏ sót bộ phận lãng phí.
- Cần tái phân bổ nguồn lực từ các hoạt động kém hiệu quả sang các dự án tăng trưởng trọng tâm.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fin-cost-reduction-zero-based` để thực hiện: Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Phương pháp Zero-Based Budgeting (ZBB) chuẩn quản trị chi phí doanh nghiệp (tái thẩm định 100% khoản chi mỗi chu kỳ thay vì lấy năm trước + X%).
- Kỹ thuật phân loại chi phí theo giá trị tạo ra: Chiến lược (Strategic), Thiết yếu vận hành (Keep-the-lights-on) và Không thiết yếu (Discretionary).
- Bộ luật Lao động 2019 (nếu tái cấu trúc liên quan đến sắp xếp lại lao động hoặc cắt giảm nhân sự theo Điều 42).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sổ chi tiết chi phí 12 tháng qua** | Toàn bộ các khoản chi (OpEx, giá vốn, mua ngoài) chi tiết đến từng nhà cung cấp, hợp đồng phần mềm, định mức. |
| **Danh sách hợp đồng dịch vụ & Thuê ngoài** | Hợp đồng thuê văn phòng, SaaS/IT, bảo vệ, vệ sinh, agency marketing, tư vấn, logistics. |
| **Bản đồ quy trình & Nhân sự** | Cơ cấu nhân sự theo phòng ban, khối lượng công việc và các vị trí kiêm nhiệm/trùng lặp. |
| **Mục tiêu tiết kiệm chi phí** | Số tiền hoặc tỷ lệ % chi phí cần cắt giảm ròng trong 3-6 tháng tới. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Sổ chi tiết chi phí 12 tháng qua": "<Toàn bộ các khoản chi (OpEx, giá vốn, mua ngoài)>",
  "Danh sách hợp đồng dịch vụ & Thuê ngoài": "<Hợp đồng thuê văn phòng, SaaS/IT, bảo vệ, vệ sin>",
  "Bản đồ quy trình & Nhân sự": "<Cơ cấu nhân sự theo phòng ban, khối lượng công v>",
  "Mục tiêu tiết kiệm chi phí": "<Số tiền hoặc tỷ lệ % chi phí cần cắt giảm ròng t>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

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

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Tiết kiệm ròng (Net Savings) = Chi phí đường cơ sở (Baseline) - Chi phí sau ZBB - Chi phí chuyển đổi/phạt hủy hợp đồng (nếu có).
- Quy tắc 80/20 trong ZBB: Tập trung kiểm toán sâu 20% hạng mục chi phí chiếm 80% tổng OpEx trước khi đi vào tiểu tiết.
- Bảo vệ 'Cơ bắp' (Muscle vs Fat): Không cắt giảm chi phí bảo trì thiết bị cốt lõi, R&D trọng điểm hay kênh bán hàng đang có ROI dương cao.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Cắt giảm mù quáng các khoản chi tạo doanh thu (ví dụ cắt sạch ngân sách chăm sóc khách hàng hoặc thưởng hiệu suất sales) khiến doanh thu sụt mạnh hơn chi phí tiết kiệm được.
- [!] Chỉ cắt trên giấy lúc lập ngân sách nhưng không hủy hợp đồng thực tế hoặc không khóa quyền duyệt chi, khiến chi phí lại phình to sau 2 tháng.
- [!] Gây tâm lý hoang mang, mất tinh thần cho nhân viên do thiếu truyền thông minh bạch về mục tiêu tái cấu trúc.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân rã chi phí từ gốc (ZBB Cost Baseline & Decision Packages) toàn công ty.
- [ ] Danh mục các sáng kiến cắt giảm chi phí (Cost Reduction Initiatives) kèm mức tiết kiệm dự kiến và thời gian hoàn thành.
- [ ] Bảng phân công Cost Owner theo từng nhóm chi phí và Lịch theo dõi tiết kiệm thực tế (Savings Tracker).
- [ ] Bản cập nhật định mức chi tiêu mới vào Quy chế tài chính nội bộ.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fin-cost-reduction-zero-based.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fin-cost-reduction-zero-based` (Windows) hoặc `~/.gemini/config/plugins/fin-cost-reduction-zero-based` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fin-cost-reduction-zero-based/` vào `.agents/skills/fin-cost-reduction-zero-based` hoặc `.claude/skills/fin-cost-reduction-zero-based`.

### Cấu trúc tệp trong Repository
```text
fin-cost-reduction-zero-based/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fin-cost-reduction-zero-based/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
