# Snapshot this machine into the repo: packages + live config files.
$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot

New-Item -ItemType Directory -Force "$repo\packages" | Out-Null

Write-Host "Exporting winget package manifest..."
winget export -o "$repo\packages\winget.json" --accept-source-agreements | Out-Null
winget list --accept-source-agreements | Out-File "$repo\packages\full-list.txt" -Encoding utf8

Write-Host "Copying live configs into repo..."
Get-Content "$repo\configs\files.txt" | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith('#') } | ForEach-Object {
    $parts = $_ -split '\|'
    $repoRel = $parts[0].Trim()
    $live = [Environment]::ExpandEnvironmentVariables($parts[1].Trim())
    if (Test-Path $live) {
        $dest = Join-Path $repo "configs\$repoRel"
        New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
        Copy-Item $live $dest -Force
        Write-Host "  + $repoRel"
    } else {
        Write-Host "  . skipped (not on this machine): $live"
    }
}

Write-Host "Done. Review with 'git diff', then: git add -A; git commit -m sync; git push"
