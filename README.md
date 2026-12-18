# Quy trình họp đầu ngày (Daily Standup) và kèm cặp cải thiện tỷ lệ chốt

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Kho độc lập:** `vbc-official/sls-daily-sales-standup-coaching` | **Giấy phép:** MIT

Thiết kế nghi thức họp ngắn đầu ngày (Daily Sales Standup 15 phút) tạo năng lượng và cam kết hành động, kết hợp quy trình kèm cặp 1-1 hàng tuần (Sales Coaching, Call Review) dựa trên dữ liệu chuyển đổi từng chặng để nâng cao tỷ lệ chốt đơn toàn đội.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình họp đầu ngày (Daily Standup) và kèm cặp cải thiện tỷ lệ chốt** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Đội ngũ Sales làm việc rời rạc, thiếu năng lượng đầu ngày, không rõ hôm nay cần ưu tiên chốt những deal nào.
- Quản lý bán hàng (Sales Manager) thường làm thay việc của nhân viên hoặc chỉ biết thúc ép 'Chốt số đi' mà không biết cách chỉ ra nhân viên đang yếu ở khâu nào.
- Khoảng cách doanh số giữa Top Performer (20% giỏi nhất) và nhóm còn lại quá xa, cần chuẩn hóa kỹ năng qua kèm cặp thực tế.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `sls-daily-sales-standup-coaching` để thực hiện: Quy trình họp đầu ngày (Daily Standup) và kèm cặp cải thiện tỷ lệ chốt."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình họp đầu ngày (Daily Standup) và kèm cặp cải thiện tỷ lệ chốt."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình họp đầu ngày (Daily Standup) và kèm cặp cải thiện tỷ lệ chốt."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Mô hình Sales Coaching theo Dữ liệu (Metric-driven Coaching): Phân tích phễu cá nhân (Call -> Discovery -> Proposal -> Close) để tìm đúng nút thắt cổ chai của từng người.
- Nghi thức Daily Standup 15 phút (Ngắn gọn - Tập trung hành động trong ngày - Tháo gỡ rào cản ngay).
- Kỹ thuật phản hồi xây dựng (SBI Model: Situation - Behavior - Impact) và nghe lại ghi âm cuộc gọi (Call Coaching).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Chỉ số phễu cá nhân từng Sales** | Số cuộc gọi/tin nhắn, tỷ lệ kết nối, tỷ lệ hẹn Discovery, tỷ lệ lên Proposal, tỷ lệ Closed-Won trong 30 ngày qua. |
| **Bản ghi âm cuộc gọi / Lịch sử chat** | 2-3 đoạn hội thoại thực tế mỗi tuần (1 ca thành công và 1 ca thất bại/bị từ chối) của từng nhân viên. |
| **Mục tiêu ngày/tuần của đội** | Chỉ tiêu hoạt động tối thiểu (Daily Activity Targets) và các Deal trọng điểm cần chốt trong tuần. |
| **Lịch trình quản lý** | Khung giờ cố định đầu ngày (15 phút) và lịch 1-1 hàng tuần (30 phút/nhân viên). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Chỉ số phễu cá nhân từng Sales": "<Số cuộc gọi/tin nhắn, tỷ lệ kết nối, tỷ lệ hẹn D>",
  "Bản ghi âm cuộc gọi / Lịch sử chat": "<2-3 đoạn hội thoại thực tế mỗi tuần (1 ca thành >",
  "Mục tiêu ngày/tuần của đội": "<Chỉ tiêu hoạt động tối thiểu (Daily Activity Tar>",
  "Lịch trình quản lý": "<Khung giờ cố định đầu ngày (15 phút) và lịch 1-1>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Điều hành Họp đầu ngày (Daily Standup) đúng 15 phút
  - Tổ chức đúng giờ cố định đầu ca (ví dụ: 08:45 - 09:00), mọi người đứng hoặc bật camera tập trung.
  - Mỗi nhân viên trả lời nhanh trong 60 giây 3 ý: Hôm qua chốt được gì/học được gì? Hôm nay 1-2 việc ưu tiên nhất để ra số là gì? Có cần sếp/đồng đội hỗ trợ gì không?

### Bước 2: Chẩn đoán điểm nghẽn từng nhân viên qua Phễu chuyển đổi
  - So sánh tỷ lệ chuyển đổi từng chặng của từng nhân viên với mức trung bình của đội (Benchmark).
  - Xác định đúng 1 kỹ năng ưu tiên kèm cặp cho mỗi người trong tuần (ví dụ: Người A gọi nhiều nhưng ít hẹn -> kèm kỹ năng mở đầu 15s; Người B nhiều báo giá nhưng ít chốt -> kèm kỹ năng Discovery/Xử lý từ chối).

### Bước 3: Tổ chức buổi Kèm cặp 1-1 và Nghe lại cuộc gọi (Call/Chat Review)
  - Dành 30 phút mỗi tuần với từng nhân viên: Để nhân viên tự nghe lại cuộc gọi và tự nhận xét trước ('Em thấy đoạn nào làm tốt, đoạn nào có thể làm khác?').
  - Quản lý góp ý cụ thể theo mô hình SBI, sau đó diễn tập lại (Role-play) đúng tình huống đó 1-2 lần để nhân viên nhớ phản xạ mới.

### Bước 4: Nhân bản bí quyết của Top Performer (Peer Learning)
  - Trích xuất các đoạn ghi âm/tin nhắn chốt đơn xuất sắc của nhân viên giỏi nhất đưa vào Thư viện mẫu (Call/Chat Library) cho cả đội học tập.
  - Tạo không khí thi đua lành mạnh, công nhận kịp thời các nỗ lực đúng quy trình ngay trong buổi Standup sáng.

### Bước 5: Theo dõi tiến bộ sau kèm cặp (Coaching Accountability)
  - Chốt 1 hành động thực hành cụ thể nhân viên phải áp dụng trong tuần tới và ghi nhận vào sổ theo dõi Coaching.
  - Kiểm tra lại sự cải thiện của chỉ số mục tiêu sau 2-4 tuần.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc 15 phút Standup: Tuyệt đối không giải quyết vấn đề chi tiết của 1 cá nhân trong buổi Standup chung; nếu cần hỗ trợ sâu thì hẹn gặp riêng ngay sau buổi họp.
- Quy tắc 1 Kỹ năng/Tuần: Mỗi lần Coaching chỉ tập trung sửa tối đa 1-2 điểm yếu lớn nhất để nhân viên thực hành được ngay, không nhồi nhét 10 lỗi cùng lúc.
- Tỷ lệ thời gian Coaching lý tưởng của Sales Manager: Dành ít nhất 20-30% thời gian làm việc để kèm cặp đội ngũ thay vì chỉ ngồi họp và làm báo cáo.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Biến buổi họp đầu ngày 15 phút thành buổi kiểm điểm, mắng mỏ dài 1 tiếng khiến cả đội mất sạch tinh thần làm việc cả ngày.
- [!] Quản lý nhảy vào làm hộ, trả lời hộ khách hàng thay vì hướng dẫn nhân viên tự xử lý.
- [!] Coaching chung chung kiểu 'Em phải cố gắng chốt mạnh hơn' mà không chỉ ra được câu nói hay bước nào cần sửa.

### Checklist đầu ra bắt buộc
- [ ] Chương trình điều phối Họp đầu ngày 15 phút (Daily Standup Agenda & Rules).
- [ ] Bảng chẩn đoán điểm nghẽn kỹ năng theo Phễu chuyển đổi cá nhân.
- [ ] Phiếu chấm điểm & Kèm cặp cuộc gọi/chat 1-1 (Coaching Scorecard).
- [ ] Kế hoạch hành động tuần và Thư viện mẫu hội thoại xuất sắc của đội Sales.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/sls-daily-sales-standup-coaching.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\sls-daily-sales-standup-coaching` (Windows) hoặc `~/.gemini/config/plugins/sls-daily-sales-standup-coaching` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/sls-daily-sales-standup-coaching/` vào `.agents/skills/sls-daily-sales-standup-coaching` hoặc `.claude/skills/sls-daily-sales-standup-coaching`.

### Cấu trúc tệp trong Repository
```text
sls-daily-sales-standup-coaching/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/sls-daily-sales-standup-coaching/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
