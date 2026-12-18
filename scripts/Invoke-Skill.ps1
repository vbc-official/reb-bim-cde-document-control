<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-bim-cde-document-control.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-bim-cde-document-control'
)

$ErrorActionPreference = 'Stop'
$SkillId = '350'
$SkillSlug = 'reb-bim-cde-document-control'
$RepoUrl = 'https://github.com/vbc-official/reb-bim-cde-document-control.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin dự án và các bên tham gia'; Detail = 'Mã dự án, danh sách các bên (Chủ đầu tư, QLDA, Tư vấn thiết kế Kiến trúc/Kết cấu/MEP, Tổng thầu, TVGS).' },
    @{ Field = 'Nền tảng CDE lựa chọn'; Detail = 'Autodesk Construction Cloud (ACC/BIM 360), Trimble Connect, Procore, Aconex hoặc cấu trúc thư mục đám mây có phân quyền.' },
    @{ Field = 'Phạm vi tài liệu quản lý'; Detail = 'Mô hình 3D BIM (RVT, IFC), bản vẽ 2D (PDF, DWG), RFI, đệ trình vật liệu (Submittal), biên bản nghiệm thu.' },
    @{ Field = 'Yêu cầu bảo mật và phân quyền'; Detail = 'Ma trận phân quyền xem, tải lên, phê duyệt và phát hành cho từng vai trò (Role-based Access Control).' }
)
$Checklist = @(
    'Kế hoạch thực hiện BIM & Quản lý thông tin (BEP / CDE Protocol) chuẩn ISO 19650.',
    'Bảng Quy ước đặt tên tệp tin (Naming Convention) và Mã trạng thái/Phiên bản.',
    'Sơ đồ cấu trúc thư mục 4 vùng (WIP - Shared - Published - Archive) và Ma trận phân quyền.',
    'Checklist kiểm soát phát hành bản vẽ thi công (Document Control QA Checklist).'
)

$WorkflowSteps = @(
    @{ Step = 'Thiết lập cấu trúc 4 vùng trạng thái chuẩn ISO 19650 trên CDE'; Actions = @('Tạo 4 không gian làm việc tách biệt: (1) WIP (Work In Progress - Đang thực hiện nội bộ từng bộ môn), (2) Shared (Đã kiểm tra để các bộ môn khác tham chiếu phối hợp), (3) Published (Đã được Chủ đầu tư/TVGS phê duyệt để thi công), (4) Archive (Lưu trữ lịch sử các phiên bản cũ).', 'Tuyệt đối không cho phép công trường thi công dựa trên tài liệu đang nằm ở vùng WIP hoặc Shared.') },
    @{ Step = 'Ban hành Quy ước đặt tên tệp tin (File Naming Convention) chuẩn'; Actions = @('Thống nhất cấu trúc mã hóa tên file theo ISO 19650: [Mã Dự án]-[Đơn vị khởi tạo]-[Phân khu/Tòa]-[Cao trình/Tầng]-[Loại tài liệu]-[Bộ môn]-[Số thứ tự].', 'Tách riêng siêu dữ liệu (Metadata) gồm: Mã trạng thái (Status Code: S0, S1, S3, A1...) và Số phiên bản (Revision: P01.01, C01).') },
    @{ Step = 'Thiết lập luồng phê duyệt (Approval Workflow) và kiểm tra xung đột (Clash Detection)'; Actions = @('Cấu hình luồng duyệt tự động khi chuyển tài liệu từ WIP -> Shared -> Published (người kiểm tra bộ môn -> Điều phối viên BIM -> Chủ đầu tư/TVGS phê duyệt).', 'Thực hiện họp phối hợp mô hình định kỳ (Clash Detection) giữa Kết cấu - Kiến trúc - MEP trên vùng Shared trước khi xuất bản vẽ Published.') },
    @{ Step = 'Quản lý phát hành bản vẽ thi công (IFC) và nhật ký RFI/Submittal'; Actions = @('Mọi bản vẽ phát hành ra công trường phải được đóng dấu/watermark trạng thái ''FOR CONSTRUCTION'' từ vùng Published và gắn mã QR trỏ về phiên bản mới nhất trên CDE.', 'Quản lý toàn bộ Phiếu yêu cầu thông tin (RFI) và Trình duyệt mẫu (Submittal) trực tiếp trên CDE để gắn chặt với vị trí bản vẽ.') },
    @{ Step = 'Đào tạo nhân sự, kiểm toán dữ liệu định kỳ và đóng gói bàn giao'; Actions = @('Tổ chức hướng dẫn sử dụng CDE cho 100% cán bộ kỹ thuật các bên trước khi bắt đầu dự án.', 'Cuối dự án, xuất toàn bộ dữ liệu vùng Published và Archive kèm mô hình BIM hoàn công (As-built BIM) bàn giao cho bộ phận Vận hành tòa nhà (FM).') }
)
$Rules = @(
    'Nguyên tắc Nguồn sự thật duy nhất (Single Source of Truth): Một tài liệu chỉ tồn tại tại một vị trí chính thức trên CDE; tuyệt đối không dùng bản vẽ gửi qua chat/email làm căn cứ thi công.',
    'Quy tắc đánh số phiên bản ISO 19650: Phiên bản nháp/phối hợp dùng ký hiệu P01, P02 (Preliminary); phiên bản đã phê duyệt chính thức phát hành thi công dùng ký hiệu C01, C02 (Contractual).',
    'Mọi chuyển trạng thái từ Shared sang Published bắt buộc phải có chữ ký/xác nhận phê duyệt của người có thẩm quyền trên hệ thống (Audit Trail).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Chuẩn hóa quản lý bản vẽ, hồ sơ kỹ thuật trên Môi trường dữ liệu chung (CDE)'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
