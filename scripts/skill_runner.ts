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
