# Install tooling playbook into ~/.grok (rules + AGENTS pointer)
param(
    [switch]$Project,
    [string]$KitRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"

if ($Project) {
    $base = Join-Path (Get-Location) ".grok"
    Write-Host "Install mode: PROJECT -> $base"
} else {
    $base = Join-Path $env:USERPROFILE ".grok"
    Write-Host "Install mode: GLOBAL -> $base"
}

$rulesDir = Join-Path $base "rules"
$agentsPath = Join-Path $base "AGENTS.md"
$marker = "<!-- grok-tooling-playbook -->"

New-Item -ItemType Directory -Force -Path $rulesDir | Out-Null

Copy-Item -Force (Join-Path $KitRoot "rules\tooling-playbook.md") (Join-Path $rulesDir "tooling-playbook.md")
Write-Host "  rules: tooling-playbook.md"

$snippet = Get-Content -Raw (Join-Path $KitRoot "agents\AGENTS-snippet.md")
$block = @"
$marker
$snippet
$marker
"@

if (Test-Path $agentsPath) {
    $existing = Get-Content -Raw $agentsPath
    if ($existing -match [regex]::Escape($marker)) {
        $pattern = "(?s)$([regex]::Escape($marker)).*?$([regex]::Escape($marker))"
        $updated = [regex]::Replace($existing, $pattern, $block.TrimEnd() + "`n")
        Set-Content -Path $agentsPath -Value $updated -NoNewline -Encoding utf8
        Write-Host "  AGENTS.md: updated playbook block"
    } else {
        Add-Content -Path $agentsPath -Value "`n`n$block" -Encoding utf8
        Write-Host "  AGENTS.md: appended playbook block"
    }
} else {
    Set-Content -Path $agentsPath -Value $block.TrimStart() -Encoding utf8
    Write-Host "  AGENTS.md: created with playbook block"
}

Write-Host ""
Write-Host "Done. New Grok sessions load ~/.grok/AGENTS.md and rules/tooling-playbook.md"
Write-Host "  Human copy: TOOLING-PLAYBOOK.md in this repo"
Write-Host "  Install kits as needed (superpowers, loops, craftsman, pentest, ...)"
