# Get-IrisRepos.ps1
# Downloads public GitHub repos that augment Iris (Claude Code) on this machine.
# Add more entries to $repos to extend.

$ErrorActionPreference = 'Stop'
$ProgressPreference    = 'SilentlyContinue'  # speeds up Invoke-WebRequest

$repos = @(
    @{ Owner = 'rtk-ai';       Name = 'rtk';                   Folder = 'rtk-master' },
    @{ Owner = 'Bill-Stewart'; Name = 'SyncthingWindowsSetup'; Folder = 'SyncthingWindowsSetup-main' },
    @{ Owner = 'upstash';      Name = 'context7';              Folder = 'context7-master' }
)

$defaultTarget = Join-Path $env:USERPROFILE 'Documents\lab'
$target = Read-Host "Where to put repos? (Enter for $defaultTarget)"
if ([string]::IsNullOrWhiteSpace($target)) { $target = $defaultTarget }

New-Item -ItemType Directory -Path $target -Force | Out-Null

foreach ($r in $repos) {
    $dest = Join-Path $target $r.Folder
    if (Test-Path $dest) {
        Write-Host "[skip]     $($r.Folder)  (already at $dest)" -ForegroundColor DarkGray
        continue
    }

    $api    = "https://api.github.com/repos/$($r.Owner)/$($r.Name)"
    $branch = (Invoke-RestMethod -Uri $api -Headers @{ 'User-Agent' = 'iris-setup' }).default_branch
    $zipUrl = "https://github.com/$($r.Owner)/$($r.Name)/archive/refs/heads/$branch.zip"

    $tmpZip     = Join-Path $env:TEMP "$($r.Name)-$branch.zip"
    $tmpExtract = Join-Path $env:TEMP "$($r.Name)-extract"

    Write-Host "[download] $($r.Owner)/$($r.Name)@$branch"
    Invoke-WebRequest -Uri $zipUrl -OutFile $tmpZip -UseBasicParsing

    if (Test-Path $tmpExtract) { Remove-Item $tmpExtract -Recurse -Force }
    Expand-Archive -Path $tmpZip -DestinationPath $tmpExtract -Force

    # GitHub zips wrap everything in a single top-level folder; lift it out and rename.
    $inner = Get-ChildItem -Path $tmpExtract -Directory | Select-Object -First 1
    Move-Item -Path $inner.FullName -Destination $dest

    Remove-Item $tmpZip -Force
    Remove-Item $tmpExtract -Recurse -Force
    Write-Host "[ok]       $dest" -ForegroundColor Green
}

Write-Host ""
Write-Host "Done. Repos in $target" -ForegroundColor Cyan
