#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="244"
SKILL_SLUG="fin-cost-reduction-zero-based"
REPO_URL="https://github.com/vbc-official/fin-cost-reduction-zero-based.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Sổ chi tiết chi phí 12 tháng qua" "Toàn bộ các khoản chi (OpEx, giá vốn, mua ngoài) chi tiết đến từng nhà cung cấp, hợp đồng phần mềm, định mức."
  printf '  - %s: %s\n' "Danh sách hợp đồng dịch vụ & Thuê ngoài" "Hợp đồng thuê văn phòng, SaaS/IT, bảo vệ, vệ sinh, agency marketing, tư vấn, logistics."
  printf '  - %s: %s\n' "Bản đồ quy trình & Nhân sự" "Cơ cấu nhân sự theo phòng ban, khối lượng công việc và các vị trí kiêm nhiệm/trùng lặp."
  printf '  - %s: %s\n' "Mục tiêu tiết kiệm chi phí" "Số tiền hoặc tỷ lệ % chi phí cần cắt giảm ròng trong 3-6 tháng tới."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng phân rã chi phí từ gốc (ZBB Cost Baseline & Decision Packages) toàn công ty."
  printf '%s\n' "2. [ ] Danh mục các sáng kiến cắt giảm chi phí (Cost Reduction Initiatives) kèm mức tiết kiệm dự kiến và thời gian hoàn thành."
  printf '%s\n' "3. [ ] Bảng phân công Cost Owner theo từng nhóm chi phí và Lịch theo dõi tiết kiệm thực tế (Savings Tracker)."
  printf '%s\n' "4. [ ] Bản cập nhật định mức chi tiêu mới vào Quy chế tài chính nội bộ."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Minh bạch hóa 100% chi phí theo gói quyết định (Decision Packages)"
  printf '   - %s\n' "Phá vỡ cách nhìn theo phòng ban truyền thống, gom toàn bộ chi phí theo từng hạng mục cụ thể (ví dụ: Phần mềm SaaS, Thuê ngoài Marketing, Di chuyển, VPP)."
  printf '   - %s\n' "Đặt giả định ngân sách mọi hạng mục về 0 đồng; mọi khoản chi muốn được cấp lại phải chứng minh được mục đích và ROI."
  printf '%s\n' "2. Phân loại chi phí theo 3 nhóm ưu tiên và lọc lãng phí"
  printf '   - %s\n' "Phân loại từng khoản chi vào 3 nhóm: Bắt buộc để tồn tại/tuân thủ pháp luật (Must-have), Tạo ra doanh thu trực tiếp (Growth-driving), và Tùy chọn/Lãng phí (Nice-to-have)."
  printf '   - %s\n' "Rà soát các 'chi phí thây ma' (Zombie Costs): phần mềm trả phí định kỳ không ai dùng, thuê mặt bằng dư thừa, dịch vụ trùng lặp giữa các phòng."
  printf '%s\n' "3. Đánh giá và lựa chọn phương án thay thế chi phí thấp hơn"
  printf '   - %s\n' "Với các hạng mục Must-have, đàm phán lại đơn giá với nhà cung cấp, gom đầu mối mua sắm (Consolidation) hoặc chuyển sang gói dịch vụ linh hoạt hơn."
  printf '   - %s\n' "Áp dụng quy tắc 'Make vs Buy' hoặc tự động hóa quy trình thủ công để giảm chi phí nhân công lặp lại."
  printf '%s\n' "4. Xây dựng Kế hoạch cắt giảm theo lộ trình và Chủ sở hữu (Cost Owner)"
  printf '   - %s\n' "Chỉ định một 'Cost Owner' chịu trách nhiệm cho từng nhóm chi phí lớn (không chỉ phòng Tài chính) để đảm bảo cam kết thực thi."
  printf '   - %s\n' "Lập lộ trình cắt giảm theo 2 sóng: Sóng 1 (Quick Wins 30 ngày: hủy dịch vụ thừa, đóng băng chi tùy chọn) và Sóng 2 (60-90 ngày: đàm phán hợp đồng dài hạn, tối ưu quy trình)."
  printf '%s\n' "5. Thiết lập cơ chế khóa ngân sách chống tái phình chi phí"
  printf '   - %s\n' "Cập nhật ngay các định mức mới vào Quy chế chi tiêu nội bộ và khóa hạn mức trên phần mềm duyệt chi."
  printf '   - %s\n' "Theo dõi số tiền tiết kiệm thực tế (Realized Savings) hàng tháng so với đường cơ sở trước ZBB."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Tiết kiệm ròng (Net Savings) = Chi phí đường cơ sở (Baseline) - Chi phí sau ZBB - Chi phí chuyển đổi/phạt hủy hợp đồng (nếu có)."
  printf '  * %s\n' "Quy tắc 80/20 trong ZBB: Tập trung kiểm toán sâu 20% hạng mục chi phí chiếm 80% tổng OpEx trước khi đi vào tiểu tiết."
  printf '  * %s\n' "Bảo vệ 'Cơ bắp' (Muscle vs Fat): Không cắt giảm chi phí bảo trì thiết bị cốt lõi, R&D trọng điểm hay kênh bán hàng đang có ROI dương cao."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
