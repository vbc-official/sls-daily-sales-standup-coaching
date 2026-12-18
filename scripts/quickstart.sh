#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="200"
SKILL_SLUG="sls-daily-sales-standup-coaching"
REPO_URL="https://github.com/vbc-official/sls-daily-sales-standup-coaching.git"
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
  printf '  - %s: %s\n' "Chỉ số phễu cá nhân từng Sales" "Số cuộc gọi/tin nhắn, tỷ lệ kết nối, tỷ lệ hẹn Discovery, tỷ lệ lên Proposal, tỷ lệ Closed-Won trong 30 ngày qua."
  printf '  - %s: %s\n' "Bản ghi âm cuộc gọi / Lịch sử chat" "2-3 đoạn hội thoại thực tế mỗi tuần (1 ca thành công và 1 ca thất bại/bị từ chối) của từng nhân viên."
  printf '  - %s: %s\n' "Mục tiêu ngày/tuần của đội" "Chỉ tiêu hoạt động tối thiểu (Daily Activity Targets) và các Deal trọng điểm cần chốt trong tuần."
  printf '  - %s: %s\n' "Lịch trình quản lý" "Khung giờ cố định đầu ngày (15 phút) và lịch 1-1 hàng tuần (30 phút/nhân viên)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Chương trình điều phối Họp đầu ngày 15 phút (Daily Standup Agenda & Rules)."
  printf '%s\n' "2. [ ] Bảng chẩn đoán điểm nghẽn kỹ năng theo Phễu chuyển đổi cá nhân."
  printf '%s\n' "3. [ ] Phiếu chấm điểm & Kèm cặp cuộc gọi/chat 1-1 (Coaching Scorecard)."
  printf '%s\n' "4. [ ] Kế hoạch hành động tuần và Thư viện mẫu hội thoại xuất sắc của đội Sales."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
