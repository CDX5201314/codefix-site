# CodeFix 报价计算器 / Price Calculator

function Show-Menu {
    Clear-Host
    Write-Host @"

╔══════════════════════════════════════╗
║     CodeFix 报价计算器 v1.0          ║
║     Code Fix Price Calculator        ║
╚══════════════════════════════════════╝

"@ -ForegroundColor Cyan
    Write-Host "1. 🐛 Bug 修复报价"
    Write-Host "2. ✨ 功能开发报价"
    Write-Host "3. 🔧 代码重构报价"
    Write-Host "4. 🚀 性能优化报价"
    Write-Host "5. 📦 整包项目报价"
    Write-Host "6. 📋 快速评估（推荐）"
    Write-Host "Q. 退出"
    Write-Host ""
}

function Get-BugPrice {
    Write-Host "`n🐛 Bug 修复报价" -ForegroundColor Yellow
    $severity = Read-Host "严重程度 (1=简单 2=中等 3=复杂) [默认:1]"
    if ($severity -eq "" -or $severity -eq "1") { $price = 99; $desc = "简单Bug" }
    elseif ($severity -eq "2") { $price = 199; $desc = "中等Bug" }
    elseif ($severity -eq "3") { $price = 399; $desc = "复杂Bug" }
    else { $price = 99; $desc = "简单Bug" }
    
    $urgent = Read-Host "加急？(y/n) [默认:n]"
    if ($urgent -eq "y") { $price = $price * 1.5 }
    
    Write-Host "`n报价: ¥$price ($desc$(if($urgent -eq 'y'){', 加急'}))" -ForegroundColor Green
    return $price
}

function Get-FeaturePrice {
    Write-Host "`n✨ 功能开发报价" -ForegroundColor Yellow
    $hours = Read-Host "预估工时（小时）[默认:8]"
    if ($hours -eq "") { $hours = 8 }
    $rate = 50  # ¥50/小时
    $price = [int]$hours * $rate
    Write-Host "报价: ¥$price（${hours}小时 × ¥${rate}/小时）" -ForegroundColor Green
    return $price
}

function Get-RefactorPrice {
    Write-Host "`n🔧 代码重构报价" -ForegroundColor Yellow
    $files = Read-Host "预估文件数 [默认:5]"
    if ($files -eq "") { $files = 5 }
    $price = [int]$files * 80  # ¥80/文件
    Write-Host "报价: ¥$price（${files}个文件 × ¥80/文件）" -ForegroundColor Green
    return $price
}

function Get-PerfPrice {
    Write-Host "`n🚀 性能优化报价" -ForegroundColor Yellow
    $scope = Read-Host "范围 (1=单接口 2=单页面 3=整体) [默认:2]"
    if ($scope -eq "1") { $price = 199 }
    elseif ($scope -eq "2" -or $scope -eq "") { $price = 499 }
    elseif ($scope -eq "3") { $price = 1299 }
    Write-Host "报价: ¥$price" -ForegroundColor Green
    return $price
}

function Get-ProjectPrice {
    Write-Host "`n📦 整包项目报价" -ForegroundColor Yellow
    $days = Read-Host "预估工期（天）[默认:5]"
    if ($days -eq "") { $days = 5 }
    $price = [int]$days * 400  # ¥400/天
    Write-Host "报价: ¥$price（${days}天 × ¥400/天）" -ForegroundColor Green
    Write-Host "💡 建议报价范围: ¥$([math]::Round($price*0.8)) - ¥$([math]::Round($price*1.2))" -ForegroundColor DarkYellow
    return $price
}

function Get-QuickQuote {
    Write-Host "`n📋 快速评估" -ForegroundColor Yellow
    Write-Host "简单描述你的需求，我来评估报价`n" -ForegroundColor DarkYellow
    
    $type = Read-Host "类型 (bug/feature/refactor/perf/project)"
    $complexity = Read-Host "复杂度 (1-5) [默认:2]"
    if ($complexity -eq "") { $complexity = "2" }
    $hours = Read-Host "预估耗时（小时）"
    
    $basePrice = 0
    switch($type) {
        "bug" { $basePrice = 99 }
        "feature" { $basePrice = 299 }
        "refactor" { $basePrice = 199 }
        "perf" { $basePrice = 299 }
        "project" { $basePrice = 999 }
        default { $basePrice = 199 }
    }
    
    $complexityMultiplier = 1 + ([int]$complexity - 1) * 0.3
    $timeMultiplier = 1
    if ($hours -ne "") { $timeMultiplier = [math]::Max(1, [int]$hours / 4) }
    
    $finalPrice = [math]::Round($basePrice * $complexityMultiplier * $timeMultiplier / 50) * 50
    $finalPrice = [math]::Max($finalPrice, $basePrice)
    
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host "建议报价: ¥$finalPrice" -ForegroundColor Green
    Write-Host "报价范围: ¥$([math]::Round($finalPrice*0.8)) - ¥$([math]::Round($finalPrice*1.5))" -ForegroundColor DarkYellow
    Write-Host "谈判底线: ¥$([math]::Round($finalPrice*0.6))" -ForegroundColor DarkRed
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    return $finalPrice
}

# Main loop
do {
    Show-Menu
    $choice = Read-Host "请选择"
    
    switch($choice) {
        "1" { Get-BugPrice }
        "2" { Get-FeaturePrice }
        "3" { Get-RefactorPrice }
        "4" { Get-PerfPrice }
        "5" { Get-ProjectPrice }
        "6" { Get-QuickQuote }
        "q" { break }
        "Q" { break }
        default { Write-Host "无效输入" -ForegroundColor Red }
    }
    
    if ($choice -ne "q" -and $choice -ne "Q") {
        Write-Host "`n按任意键继续..." -ForegroundColor DarkGray
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    }
} while ($choice -ne "q" -and $choice -ne "Q")

Write-Host "`n加油赚钱！💪" -ForegroundColor Cyan
