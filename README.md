# Chuẩn hóa quản lý bản vẽ, hồ sơ kỹ thuật trên Môi trường dữ liệu chung (CDE)

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Kho độc lập:** `vbc-official/reb-bim-cde-document-control` | **Giấy phép:** MIT

Thiết lập quy trình quản lý bản vẽ, mô hình BIM và hồ sơ kỹ thuật dự án xây dựng trên Môi trường dữ liệu chung (Common Data Environment - CDE) theo tiêu chuẩn ISO 19650 và lộ trình áp dụng BIM tại Việt Nam.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Chuẩn hóa quản lý bản vẽ, hồ sơ kỹ thuật trên Môi trường dữ liệu chung (CDE)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi khởi động dự án đầu tư xây dựng có áp dụng BIM hoặc có nhiều bộ môn thiết kế, nhà thầu cùng phối hợp.
- Khi cần chấm dứt tình trạng gửi bản vẽ qua email/Zalo rời rạc gây thi công nhầm phiên bản bản vẽ cũ (Outdated Drawing).
- Khi chuẩn hóa quy tắc đặt tên tệp tin, phân vùng trạng thái (WIP - Shared - Published - Archive) và quy trình phê duyệt bản vẽ.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `reb-bim-cde-document-control` để thực hiện: Chuẩn hóa quản lý bản vẽ, hồ sơ kỹ thuật trên Môi trường dữ liệu chung (CDE)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Chuẩn hóa quản lý bản vẽ, hồ sơ kỹ thuật trên Môi trường dữ liệu chung (CDE)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Chuẩn hóa quản lý bản vẽ, hồ sơ kỹ thuật trên Môi trường dữ liệu chung (CDE)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Tiêu chuẩn quốc tế ISO 19650-1 và ISO 19650-2 (Tổ chức và số hóa thông tin về công trình xây dựng - Quản lý thông tin sử dụng BIM).
- Quyết định 258/QĐ-TTg (2023) phê duyệt Lộ trình áp dụng Mô hình thông tin công trình (BIM) trong hoạt động xây dựng tại Việt Nam.
- Hướng dẫn chung áp dụng BIM của Bộ Xây dựng và quy trình Kiểm soát tài liệu (Document Control) chuẩn dự án.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin dự án và các bên tham gia** | Mã dự án, danh sách các bên (Chủ đầu tư, QLDA, Tư vấn thiết kế Kiến trúc/Kết cấu/MEP, Tổng thầu, TVGS). |
| **Nền tảng CDE lựa chọn** | Autodesk Construction Cloud (ACC/BIM 360), Trimble Connect, Procore, Aconex hoặc cấu trúc thư mục đám mây có phân quyền. |
| **Phạm vi tài liệu quản lý** | Mô hình 3D BIM (RVT, IFC), bản vẽ 2D (PDF, DWG), RFI, đệ trình vật liệu (Submittal), biên bản nghiệm thu. |
| **Yêu cầu bảo mật và phân quyền** | Ma trận phân quyền xem, tải lên, phê duyệt và phát hành cho từng vai trò (Role-based Access Control). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin dự án và các bên tham gia": "<Mã dự án, danh sách các bên (Chủ đầu tư, QLDA, T>",
  "Nền tảng CDE lựa chọn": "<Autodesk Construction Cloud (ACC/BIM 360), Trimb>",
  "Phạm vi tài liệu quản lý": "<Mô hình 3D BIM (RVT, IFC), bản vẽ 2D (PDF, DWG),>",
  "Yêu cầu bảo mật và phân quyền": "<Ma trận phân quyền xem, tải lên, phê duyệt và ph>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thiết lập cấu trúc 4 vùng trạng thái chuẩn ISO 19650 trên CDE
  - Tạo 4 không gian làm việc tách biệt: (1) WIP (Work In Progress - Đang thực hiện nội bộ từng bộ môn), (2) Shared (Đã kiểm tra để các bộ môn khác tham chiếu phối hợp), (3) Published (Đã được Chủ đầu tư/TVGS phê duyệt để thi công), (4) Archive (Lưu trữ lịch sử các phiên bản cũ).
  - Tuyệt đối không cho phép công trường thi công dựa trên tài liệu đang nằm ở vùng WIP hoặc Shared.

### Bước 2: Ban hành Quy ước đặt tên tệp tin (File Naming Convention) chuẩn
  - Thống nhất cấu trúc mã hóa tên file theo ISO 19650: [Mã Dự án]-[Đơn vị khởi tạo]-[Phân khu/Tòa]-[Cao trình/Tầng]-[Loại tài liệu]-[Bộ môn]-[Số thứ tự].
  - Tách riêng siêu dữ liệu (Metadata) gồm: Mã trạng thái (Status Code: S0, S1, S3, A1...) và Số phiên bản (Revision: P01.01, C01).

### Bước 3: Thiết lập luồng phê duyệt (Approval Workflow) và kiểm tra xung đột (Clash Detection)
  - Cấu hình luồng duyệt tự động khi chuyển tài liệu từ WIP -> Shared -> Published (người kiểm tra bộ môn -> Điều phối viên BIM -> Chủ đầu tư/TVGS phê duyệt).
  - Thực hiện họp phối hợp mô hình định kỳ (Clash Detection) giữa Kết cấu - Kiến trúc - MEP trên vùng Shared trước khi xuất bản vẽ Published.

### Bước 4: Quản lý phát hành bản vẽ thi công (IFC) và nhật ký RFI/Submittal
  - Mọi bản vẽ phát hành ra công trường phải được đóng dấu/watermark trạng thái 'FOR CONSTRUCTION' từ vùng Published và gắn mã QR trỏ về phiên bản mới nhất trên CDE.
  - Quản lý toàn bộ Phiếu yêu cầu thông tin (RFI) và Trình duyệt mẫu (Submittal) trực tiếp trên CDE để gắn chặt với vị trí bản vẽ.

### Bước 5: Đào tạo nhân sự, kiểm toán dữ liệu định kỳ và đóng gói bàn giao
  - Tổ chức hướng dẫn sử dụng CDE cho 100% cán bộ kỹ thuật các bên trước khi bắt đầu dự án.
  - Cuối dự án, xuất toàn bộ dữ liệu vùng Published và Archive kèm mô hình BIM hoàn công (As-built BIM) bàn giao cho bộ phận Vận hành tòa nhà (FM).

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc Nguồn sự thật duy nhất (Single Source of Truth): Một tài liệu chỉ tồn tại tại một vị trí chính thức trên CDE; tuyệt đối không dùng bản vẽ gửi qua chat/email làm căn cứ thi công.
- Quy tắc đánh số phiên bản ISO 19650: Phiên bản nháp/phối hợp dùng ký hiệu P01, P02 (Preliminary); phiên bản đã phê duyệt chính thức phát hành thi công dùng ký hiệu C01, C02 (Contractual).
- Mọi chuyển trạng thái từ Shared sang Published bắt buộc phải có chữ ký/xác nhận phê duyệt của người có thẩm quyền trên hệ thống (Audit Trail).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Lưu nhiều bản copy cùng một bản vẽ ở nhiều thư mục khác nhau với tên gọi kiểu 'BanVe_Final_SuaLan3_MoiNhat.pdf', gây thi công nhầm phiên bản cũ.
- [!] Không phân quyền chặt chẽ khiến nhà thầu tự ý tải lên hoặc ghi đè bản vẽ mà không qua bước kiểm tra phê duyệt.
- [!] Áp dụng quy ước đặt tên quá phức tạp vượt quá nhu cầu thực tế khiến kỹ sư hiện trường ngại sử dụng và quay lại gửi file qua Zalo.

### Checklist đầu ra bắt buộc
- [ ] Kế hoạch thực hiện BIM & Quản lý thông tin (BEP / CDE Protocol) chuẩn ISO 19650.
- [ ] Bảng Quy ước đặt tên tệp tin (Naming Convention) và Mã trạng thái/Phiên bản.
- [ ] Sơ đồ cấu trúc thư mục 4 vùng (WIP - Shared - Published - Archive) và Ma trận phân quyền.
- [ ] Checklist kiểm soát phát hành bản vẽ thi công (Document Control QA Checklist).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/reb-bim-cde-document-control.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\reb-bim-cde-document-control` (Windows) hoặc `~/.gemini/config/plugins/reb-bim-cde-document-control` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/reb-bim-cde-document-control/` vào `.agents/skills/reb-bim-cde-document-control` hoặc `.claude/skills/reb-bim-cde-document-control`.

### Cấu trúc tệp trong Repository
```text
reb-bim-cde-document-control/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/reb-bim-cde-document-control/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
