<#
.SYNOPSIS
PowerShell runner for standalone skill repository sls-daily-sales-standup-coaching.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sls-daily-sales-standup-coaching'
)

$ErrorActionPreference = 'Stop'
$SkillId = '200'
$SkillSlug = 'sls-daily-sales-standup-coaching'
$RepoUrl = 'https://github.com/vbc-official/sls-daily-sales-standup-coaching.git'

$RequiredInputs = @(
    @{ Field = 'Chỉ số phễu cá nhân từng Sales'; Detail = 'Số cuộc gọi/tin nhắn, tỷ lệ kết nối, tỷ lệ hẹn Discovery, tỷ lệ lên Proposal, tỷ lệ Closed-Won trong 30 ngày qua.' },
    @{ Field = 'Bản ghi âm cuộc gọi / Lịch sử chat'; Detail = '2-3 đoạn hội thoại thực tế mỗi tuần (1 ca thành công và 1 ca thất bại/bị từ chối) của từng nhân viên.' },
    @{ Field = 'Mục tiêu ngày/tuần của đội'; Detail = 'Chỉ tiêu hoạt động tối thiểu (Daily Activity Targets) và các Deal trọng điểm cần chốt trong tuần.' },
    @{ Field = 'Lịch trình quản lý'; Detail = 'Khung giờ cố định đầu ngày (15 phút) và lịch 1-1 hàng tuần (30 phút/nhân viên).' }
)
$Checklist = @(
    'Chương trình điều phối Họp đầu ngày 15 phút (Daily Standup Agenda & Rules).',
    'Bảng chẩn đoán điểm nghẽn kỹ năng theo Phễu chuyển đổi cá nhân.',
    'Phiếu chấm điểm & Kèm cặp cuộc gọi/chat 1-1 (Coaching Scorecard).',
    'Kế hoạch hành động tuần và Thư viện mẫu hội thoại xuất sắc của đội Sales.'
)

$WorkflowSteps = @(
    @{ Step = 'Điều hành Họp đầu ngày (Daily Standup) đúng 15 phút'; Actions = @('Tổ chức đúng giờ cố định đầu ca (ví dụ: 08:45 - 09:00), mọi người đứng hoặc bật camera tập trung.', 'Mỗi nhân viên trả lời nhanh trong 60 giây 3 ý: Hôm qua chốt được gì/học được gì? Hôm nay 1-2 việc ưu tiên nhất để ra số là gì? Có cần sếp/đồng đội hỗ trợ gì không?') },
    @{ Step = 'Chẩn đoán điểm nghẽn từng nhân viên qua Phễu chuyển đổi'; Actions = @('So sánh tỷ lệ chuyển đổi từng chặng của từng nhân viên với mức trung bình của đội (Benchmark).', 'Xác định đúng 1 kỹ năng ưu tiên kèm cặp cho mỗi người trong tuần (ví dụ: Người A gọi nhiều nhưng ít hẹn -> kèm kỹ năng mở đầu 15s; Người B nhiều báo giá nhưng ít chốt -> kèm kỹ năng Discovery/Xử lý từ chối).') },
    @{ Step = 'Tổ chức buổi Kèm cặp 1-1 và Nghe lại cuộc gọi (Call/Chat Review)'; Actions = @('Dành 30 phút mỗi tuần với từng nhân viên: Để nhân viên tự nghe lại cuộc gọi và tự nhận xét trước (''Em thấy đoạn nào làm tốt, đoạn nào có thể làm khác?'').', 'Quản lý góp ý cụ thể theo mô hình SBI, sau đó diễn tập lại (Role-play) đúng tình huống đó 1-2 lần để nhân viên nhớ phản xạ mới.') },
    @{ Step = 'Nhân bản bí quyết của Top Performer (Peer Learning)'; Actions = @('Trích xuất các đoạn ghi âm/tin nhắn chốt đơn xuất sắc của nhân viên giỏi nhất đưa vào Thư viện mẫu (Call/Chat Library) cho cả đội học tập.', 'Tạo không khí thi đua lành mạnh, công nhận kịp thời các nỗ lực đúng quy trình ngay trong buổi Standup sáng.') },
    @{ Step = 'Theo dõi tiến bộ sau kèm cặp (Coaching Accountability)'; Actions = @('Chốt 1 hành động thực hành cụ thể nhân viên phải áp dụng trong tuần tới và ghi nhận vào sổ theo dõi Coaching.', 'Kiểm tra lại sự cải thiện của chỉ số mục tiêu sau 2-4 tuần.') }
)
$Rules = @(
    'Quy tắc 15 phút Standup: Tuyệt đối không giải quyết vấn đề chi tiết của 1 cá nhân trong buổi Standup chung; nếu cần hỗ trợ sâu thì hẹn gặp riêng ngay sau buổi họp.',
    'Quy tắc 1 Kỹ năng/Tuần: Mỗi lần Coaching chỉ tập trung sửa tối đa 1-2 điểm yếu lớn nhất để nhân viên thực hành được ngay, không nhồi nhét 10 lỗi cùng lúc.',
    'Tỷ lệ thời gian Coaching lý tưởng của Sales Manager: Dành ít nhất 20-30% thời gian làm việc để kèm cặp đội ngũ thay vì chỉ ngồi họp và làm báo cáo.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình họp đầu ngày (Daily Standup) và kèm cặp cải thiện tỷ lệ chốt'
            Category = 'Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng'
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
