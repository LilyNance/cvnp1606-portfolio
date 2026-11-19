# CVNP1606 Week 13 Evidence Collection Script

$lines = @()

$lines += "=== CVNP1606-W13 Evidence Report ==="
$lines += "Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$lines += "Host: $env:COMPUTERNAME"
$lines += ""

$lines += "[INSTALLED APPLICATIONS]"

try {
    $apps = Get-CimInstance Win32_Product -ErrorAction SilentlyContinue | Select-Object -First 10

    if ($apps) {
        foreach ($app in $apps) {
            $lines += "  $($app.Name) - $($app.Version)"
        }
    }
    else {
        $lines += "  No applications returned."
    }
}
catch {
    $lines += "  Application query failed."
}

$lines += ""

$lines += "[INTUNE IME LOG]"

$imePath = "$env:ProgramData\Microsoft\IntuneManagementExtension\Logs\IntuneManagementExtension.log"

if (Test-Path $imePath) {
    $lines += "  IME log FOUND"
}
else {
    $lines += "  IME log NOT FOUND"
}

$lines += ""

$lines += "[REQUIRED FILES]"

$requiredFiles = @(
    "app-deployment-worksheet.md",
    "change-control-note.md",
    "README.md",
    "m365-apps-config-summary.md",
    "ai-disclosure.md"
)

foreach ($file in $requiredFiles) {

    $path = Join-Path $PSScriptRoot $file

    if (Test-Path $path) {
        $lines += "  $file : FOUND"
    }
    else {
        $lines += "  $file : NOT FOUND"
    }
}

$lines += ""
$lines += "Commit evidence-report.txt to GitHub."

$reportPath = Join-Path $PSScriptRoot "evidence-report.txt"

$lines | Out-File $reportPath -Encoding utf8

Write-Host ""
Write-Host "Evidence report created:"
Write-Host $reportPath
Write-Host ""

Get-Content $reportPath

