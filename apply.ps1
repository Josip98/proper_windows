# Bootstrap a machine from this repo: packages + registry prefs + configs.
param(
    [switch]$SkipPackages,
    [switch]$SkipRegistry,
    [switch]$SkipConfigs
)
$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot

if (-not $SkipPackages) {
    Write-Host "== Installing packages from packages\winget.json =="
    winget import -i "$repo\packages\winget.json" --accept-package-agreements --accept-source-agreements --ignore-unavailable
}

if (-not $SkipRegistry) {
    Write-Host "== Applying registry preferences =="
    & "$repo\registry\tweaks.ps1"
}

if (-not $SkipConfigs) {
    Write-Host "== Restoring config files =="
    Get-Content "$repo\configs\files.txt" | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith('#') } | ForEach-Object {
        $parts = $_ -split '\|'
        $src = Join-Path $repo "configs\$($parts[0].Trim())"
        $live = [Environment]::ExpandEnvironmentVariables($parts[1].Trim())
        if (Test-Path $src) {
            New-Item -ItemType Directory -Force (Split-Path $live) | Out-Null
            Copy-Item $src $live -Force
            Write-Host "  + $live"
        }
    }
}

Write-Host "Done. Check packages\full-list.txt for apps winget could not cover."
