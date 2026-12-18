#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="350"
SKILL_SLUG="reb-bim-cde-document-control"
REPO_URL="https://github.com/vbc-official/reb-bim-cde-document-control.git"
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
  printf '  - %s: %s\n' "Thông tin dự án và các bên tham gia" "Mã dự án, danh sách các bên (Chủ đầu tư, QLDA, Tư vấn thiết kế Kiến trúc/Kết cấu/MEP, Tổng thầu, TVGS)."
  printf '  - %s: %s\n' "Nền tảng CDE lựa chọn" "Autodesk Construction Cloud (ACC/BIM 360), Trimble Connect, Procore, Aconex hoặc cấu trúc thư mục đám mây có phân quyền."
  printf '  - %s: %s\n' "Phạm vi tài liệu quản lý" "Mô hình 3D BIM (RVT, IFC), bản vẽ 2D (PDF, DWG), RFI, đệ trình vật liệu (Submittal), biên bản nghiệm thu."
  printf '  - %s: %s\n' "Yêu cầu bảo mật và phân quyền" "Ma trận phân quyền xem, tải lên, phê duyệt và phát hành cho từng vai trò (Role-based Access Control)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Kế hoạch thực hiện BIM & Quản lý thông tin (BEP / CDE Protocol) chuẩn ISO 19650."
  printf '%s\n' "2. [ ] Bảng Quy ước đặt tên tệp tin (Naming Convention) và Mã trạng thái/Phiên bản."
  printf '%s\n' "3. [ ] Sơ đồ cấu trúc thư mục 4 vùng (WIP - Shared - Published - Archive) và Ma trận phân quyền."
  printf '%s\n' "4. [ ] Checklist kiểm soát phát hành bản vẽ thi công (Document Control QA Checklist)."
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
