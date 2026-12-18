#!/usr/bin/env python3
"""Python runner and input validator for sls-daily-sales-standup-coaching."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "200",
  "slug": "sls-daily-sales-standup-coaching",
  "title": "Quy trình họp đầu ngày (Daily Standup) và kèm cặp cải thiện tỷ lệ chốt",
  "description": "Thiết kế nghi thức họp ngắn đầu ngày (Daily Sales Standup 15 phút) tạo năng lượng và cam kết hành động, kết hợp quy trình kèm cặp 1-1 hàng tuần (Sales Coaching, Call Review) dựa trên dữ liệu chuyển đổi từng chặng để nâng cao tỷ lệ chốt đơn toàn đội.",
  "category": "Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Chỉ số phễu cá nhân từng Sales",
      "detail": "Số cuộc gọi/tin nhắn, tỷ lệ kết nối, tỷ lệ hẹn Discovery, tỷ lệ lên Proposal, tỷ lệ Closed-Won trong 30 ngày qua."
    },
    {
      "field": "Bản ghi âm cuộc gọi / Lịch sử chat",
      "detail": "2-3 đoạn hội thoại thực tế mỗi tuần (1 ca thành công và 1 ca thất bại/bị từ chối) của từng nhân viên."
    },
    {
      "field": "Mục tiêu ngày/tuần của đội",
      "detail": "Chỉ tiêu hoạt động tối thiểu (Daily Activity Targets) và các Deal trọng điểm cần chốt trong tuần."
    },
    {
      "field": "Lịch trình quản lý",
      "detail": "Khung giờ cố định đầu ngày (15 phút) và lịch 1-1 hàng tuần (30 phút/nhân viên)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Điều hành Họp đầu ngày (Daily Standup) đúng 15 phút",
      "actions": [
        "Tổ chức đúng giờ cố định đầu ca (ví dụ: 08:45 - 09:00), mọi người đứng hoặc bật camera tập trung.",
        "Mỗi nhân viên trả lời nhanh trong 60 giây 3 ý: Hôm qua chốt được gì/học được gì? Hôm nay 1-2 việc ưu tiên nhất để ra số là gì? Có cần sếp/đồng đội hỗ trợ gì không?"
      ]
    },
    {
      "stepTitle": "Chẩn đoán điểm nghẽn từng nhân viên qua Phễu chuyển đổi",
      "actions": [
        "So sánh tỷ lệ chuyển đổi từng chặng của từng nhân viên với mức trung bình của đội (Benchmark).",
        "Xác định đúng 1 kỹ năng ưu tiên kèm cặp cho mỗi người trong tuần (ví dụ: Người A gọi nhiều nhưng ít hẹn -> kèm kỹ năng mở đầu 15s; Người B nhiều báo giá nhưng ít chốt -> kèm kỹ năng Discovery/Xử lý từ chối)."
      ]
    },
    {
      "stepTitle": "Tổ chức buổi Kèm cặp 1-1 và Nghe lại cuộc gọi (Call/Chat Review)",
      "actions": [
        "Dành 30 phút mỗi tuần với từng nhân viên: Để nhân viên tự nghe lại cuộc gọi và tự nhận xét trước ('Em thấy đoạn nào làm tốt, đoạn nào có thể làm khác?').",
        "Quản lý góp ý cụ thể theo mô hình SBI, sau đó diễn tập lại (Role-play) đúng tình huống đó 1-2 lần để nhân viên nhớ phản xạ mới."
      ]
    },
    {
      "stepTitle": "Nhân bản bí quyết của Top Performer (Peer Learning)",
      "actions": [
        "Trích xuất các đoạn ghi âm/tin nhắn chốt đơn xuất sắc của nhân viên giỏi nhất đưa vào Thư viện mẫu (Call/Chat Library) cho cả đội học tập.",
        "Tạo không khí thi đua lành mạnh, công nhận kịp thời các nỗ lực đúng quy trình ngay trong buổi Standup sáng."
      ]
    },
    {
      "stepTitle": "Theo dõi tiến bộ sau kèm cặp (Coaching Accountability)",
      "actions": [
        "Chốt 1 hành động thực hành cụ thể nhân viên phải áp dụng trong tuần tới và ghi nhận vào sổ theo dõi Coaching.",
        "Kiểm tra lại sự cải thiện của chỉ số mục tiêu sau 2-4 tuần."
      ]
    }
  ],
  "rules": [
    "Quy tắc 15 phút Standup: Tuyệt đối không giải quyết vấn đề chi tiết của 1 cá nhân trong buổi Standup chung; nếu cần hỗ trợ sâu thì hẹn gặp riêng ngay sau buổi họp.",
    "Quy tắc 1 Kỹ năng/Tuần: Mỗi lần Coaching chỉ tập trung sửa tối đa 1-2 điểm yếu lớn nhất để nhân viên thực hành được ngay, không nhồi nhét 10 lỗi cùng lúc.",
    "Tỷ lệ thời gian Coaching lý tưởng của Sales Manager: Dành ít nhất 20-30% thời gian làm việc để kèm cặp đội ngũ thay vì chỉ ngồi họp và làm báo cáo."
  ],
  "pitfalls": [
    "Biến buổi họp đầu ngày 15 phút thành buổi kiểm điểm, mắng mỏ dài 1 tiếng khiến cả đội mất sạch tinh thần làm việc cả ngày.",
    "Quản lý nhảy vào làm hộ, trả lời hộ khách hàng thay vì hướng dẫn nhân viên tự xử lý.",
    "Coaching chung chung kiểu 'Em phải cố gắng chốt mạnh hơn' mà không chỉ ra được câu nói hay bước nào cần sửa."
  ],
  "checklist": [
    "Chương trình điều phối Họp đầu ngày 15 phút (Daily Standup Agenda & Rules).",
    "Bảng chẩn đoán điểm nghẽn kỹ năng theo Phễu chuyển đổi cá nhân.",
    "Phiếu chấm điểm & Kèm cặp cuộc gọi/chat 1-1 (Coaching Scorecard).",
    "Kế hoạch hành động tuần và Thư viện mẫu hội thoại xuất sắc của đội Sales."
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
