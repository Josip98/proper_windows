# proper_windows

Reproducible Windows setup — the Windows counterpart of my Arch/Hyprland dotfiles repos.
Clone this on a fresh machine, run one script, and get my packages, settings, and configs back.

## New machine

```powershell
# in an elevated PowerShell:
Set-ExecutionPolicy -Scope Process Bypass -Force
git clone <this-repo-url> $HOME\proper_windows
cd $HOME\proper_windows
.\apply.ps1
```

`apply.ps1` will:

1. Install every package in `packages/winget.json` via `winget import`
2. Apply the registry preferences in `registry/tweaks.ps1` (Explorer, taskbar, theme…)
3. Copy config files from `configs/` to their live locations (mapping in `configs/files.txt`)

## Keeping it up to date (current machine)

```powershell
.\capture.ps1    # re-export packages + copy live configs into the repo
git add -A; git commit -m "sync"; git push
```

Or just run the `windows-replicate` Claude Code skill: `/windows-replicate capture`.

## Layout

```
apply.ps1            bootstrap a new machine
capture.ps1          snapshot this machine into the repo
packages/winget.json winget export manifest (apps)
packages/full-list.txt  everything `winget list` sees, for reference
registry/tweaks.ps1  curated preference tweaks (edit deliberately, like dotfiles)
configs/files.txt    manifest: repo-path | live-path (env vars allowed)
configs/...          the tracked config files themselves
```

## Notes

- `winget export` only captures apps that exist in winget sources. Anything else
  (store-only or manually installed) is listed in `packages/full-list.txt` — check it
  after a fresh apply and install stragglers by hand.
- `registry/tweaks.ps1` is code, not a dump: add new tweaks as explicit
  `Set-ItemProperty` lines so the repo stays readable and intentional.
