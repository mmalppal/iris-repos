# iris-repos

One-click downloader for the public GitHub repos that augment Iris (Claude Code) on a fresh Windows machine.

## What it grabs

- [`rtk-ai/rtk`](https://github.com/rtk-ai/rtk) — token-saving CLI proxy
- [`Bill-Stewart/SyncthingWindowsSetup`](https://github.com/Bill-Stewart/SyncthingWindowsSetup) — Syncthing installer for Windows
- [`upstash/context7`](https://github.com/upstash/context7) — up-to-date library docs MCP

## Use

```powershell
git clone https://github.com/mmalppal/iris-repos.git
cd iris-repos
.\Get-IrisRepos.cmd
```

Or download `Get-IrisRepos.ps1` + `Get-IrisRepos.cmd` directly and double-click the `.cmd`. Defaults to `~\Documents\lab\`; existing folders are skipped, so re-running is safe.

To add more repos, edit the `$repos` array at the top of the `.ps1`.
