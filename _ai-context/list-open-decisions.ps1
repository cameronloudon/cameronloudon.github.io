<#
Lists the open Open Decisions in PROJECT_STATE.md.

Since 2026-12-18 (ICM restructure, Open Decision #68) PROJECT_STATE.md's
table holds open decisions only: a decision is open if it has a row there.
Closed decisions live in _ai-context/decisions-archive.md as
"## Decision #N" entries.

Why the rewrite: the previous version decided "open" from the Gate column
(open unless the Gate cell was exactly an em-dash). Open rows also use an
em-dash Gate, so it reported "No genuinely open Open Decisions found" while
four were open (found 2026-12-18, ICM step-2 audit). Reading the table
itself as the open list removes the need to interpret any cell.

Safety net: a row whose number also has an archive entry is reported as a
finding (a closed row left behind in the table), and the script exits 2.

Exit codes: 0 = listed cleanly; 1 = file missing or table not found;
2 = a row is also in the archive.

Usage:
  .\_ai-context\list-open-decisions.ps1
#>

param(
    [string]$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
)

$projectStatePath = Join-Path $RepoRoot "PROJECT_STATE.md"
$archivePath = Join-Path $RepoRoot "_ai-context\decisions-archive.md"
foreach ($p in @($projectStatePath, $archivePath)) {
    if (-not (Test-Path $p)) { Write-Error "Not found: $p"; exit 1 }
}

# Explicit UTF-8 read: PowerShell 5.1 misreads BOM-less UTF-8 otherwise.
$lines = [System.IO.File]::ReadAllLines($projectStatePath, [System.Text.Encoding]::UTF8)
$archiveText = [System.IO.File]::ReadAllText($archivePath, [System.Text.Encoding]::UTF8)

# Only rows inside the "## Open Decisions" section count, so a numbered row
# in some other table can never be mistaken for a decision.
$inSection = $false
$sectionFound = $false
$rows = @()
foreach ($line in $lines) {
    if ($line -match '^## ') {
        $inSection = ($line -match '^## Open Decisions')
        if ($inSection) { $sectionFound = $true }
        continue
    }
    if (-not $inSection) { continue }
    if ($line -match '^\|\s*(\d+)\s*\|([^|]*)\|') {
        $item = $Matches[2].Trim()
        if ($item.Length -gt 110) { $item = $item.Substring(0, 110) + "..." }
        $rows += [PSCustomObject]@{ Number = [int]$Matches[1]; Item = $item }
    }
}

if (-not $sectionFound) {
    Write-Error "No '## Open Decisions' section found in PROJECT_STATE.md - the file's format has changed."
    exit 1
}

$archived = @([regex]::Matches($archiveText, '(?m)^## Decision #(\d+)') | ForEach-Object { [int]$_.Groups[1].Value })

if ($rows.Count -eq 0) {
    Write-Output "No open decisions: the Open Decisions table has no rows."
    exit 0
}

Write-Output "Open decisions ($($rows.Count)):"
foreach ($r in ($rows | Sort-Object Number)) {
    Write-Output "  #$($r.Number) - $($r.Item)"
}

$leftBehind = @($rows | Where-Object { $archived -contains $_.Number })
if ($leftBehind.Count -gt 0) {
    Write-Output ""
    foreach ($r in $leftBehind) {
        Write-Output "FINDING: #$($r.Number) has a row in PROJECT_STATE.md but is also archived in decisions-archive.md - remove the row, or the archive entry is wrong."
    }
    exit 2
}
exit 0
