#!/usr/bin/env python3
"""Python runner and input validator for fin-cost-reduction-zero-based."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "244",
  "slug": "fin-cost-reduction-zero-based",
  "title": "Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting",
  "description": "Triển khai tái cấu trúc và tối ưu hóa chi phí doanh nghiệp theo phương pháp Lập ngân sách từ gốc (Zero-Based Budgeting - ZBB), rà soát từng khoản chi từ con số 0 để cắt bỏ lãng phí mà không làm tổn hại năng lực cốt lõi.",
  "category": "Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sổ chi tiết chi phí 12 tháng qua",
      "detail": "Toàn bộ các khoản chi (OpEx, giá vốn, mua ngoài) chi tiết đến từng nhà cung cấp, hợp đồng phần mềm, định mức."
    },
    {
      "field": "Danh sách hợp đồng dịch vụ & Thuê ngoài",
      "detail": "Hợp đồng thuê văn phòng, SaaS/IT, bảo vệ, vệ sinh, agency marketing, tư vấn, logistics."
    },
    {
      "field": "Bản đồ quy trình & Nhân sự",
      "detail": "Cơ cấu nhân sự theo phòng ban, khối lượng công việc và các vị trí kiêm nhiệm/trùng lặp."
    },
    {
      "field": "Mục tiêu tiết kiệm chi phí",
      "detail": "Số tiền hoặc tỷ lệ % chi phí cần cắt giảm ròng trong 3-6 tháng tới."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Minh bạch hóa 100% chi phí theo gói quyết định (Decision Packages)",
      "actions": [
        "Phá vỡ cách nhìn theo phòng ban truyền thống, gom toàn bộ chi phí theo từng hạng mục cụ thể (ví dụ: Phần mềm SaaS, Thuê ngoài Marketing, Di chuyển, VPP).",
        "Đặt giả định ngân sách mọi hạng mục về 0 đồng; mọi khoản chi muốn được cấp lại phải chứng minh được mục đích và ROI."
      ]
    },
    {
      "stepTitle": "Phân loại chi phí theo 3 nhóm ưu tiên và lọc lãng phí",
      "actions": [
        "Phân loại từng khoản chi vào 3 nhóm: Bắt buộc để tồn tại/tuân thủ pháp luật (Must-have), Tạo ra doanh thu trực tiếp (Growth-driving), và Tùy chọn/Lãng phí (Nice-to-have).",
        "Rà soát các 'chi phí thây ma' (Zombie Costs): phần mềm trả phí định kỳ không ai dùng, thuê mặt bằng dư thừa, dịch vụ trùng lặp giữa các phòng."
      ]
    },
    {
      "stepTitle": "Đánh giá và lựa chọn phương án thay thế chi phí thấp hơn",
      "actions": [
        "Với các hạng mục Must-have, đàm phán lại đơn giá với nhà cung cấp, gom đầu mối mua sắm (Consolidation) hoặc chuyển sang gói dịch vụ linh hoạt hơn.",
        "Áp dụng quy tắc 'Make vs Buy' hoặc tự động hóa quy trình thủ công để giảm chi phí nhân công lặp lại."
      ]
    },
    {
      "stepTitle": "Xây dựng Kế hoạch cắt giảm theo lộ trình và Chủ sở hữu (Cost Owner)",
      "actions": [
        "Chỉ định một 'Cost Owner' chịu trách nhiệm cho từng nhóm chi phí lớn (không chỉ phòng Tài chính) để đảm bảo cam kết thực thi.",
        "Lập lộ trình cắt giảm theo 2 sóng: Sóng 1 (Quick Wins 30 ngày: hủy dịch vụ thừa, đóng băng chi tùy chọn) và Sóng 2 (60-90 ngày: đàm phán hợp đồng dài hạn, tối ưu quy trình)."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế khóa ngân sách chống tái phình chi phí",
      "actions": [
        "Cập nhật ngay các định mức mới vào Quy chế chi tiêu nội bộ và khóa hạn mức trên phần mềm duyệt chi.",
        "Theo dõi số tiền tiết kiệm thực tế (Realized Savings) hàng tháng so với đường cơ sở trước ZBB."
      ]
    }
  ],
  "rules": [
    "Tiết kiệm ròng (Net Savings) = Chi phí đường cơ sở (Baseline) - Chi phí sau ZBB - Chi phí chuyển đổi/phạt hủy hợp đồng (nếu có).",
    "Quy tắc 80/20 trong ZBB: Tập trung kiểm toán sâu 20% hạng mục chi phí chiếm 80% tổng OpEx trước khi đi vào tiểu tiết.",
    "Bảo vệ 'Cơ bắp' (Muscle vs Fat): Không cắt giảm chi phí bảo trì thiết bị cốt lõi, R&D trọng điểm hay kênh bán hàng đang có ROI dương cao."
  ],
  "pitfalls": [
    "Cắt giảm mù quáng các khoản chi tạo doanh thu (ví dụ cắt sạch ngân sách chăm sóc khách hàng hoặc thưởng hiệu suất sales) khiến doanh thu sụt mạnh hơn chi phí tiết kiệm được.",
    "Chỉ cắt trên giấy lúc lập ngân sách nhưng không hủy hợp đồng thực tế hoặc không khóa quyền duyệt chi, khiến chi phí lại phình to sau 2 tháng.",
    "Gây tâm lý hoang mang, mất tinh thần cho nhân viên do thiếu truyền thông minh bạch về mục tiêu tái cấu trúc."
  ],
  "checklist": [
    "Bảng phân rã chi phí từ gốc (ZBB Cost Baseline & Decision Packages) toàn công ty.",
    "Danh mục các sáng kiến cắt giảm chi phí (Cost Reduction Initiatives) kèm mức tiết kiệm dự kiến và thời gian hoàn thành.",
    "Bảng phân công Cost Owner theo từng nhóm chi phí và Lịch theo dõi tiết kiệm thực tế (Savings Tracker).",
    "Bản cập nhật định mức chi tiêu mới vào Quy chế tài chính nội bộ."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
