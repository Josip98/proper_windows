# Curated preference tweaks — treat like dotfiles: add lines deliberately.
# Captured from my baseline machine (Win11 Pro 25H2, Aug 2026).
$ErrorActionPreference = 'Stop'

$adv  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
$pers = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'
if (-not (Test-Path $pers)) { New-Item -Path $pers -Force | Out-Null }

Set-ItemProperty $adv  HideFileExt          0   # show file extensions
Set-ItemProperty $adv  Hidden               1   # show hidden files
Set-ItemProperty $adv  TaskbarAl            0   # taskbar aligned left, not centered
Set-ItemProperty $adv  ShowTaskViewButton   0   # hide Task View button
Set-ItemProperty $pers AppsUseLightTheme    0   # dark mode: apps
Set-ItemProperty $pers SystemUsesLightTheme 0   # dark mode: system/taskbar

Write-Host "Tweaks applied. Restarting Explorer so they take effect..."
Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
