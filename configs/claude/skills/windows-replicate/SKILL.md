---
name: windows-replicate
description: Capture or apply my reproducible Windows setup (winget packages, registry preferences, config files) using my proper_windows repo. Use when the user wants to sync/snapshot this Windows machine's setup, bootstrap a new Windows PC, or add a package/tweak/config to their portable setup.
---

# windows-replicate

My Windows setup lives in a git repo (`proper_windows`), the Windows counterpart of my
Arch/Hyprland dotfiles. Find it at `%USERPROFILE%\Desktop\proper_windows` or
`%USERPROFILE%\proper_windows`; if absent, ask for the remote URL and clone it.

Repo layout: `capture.ps1` (machine → repo), `apply.ps1` (repo → machine),
`packages/winget.json` (winget export manifest), `registry/tweaks.ps1` (curated
Set-ItemProperty lines), `configs/files.txt` (repo-path | live-path manifest) + `configs/`.

## Modes

Pick the mode from the user's argument/intent:

**capture** (default; "sync", "snapshot", "update repo"):
1. Run `powershell -NoProfile -ExecutionPolicy Bypass -File <repo>\capture.ps1`
2. Show `git status`/`git diff --stat`, summarize what changed (new packages, config drift)
3. Commit with a short message and push if a remote is configured

**apply** ("bootstrap", "new machine", "restore"):
1. Warn that this overwrites live configs and installs all packages; confirm first
2. Run `powershell -NoProfile -ExecutionPolicy Bypass -File <repo>\apply.ps1`
   (supports `-SkipPackages`, `-SkipRegistry`, `-SkipConfigs`)
3. Afterwards, diff `packages\full-list.txt` against `winget list` and report apps
   that still need manual installation

**add** ("track this file/setting/app"):
- Config file → append a `repo-path | live-path` line to `configs/files.txt`
  (use `%USERPROFILE%`/`%LOCALAPPDATA%` env vars, never hardcoded user names), then run capture
- Registry preference → add a commented `Set-ItemProperty` line to `registry/tweaks.ps1`
  and apply it live so machine and repo stay in sync
- App → `winget install` it, then run capture so it lands in `winget.json`

## Rules

- Registry tweaks are HKCU, curated, one commented line each — never dump whole hives
- Before committing captured configs, scan them for tokens/keys/secrets; if found,
  drop the file from the commit and tell the user
- Keep everything Windows PowerShell 5.1-compatible (fresh machines have no pwsh7)
