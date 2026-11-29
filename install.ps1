# Installs this Claude Code setup for the current user (Windows / PowerShell 5+).
#   - copies every folder in .\skills to %USERPROFILE%\.claude\skills
#     (an existing skill with the same name is moved to a dated backup first)
#   - merges CLAUDE.global.md into %USERPROFILE%\.claude\CLAUDE.md inside a marked
#     block, so other instructions in that file are kept and re-running updates it.
$ErrorActionPreference = 'Stop'

$here      = Split-Path -Parent $MyInvocation.MyCommand.Path
$claude    = Join-Path $env:USERPROFILE '.claude'
$skillsDst = Join-Path $claude 'skills'
$stamp     = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup    = Join-Path $claude "skills-backup-$stamp"

New-Item -ItemType Directory -Force -Path $skillsDst | Out-Null

$installed = 0
Get-ChildItem -Path (Join-Path $here 'skills') -Directory | ForEach-Object {
  $target = Join-Path $skillsDst $_.Name
  if (Test-Path $target) {
    New-Item -ItemType Directory -Force -Path $backup | Out-Null
    Move-Item -Path $target -Destination (Join-Path $backup $_.Name)
  }
  Copy-Item -Path $_.FullName -Destination $target -Recurse
  $installed++
}

$begin = '<!-- claude-setup:begin (managed by claude-setup/install; edits inside are overwritten) -->'
$end   = '<!-- claude-setup:end -->'
$block = $begin + "`n" + (Get-Content -Raw -Encoding UTF8 (Join-Path $here 'CLAUDE.global.md')).Trim() + "`n" + $end

$claudeMd = Join-Path $claude 'CLAUDE.md'
if (Test-Path $claudeMd) {
  $current = Get-Content -Raw -Encoding UTF8 $claudeMd
  $pattern = [regex]::Escape($begin) + '[\s\S]*?' + [regex]::Escape($end)
  if ($current -match $pattern) {
    $merged = [regex]::Replace($current, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $block })
  } else {
    Copy-Item $claudeMd "$claudeMd.backup-$stamp"
    $merged = $current.TrimEnd() + "`n`n" + $block + "`n"
  }
} else {
  $merged = $block + "`n"
}
[System.IO.File]::WriteAllText($claudeMd, $merged, (New-Object System.Text.UTF8Encoding($false)))

Write-Host "Installed $installed skills into $skillsDst"
if (Test-Path $backup) { Write-Host "Previous versions of replaced skills: $backup" }
Write-Host "Merged global instructions into $claudeMd"
Write-Host 'Start a new Claude Code session to load them.'
