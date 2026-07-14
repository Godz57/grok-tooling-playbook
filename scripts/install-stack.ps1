# Meta-install: clone (if needed) + install Godz57 Grok kits in recommended order.
# Does not install Docker, Strix binary, ai-memory server, or Playwright - only Grok wrappers/rules.
param(
    [ValidateSet("Core", "Dev", "Security", "Full")]
    [string]$Profile = "Full",
    [switch]$Project,
    [string]$SourceRoot = "",
    [string]$CloneRoot = "",
    [string]$Org = "Godz57",
    [switch]$NoPull,
    [string]$KitRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"

if (-not $SourceRoot) {
    $parent = Split-Path -Parent $KitRoot
    if (Test-Path (Join-Path $parent "grok-superpowers")) {
        $SourceRoot = $parent
    } else {
        $SourceRoot = Join-Path $env:USERPROFILE ".grok\src"
    }
}

if (-not $CloneRoot) {
    $CloneRoot = $SourceRoot
}

$allOrder = @(
    "grok-tooling-playbook",
    "grok-superpowers",
    "grok-craftsman",
    "grok-loops",
    "grok-pentest",
    "grok-strix",
    "grok-cyber-skills",
    "grok-ai-memory"
)

$profiles = @{
    Core     = @("grok-tooling-playbook", "grok-superpowers", "grok-craftsman")
    Dev      = @("grok-tooling-playbook", "grok-superpowers", "grok-craftsman", "grok-loops", "grok-ai-memory")
    Security = @("grok-tooling-playbook", "grok-superpowers", "grok-craftsman", "grok-pentest", "grok-strix", "grok-cyber-skills")
    Full     = $allOrder
}

$kits = $profiles[$Profile]
if (-not $kits) { throw "Unknown profile: $Profile" }

Write-Host "=== Godz57 Grok stack install ==="
Write-Host "  Profile:     $Profile"
Write-Host "  SourceRoot:  $SourceRoot"
Write-Host "  CloneRoot:   $CloneRoot"
Write-Host "  Target:      $(if ($Project) { 'PROJECT ./.grok' } else { 'GLOBAL ~/.grok' })"
Write-Host "  Kits:        $($kits -join ', ')"
Write-Host ""

New-Item -ItemType Directory -Force -Path $CloneRoot | Out-Null

function Resolve-KitPath {
    param([string]$Name)
    if ($Name -eq "grok-tooling-playbook" -and (Test-Path (Join-Path $KitRoot "scripts\install.ps1"))) {
        return $KitRoot
    }
    $local = Join-Path $SourceRoot $Name
    if (Test-Path (Join-Path $local "scripts\install.ps1")) {
        return $local
    }
    $cloned = Join-Path $CloneRoot $Name
    if (Test-Path (Join-Path $cloned "scripts\install.ps1")) {
        return $cloned
    }
    return $null
}

function Ensure-Kit {
    param([string]$Name)
    $path = Resolve-KitPath -Name $Name
    if ($path) {
        if (-not $NoPull -and (Test-Path (Join-Path $path ".git"))) {
            Write-Host "  pull: $Name"
            try {
                git -C $path pull --ff-only 2>$null | Out-Null
            } catch {
                Write-Host "    (pull skipped/failed - using local copy)"
            }
        } else {
            Write-Host "  local: $Name -> $path"
        }
        return $path
    }

    $dest = Join-Path $CloneRoot $Name
    $url = "https://github.com/$Org/$Name.git"
    Write-Host "  clone: $url"
    git clone --depth 1 $url $dest
    if (-not (Test-Path (Join-Path $dest "scripts\install.ps1"))) {
        throw "Clone missing install.ps1: $dest"
    }
    return $dest
}

$failed = @()
$ok = @()

foreach ($name in $kits) {
    Write-Host ""
    Write-Host "---- $name ----"
    try {
        $path = Ensure-Kit -Name $name
        $install = Join-Path $path "scripts\install.ps1"
        if ($Project) {
            & $install -Project
        } else {
            & $install
        }
        $ok += $name
    } catch {
        Write-Host "  FAILED: $_" -ForegroundColor Red
        $failed += $name
    }
}

Write-Host ""
Write-Host "=== Summary ==="
Write-Host "  OK:     $($ok -join ', ')"
if ($failed.Count -gt 0) {
    Write-Host "  FAILED: $($failed -join ', ')" -ForegroundColor Red
    Write-Host "  Re-run failed kits manually after fixing prerequisites (git, network, Python for pentest)."
    exit 1
}

Write-Host ""
Write-Host "Stack installed. Next:"
Write-Host "  1. Open a NEW Grok session (loads AGENTS.md + rules)"
Write-Host "  2. Ask: 'qual kit uso pra X?' or start with /superpowers"
Write-Host "  3. Optional upstream (not auto-installed):"
Write-Host "     - Docker + Strix CLI + LLM key  (for /strix-scan)"
Write-Host "     - ai-memory server on :49374     (for /memory-handoff)"
Write-Host "     - npm i -g @playwright/cli       (browser smoke)"
Write-Host "  Playbook: https://github.com/$Org/grok-tooling-playbook"
