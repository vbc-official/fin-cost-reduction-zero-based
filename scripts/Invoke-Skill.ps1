<#
.SYNOPSIS
PowerShell runner for standalone skill repository fin-cost-reduction-zero-based.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fin-cost-reduction-zero-based'
)

$ErrorActionPreference = 'Stop'
$SkillId = '244'
$SkillSlug = 'fin-cost-reduction-zero-based'
$RepoUrl = 'https://github.com/vbc-official/fin-cost-reduction-zero-based.git'

$RequiredInputs = @(
    @{ Field = 'Sổ chi tiết chi phí 12 tháng qua'; Detail = 'Toàn bộ các khoản chi (OpEx, giá vốn, mua ngoài) chi tiết đến từng nhà cung cấp, hợp đồng phần mềm, định mức.' },
    @{ Field = 'Danh sách hợp đồng dịch vụ & Thuê ngoài'; Detail = 'Hợp đồng thuê văn phòng, SaaS/IT, bảo vệ, vệ sinh, agency marketing, tư vấn, logistics.' },
    @{ Field = 'Bản đồ quy trình & Nhân sự'; Detail = 'Cơ cấu nhân sự theo phòng ban, khối lượng công việc và các vị trí kiêm nhiệm/trùng lặp.' },
    @{ Field = 'Mục tiêu tiết kiệm chi phí'; Detail = 'Số tiền hoặc tỷ lệ % chi phí cần cắt giảm ròng trong 3-6 tháng tới.' }
)
$Checklist = @(
    'Bảng phân rã chi phí từ gốc (ZBB Cost Baseline & Decision Packages) toàn công ty.',
    'Danh mục các sáng kiến cắt giảm chi phí (Cost Reduction Initiatives) kèm mức tiết kiệm dự kiến và thời gian hoàn thành.',
    'Bảng phân công Cost Owner theo từng nhóm chi phí và Lịch theo dõi tiết kiệm thực tế (Savings Tracker).',
    'Bản cập nhật định mức chi tiêu mới vào Quy chế tài chính nội bộ.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tái cấu trúc cắt giảm chi phí theo phương pháp Zero-Based Budgeting'
            Category = 'Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn'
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
