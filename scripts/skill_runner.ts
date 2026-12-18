import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "350",
  "slug": "reb-bim-cde-document-control",
  "title": "Chuẩn hóa quản lý bản vẽ, hồ sơ kỹ thuật trên Môi trường dữ liệu chung (CDE)",
  "description": "Thiết lập quy trình quản lý bản vẽ, mô hình BIM và hồ sơ kỹ thuật dự án xây dựng trên Môi trường dữ liệu chung (Common Data Environment - CDE) theo tiêu chuẩn ISO 19650 và lộ trình áp dụng BIM tại Việt Nam.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin dự án và các bên tham gia",
      "detail": "Mã dự án, danh sách các bên (Chủ đầu tư, QLDA, Tư vấn thiết kế Kiến trúc/Kết cấu/MEP, Tổng thầu, TVGS)."
    },
    {
      "field": "Nền tảng CDE lựa chọn",
      "detail": "Autodesk Construction Cloud (ACC/BIM 360), Trimble Connect, Procore, Aconex hoặc cấu trúc thư mục đám mây có phân quyền."
    },
    {
      "field": "Phạm vi tài liệu quản lý",
      "detail": "Mô hình 3D BIM (RVT, IFC), bản vẽ 2D (PDF, DWG), RFI, đệ trình vật liệu (Submittal), biên bản nghiệm thu."
    },
    {
      "field": "Yêu cầu bảo mật và phân quyền",
      "detail": "Ma trận phân quyền xem, tải lên, phê duyệt và phát hành cho từng vai trò (Role-based Access Control)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thiết lập cấu trúc 4 vùng trạng thái chuẩn ISO 19650 trên CDE",
      "actions": [
        "Tạo 4 không gian làm việc tách biệt: (1) WIP (Work In Progress - Đang thực hiện nội bộ từng bộ môn), (2) Shared (Đã kiểm tra để các bộ môn khác tham chiếu phối hợp), (3) Published (Đã được Chủ đầu tư/TVGS phê duyệt để thi công), (4) Archive (Lưu trữ lịch sử các phiên bản cũ).",
        "Tuyệt đối không cho phép công trường thi công dựa trên tài liệu đang nằm ở vùng WIP hoặc Shared."
      ]
    },
    {
      "stepTitle": "Ban hành Quy ước đặt tên tệp tin (File Naming Convention) chuẩn",
      "actions": [
        "Thống nhất cấu trúc mã hóa tên file theo ISO 19650: [Mã Dự án]-[Đơn vị khởi tạo]-[Phân khu/Tòa]-[Cao trình/Tầng]-[Loại tài liệu]-[Bộ môn]-[Số thứ tự].",
        "Tách riêng siêu dữ liệu (Metadata) gồm: Mã trạng thái (Status Code: S0, S1, S3, A1...) và Số phiên bản (Revision: P01.01, C01)."
      ]
    },
    {
      "stepTitle": "Thiết lập luồng phê duyệt (Approval Workflow) và kiểm tra xung đột (Clash Detection)",
      "actions": [
        "Cấu hình luồng duyệt tự động khi chuyển tài liệu từ WIP -> Shared -> Published (người kiểm tra bộ môn -> Điều phối viên BIM -> Chủ đầu tư/TVGS phê duyệt).",
        "Thực hiện họp phối hợp mô hình định kỳ (Clash Detection) giữa Kết cấu - Kiến trúc - MEP trên vùng Shared trước khi xuất bản vẽ Published."
      ]
    },
    {
      "stepTitle": "Quản lý phát hành bản vẽ thi công (IFC) và nhật ký RFI/Submittal",
      "actions": [
        "Mọi bản vẽ phát hành ra công trường phải được đóng dấu/watermark trạng thái 'FOR CONSTRUCTION' từ vùng Published và gắn mã QR trỏ về phiên bản mới nhất trên CDE.",
        "Quản lý toàn bộ Phiếu yêu cầu thông tin (RFI) và Trình duyệt mẫu (Submittal) trực tiếp trên CDE để gắn chặt với vị trí bản vẽ."
      ]
    },
    {
      "stepTitle": "Đào tạo nhân sự, kiểm toán dữ liệu định kỳ và đóng gói bàn giao",
      "actions": [
        "Tổ chức hướng dẫn sử dụng CDE cho 100% cán bộ kỹ thuật các bên trước khi bắt đầu dự án.",
        "Cuối dự án, xuất toàn bộ dữ liệu vùng Published và Archive kèm mô hình BIM hoàn công (As-built BIM) bàn giao cho bộ phận Vận hành tòa nhà (FM)."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc Nguồn sự thật duy nhất (Single Source of Truth): Một tài liệu chỉ tồn tại tại một vị trí chính thức trên CDE; tuyệt đối không dùng bản vẽ gửi qua chat/email làm căn cứ thi công.",
    "Quy tắc đánh số phiên bản ISO 19650: Phiên bản nháp/phối hợp dùng ký hiệu P01, P02 (Preliminary); phiên bản đã phê duyệt chính thức phát hành thi công dùng ký hiệu C01, C02 (Contractual).",
    "Mọi chuyển trạng thái từ Shared sang Published bắt buộc phải có chữ ký/xác nhận phê duyệt của người có thẩm quyền trên hệ thống (Audit Trail)."
  ],
  "pitfalls": [
    "Lưu nhiều bản copy cùng một bản vẽ ở nhiều thư mục khác nhau với tên gọi kiểu 'BanVe_Final_SuaLan3_MoiNhat.pdf', gây thi công nhầm phiên bản cũ.",
    "Không phân quyền chặt chẽ khiến nhà thầu tự ý tải lên hoặc ghi đè bản vẽ mà không qua bước kiểm tra phê duyệt.",
    "Áp dụng quy ước đặt tên quá phức tạp vượt quá nhu cầu thực tế khiến kỹ sư hiện trường ngại sử dụng và quay lại gửi file qua Zalo."
  ],
  "checklist": [
    "Kế hoạch thực hiện BIM & Quản lý thông tin (BEP / CDE Protocol) chuẩn ISO 19650.",
    "Bảng Quy ước đặt tên tệp tin (Naming Convention) và Mã trạng thái/Phiên bản.",
    "Sơ đồ cấu trúc thư mục 4 vùng (WIP - Shared - Published - Archive) và Ma trận phân quyền.",
    "Checklist kiểm soát phát hành bản vẽ thi công (Document Control QA Checklist)."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
