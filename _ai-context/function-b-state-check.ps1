<#
.SYNOPSIS
    Function B (drift detection) -- first script. Checks PROJECT_STATE.md's
    mechanical, structural claims against actual repo state. Report-only,
    changes nothing. See PROJECT_STATE.md Open Decision #59 for the process
    this script itself is required to go through before anyone trusts it:
    proposed -> independently reviewed (Cowork) -> cold read (first script
    only) -> Cameron ratifies -> committed -> mechanical drift-check from
    then on.

.NOTES
    Deliberately out of scope: anything requiring semantic judgment
    (AI_INSTRUCTIONS.md vs CLAUDE.md agreement, system-architecture.md vs
    charter agreement). That stays cold-context per Open Decision #59 and
    is not something this script -- or any script -- should attempt.

    ASCII-only by deliberate choice, not oversight: Windows PowerShell 5.1
    has previously misread non-ASCII characters (em-dashes) in a
    non-BOM-marked script and refused to parse it at all -- the same bug
    class documented in Open Decision #39 for
    extract-session-transcript.ps1. Avoiding the character class avoids
    the bug entirely rather than depending on file encoding being right.
#>

param(
    [string]$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
)

$ProjectStatePath = Join-Path $RepoRoot "PROJECT_STATE.md"
if (-not (Test-Path $ProjectStatePath)) {
    Write-Error "PROJECT_STATE.md not found at $ProjectStatePath"
    exit 1
}
# -Encoding UTF8 is required: PROJECT_STATE.md is UTF-8 without a BOM, and
# bare Get-Content decodes a BOM-less UTF-8 file as ANSI on Windows
# PowerShell 5.1 -- verified directly (an em-dash on line 10 comes back as
# mojibake without this flag). Harmless today only because every compared
# token is ASCII; caught in cold review (Fable 5, Brief B) before it could
# produce a silent false MISMATCH against some future non-ASCII entry.
$stateLines = Get-Content $ProjectStatePath -Encoding UTF8
$stateText = $stateLines -join "`n"
if ([string]::IsNullOrWhiteSpace($stateText)) {
    # Get-Content fails non-terminating on a locked/permission-denied file --
    # $stateText would otherwise come back empty, and every check below
    # would then report "could not find heading/sentence," a cascade of
    # ~8 findings that look exactly like real drift (exit 2) when the
    # actual problem is that the script never got to read the file at all
    # (exit-1 territory, same as the missing-file case above). Caught in
    # follow-up cold review (Fable 5).
    Write-Error "PROJECT_STATE.md at $ProjectStatePath could not be read (empty or unreadable) -- check file permissions/locks."
    exit 1
}

$findings = New-Object System.Collections.Generic.List[string]

function Add-Finding {
    param([string]$Text)
    $findings.Add($Text)
}

# Open decisions are read from the "## Open Decisions" section only, so a
# numbered table anywhere else in the file is never taken for them. Used by
# Checks 2, 4 and 5. Added 2026-12-31 (Open Decision #66; Cowork's review).
$openSectionMatch = [regex]::Match($stateText, '(?ms)^## Open Decisions[ \t]*$(.*?)(?=^## |\z)')
$openSectionText = $openSectionMatch.Groups[1].Value
if (-not $openSectionMatch.Success) {
    Add-Finding "Could not find the '## Open Decisions' heading in PROJECT_STATE.md -- Checks 2, 4 and 5 cannot read the open decisions."
}

# ------------------------------------------------------------------
# CHECK 1 -- Active Branch claim vs actual git state
# ------------------------------------------------------------------
Write-Host "=== Check 1: Active Branch ===" -ForegroundColor Cyan

$activeBranchSection = ($stateText -split "## Active Branch")[1]
if ($activeBranchSection) {
    # Line-anchored, same as Check 3's fix -- a plain '-split "---"' is a
    # regex substring match, not a standalone-line match, and would
    # truncate early if the section's own prose ever happened to contain
    # three consecutive hyphens before the real divider. Caught in review
    # (Cowork) as the same bug shape as Check 3's original table-separator
    # bug, just not yet triggered here by circumstance.
    $endMatch = [regex]::Match($activeBranchSection, '(?m)^(?:##\s|---\s*$)')
    if ($endMatch.Success) {
        $activeBranchSection = $activeBranchSection.Substring(0, $endMatch.Index)
    }
}
$claimedBranchMatch = [regex]::Match($activeBranchSection, '`(session-\d+)`')
$claimedBranch = if ($claimedBranchMatch.Success) { $claimedBranchMatch.Groups[1].Value } else { $null }

$actualBranch = $null
Push-Location $RepoRoot
try {
    $gitOutput = git branch --show-current 2>&1
    if ($LASTEXITCODE -eq 0) {
        $actualBranch = ($gitOutput | Out-String).Trim()
    }
} catch {
    # $actualBranch stays $null; handled below.
} finally {
    Pop-Location
}

if (-not $actualBranch) {
    Add-Finding "Active Branch: could not determine the actual current git branch -- 'git branch --show-current' failed or '$RepoRoot' is not a git repository."
} elseif (-not $claimedBranch) {
    Add-Finding "Active Branch: could not extract a claimed branch name from PROJECT_STATE.md's Active Branch section -- check the section's format hasn't changed."
} elseif ($claimedBranch -ne $actualBranch) {
    Add-Finding "Active Branch MISMATCH: PROJECT_STATE.md claims '$claimedBranch', actual current branch is '$actualBranch'."
} else {
    Write-Host "  OK -- PROJECT_STATE.md claims '$claimedBranch', matches actual branch." -ForegroundColor Green
}

# ------------------------------------------------------------------
# CHECK 2 -- NEXT_DECISION_NUMBER is ahead of every decision ever used
# ------------------------------------------------------------------
# Replaced 2026-12-18 (ICM restructure, Open Decision #68). The old Check 2
# compared a hand-typed sentence listing every session log against disk.
# That sentence was removed: the session-log table in
# _ai-context/page-inventory.md is generated from disk and is already
# compared against disk by Check 3, so the old check had nothing left to
# check. Once closed rows left PROJECT_STATE.md's table, the next decision
# number could no longer be read off the table, so PROJECT_STATE.md gained
# NEXT_DECISION_NUMBER. This check guards it: it must be greater than
# every number in the open table and every "## Decision #N" archive entry,
# or two decisions could end up sharing a number.
Write-Host "`n=== Check 2: NEXT_DECISION_NUMBER vs decisions in use ===" -ForegroundColor Cyan

$nextDecisionMatch = [regex]::Match($stateText, 'NEXT_DECISION_NUMBER:\s*(\d+)')
$check2Archive = Join-Path $RepoRoot "_ai-context\decisions-archive.md"
if (-not $nextDecisionMatch.Success) {
    Add-Finding "Could not find 'NEXT_DECISION_NUMBER: N' in PROJECT_STATE.md -- check the Next Session Log ID section hasn't changed."
} elseif (-not (Test-Path $check2Archive)) {
    Add-Finding "decisions-archive.md not found at $check2Archive -- cannot verify Check 2."
} else {
    $nextDecision = [int]$nextDecisionMatch.Groups[1].Value
    $check2ArchiveText = Get-Content $check2Archive -Raw -Encoding UTF8
    # Wrapped in @() so a single match still gives an array (PowerShell 5.1
    # unwraps single results; see Check 3's comments for the same bug family).
    $usedNums = @(@([regex]::Matches($openSectionText, '(?m)^\|\s*(\d+)\s*\|') | ForEach-Object { [int]$_.Groups[1].Value }) +
                  @([regex]::Matches($check2ArchiveText, '(?m)^## Decision #(\d+)') | ForEach-Object { [int]$_.Groups[1].Value }))
    if ($usedNums.Count -eq 0) {
        Add-Finding "Found no decision numbers in PROJECT_STATE.md or decisions-archive.md -- the table or archive format has likely changed."
    } else {
        $highest = ($usedNums | Measure-Object -Maximum).Maximum
        if ($nextDecision -le $highest) {
            Add-Finding "NEXT_DECISION_NUMBER is $nextDecision but decision #$highest is already in use -- it must be at least $($highest + 1)."
        } else {
            Write-Host "  OK -- NEXT_DECISION_NUMBER ($nextDecision) is above the highest decision in use (#$highest)." -ForegroundColor Green
        }
    }
}

# ------------------------------------------------------------------
# CHECK 3 -- Page Inventory table sections vs actual files/folders
# ------------------------------------------------------------------
Write-Host "`n=== Check 3: Page Inventory tables vs disk ===" -ForegroundColor Cyan

# The page inventory moved out of PROJECT_STATE.md into its own file on
# 2026-12-18 (ICM restructure, Open Decision #68). Same tables, same
# headings, read from the new home. Same encoding and unreadable-file
# guards as PROJECT_STATE.md above.
$InventoryPath = Join-Path $RepoRoot "_ai-context\page-inventory.md"
if (-not (Test-Path $InventoryPath)) {
    Write-Error "page-inventory.md not found at $InventoryPath"
    exit 1
}
$inventoryText = (Get-Content $InventoryPath -Encoding UTF8) -join "`n"
if ([string]::IsNullOrWhiteSpace($inventoryText)) {
    Write-Error "page-inventory.md at $InventoryPath could not be read (empty or unreadable) -- check file permissions/locks."
    exit 1
}

# Each entry: heading text to search for, relative folder to check, and a
# Mode ("Table" or "Count"). _messages/ bundle added after independent
# review (Cowork) found it was missing from this list -- and found real,
# current drift sitting there as a direct result: PROJECT_STATE.md's table
# listed 8 files, the actual folder had 58. Verified independently before
# accepting: confirmed via `ls _messages/*.md` (58 files) against the
# table's 8 rows. The scope gap wasn't cosmetic -- the very drift Function
# B exists to catch was sitting uncaught in the one section this script
# didn't check.
#
# _messages/ bundle switched from Table to Count mode 2026-07-31
# (session-66), consensus with Cowork: PROJECT_STATE.md's per-file table
# (495 rows) was compressed to a stub stating a total, since it
# substantially duplicated _messages/index.md's own thread-level detail at
# real token cost and contributed nothing to Cameron's Obsidian graph
# either way (a plain markdown table has no body-text [[wikilinks]], so it
# was never a rendered graph edge to begin with). Table mode has nothing
# to compare row-by-row anymore; Count mode reads the stub's stated total
# and compares it to a real disk count instead -- same ground truth the
# old check approximated via row-counting, just read from a sentence
# rather than summed from a table.
$inventorySections = @(
    @{ Heading = "### _ideas/ collection"; Folder = "_ideas"; Mode = "Table" },
    @{ Heading = "### _signals/ collection"; Folder = "_signals"; Mode = "Table" },
    @{ Heading = "### _now/ collection"; Folder = "_now"; Mode = "Table" },
    @{ Heading = "### _session-logs/ collection"; Folder = "_session-logs"; Mode = "Table" },
    @{ Heading = "### _audit-findings/ bundle"; Folder = "_audit-findings"; Mode = "Table" },
    @{ Heading = "### _messages/ bundle"; Folder = "_messages"; Mode = "Count" }
)

foreach ($section in $inventorySections) {
    $heading = $section.Heading
    $folder = Join-Path $RepoRoot $section.Folder

    # Line-anchored on the start side too, not just the end (Check 3's end
    # boundary was already fixed this way). A plain substring split is only
    # safe as long as the heading text never appears anywhere else in the
    # file -- true today, but this project's own close-out notes quote
    # section headings in prose routinely, and a future one doing so would
    # silently start extraction at the wrong occurrence. Caught in cold
    # review (Fable 5, Brief B) as the one gap neither Cowork's review nor
    # this script's own end-boundary fix had covered.
    $headingPattern = "(?m)^" + [regex]::Escape($heading)
    $afterHeading = ($inventoryText -split $headingPattern)[1]
    if (-not $afterHeading) {
        Add-Finding "Could not find section heading '$heading' in page-inventory.md -- check it hasn't been renamed."
        continue
    }
    # Section runs until the next '### ' heading or a standalone '---' divider
    # line, whichever comes first. Deliberately line-anchored (not a plain
    # substring search) so a markdown table's own header-separator row
    # (e.g. '|---|---|---|---|') is never mistaken for a section divider --
    # a real bug caught during this script's own first test run, before
    # it was ever sent for review.
    $endMatch = [regex]::Match($afterHeading, '(?m)^(?:###\s|---\s*$)')
    $sectionBody = if ($endMatch.Success) { $afterHeading.Substring(0, $endMatch.Index) } else { $afterHeading }

    # Count mode -- no per-file table to walk. Read the stub's stated
    # total ("**Current total:** N entries.") and compare it directly to
    # a real file count on disk, rather than summing table rows. Separate
    # branch, not a fallthrough of the Table logic below: there are no
    # rows to extract, so the duplicate-check and row-comparison logic
    # further down don't apply and would just report false "0 listed"
    # findings if allowed to run.
    if ($section.Mode -eq "Count") {
        $totalMatch = [regex]::Match($sectionBody, 'Current total:\*\*\s*(\d+)\s*entries')
        if (-not $totalMatch.Success) {
            Add-Finding "'$heading' is in Count mode but no 'Current total: N entries' stub sentence was found -- check the section's wording hasn't changed."
            continue
        }
        $claimedTotal = [int]$totalMatch.Groups[1].Value

        if (-not (Test-Path $folder)) {
            Add-Finding "Folder '$($section.Folder)' referenced by '$heading' does not exist on disk."
            continue
        }
        # Wrapped in @() for the same reason as Check 2's array fix above --
        # a single-file folder would otherwise unwrap to a bare object and
        # .Count would return $null instead of 1.
        $actualCount = @(Get-ChildItem $folder -File).Count

        if ($claimedTotal -ne $actualCount) {
            Add-Finding "'$heading' claims $claimedTotal entries but $actualCount files were found on disk under '$($section.Folder)/'."
        } else {
            Write-Host "  OK -- $heading matches disk ($actualCount entries)." -ForegroundColor Green
        }
        continue
    }

    # Extract first-column backtick-quoted paths from table rows only
    # (lines starting with a pipe then a backtick).
    $tableRows = $sectionBody -split "`n" | Where-Object { $_ -match '^\|\s*`' }
    $listedEntriesRaw = @()
    foreach ($row in $tableRows) {
        $m = [regex]::Match($row, '^\|\s*`([^`]+)`')
        if ($m.Success) { $listedEntriesRaw += $m.Groups[1].Value }
    }

    # Different sections cite entries differently -- _session-logs/ rows are
    # bare filenames, others include the folder prefix. Normalize the listed
    # side now (before the folder-existence check below) so duplicate
    # detection runs on the same shape a table would actually use, and so
    # it isn't silently skipped just because the folder itself happens to
    # be missing -- see the duplicate check immediately below.
    $prefixPattern = "^" + [regex]::Escape("$($section.Folder)/")
    $normalize = { param($v) [regex]::Replace($v, $prefixPattern, "") }
    $listedEntries = $listedEntriesRaw | ForEach-Object { & $normalize $_ }

    # Duplicate check -- same reasoning as Check 2's: a table row repeated
    # twice under one heading would otherwise pass the membership tests
    # below silently. Disk side not checked, same reason as Check 2 (a
    # directory listing can't repeat a filename, and normalization can't
    # collapse two distinct disk entries into one -- they share a constant
    # prefix, so distinctness survives stripping it). Deliberately placed
    # before the Test-Path guard below so it still runs when the section's
    # own folder is missing from disk, matching Check 2 (which has no early
    # exit and so never skipped its own duplicate check) -- an asymmetry
    # between the two implementations of the same feature, flagged in
    # follow-up cold review (Fable 5).
    $listedDuplicatesInSection = @($listedEntries | Group-Object | Where-Object { $_.Count -gt 1 })
    foreach ($d in $listedDuplicatesInSection) {
        Add-Finding "'$heading' lists '$($d.Name)' $($d.Count) times in page-inventory.md (should appear once)."
    }

    if (-not (Test-Path $folder)) {
        Add-Finding "Folder '$($section.Folder)' referenced by '$heading' does not exist on disk."
        continue
    }

    # Actual entries: top-level files and folders (folders get a trailing
    # slash to match the table's own convention, e.g. _ideas/my-idea/).
    # Wrapped in @() for the same reason as Check 2's array fix above.
    $actualEntriesRaw = @(Get-ChildItem $folder | ForEach-Object {
        $rel = "$($section.Folder)/$($_.Name)"
        if ($_.PSIsContainer) { "$rel/" } else { $rel }
    })
    $actualEntries = $actualEntriesRaw | ForEach-Object { & $normalize $_ }

    $onDiskNotListed = $actualEntries | Where-Object { $listedEntries -notcontains $_ }
    $listedNotOnDisk = $listedEntries | Where-Object { $actualEntries -notcontains $_ }

    foreach ($f in $onDiskNotListed) {
        Add-Finding "'$($section.Folder)/$f' exists on disk but is not listed under '$heading' in page-inventory.md."
    }
    foreach ($f in $listedNotOnDisk) {
        Add-Finding "'$heading' lists '$f' but no matching file/folder was found on disk under '$($section.Folder)/'."
    }

    if (-not $onDiskNotListed -and -not $listedNotOnDisk -and -not $listedDuplicatesInSection) {
        Write-Host "  OK -- $heading matches disk ($($actualEntries.Count) entries)." -ForegroundColor Green
    }
}

# ------------------------------------------------------------------
# CHECK 4 -- Stats page's whats_next array vs live Open Decisions count
# (added 2026-08-04, alongside the Stats page's What's Next/Caught and
# Fixed sections moving from hand-authored HTML to data-driven loops --
# generate-stats-data.ps1 already fails loudly on this same mismatch at
# session-close time; this check exists so the same drift is also
# catchable independently, without having to re-run that script.)
# ------------------------------------------------------------------
Write-Host "`n=== Check 4: Stats page whats_next vs live Open Decisions ===" -ForegroundColor Cyan

$archivePath = Join-Path $RepoRoot "_ai-context\decisions-archive.md"
$statsDataPath = Join-Path $RepoRoot "_data\stats.json"

if (-not (Test-Path $archivePath)) {
    Add-Finding "decisions-archive.md not found at $archivePath -- cannot verify Check 4."
} elseif (-not (Test-Path $statsDataPath)) {
    Add-Finding "_data/stats.json not found at $statsDataPath -- cannot verify Check 4."
} else {
    $archiveText = Get-Content $archivePath -Raw -Encoding UTF8
    $tableNums = [regex]::Matches($openSectionText, '(?m)^\|\s*(\d+)\s*\|') | ForEach-Object { [int]$_.Groups[1].Value } | Select-Object -Unique
    $archivedNums = [regex]::Matches($archiveText, '(?m)^## Decision #(\d+)') | ForEach-Object { [int]$_.Groups[1].Value } | Select-Object -Unique
    $liveOpenCount = @($tableNums | Where-Object { $archivedNums -notcontains $_ }).Count

    $statsData = Get-Content $statsDataPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $whatsNextCount = if ($statsData.whats_next) { @($statsData.whats_next).Count } else { 0 }

    if ($whatsNextCount -ne $liveOpenCount) {
        Add-Finding "_data/stats.json's whats_next has $whatsNextCount entries but $liveOpenCount decisions are currently open in PROJECT_STATE.md."
    } else {
        Write-Host "  OK -- whats_next ($whatsNextCount entries) matches the live open-decision count ($liveOpenCount)." -ForegroundColor Green
    }
}

# ------------------------------------------------------------------
# CHECK 5 -- the pieces PROJECT_STATE.md was split into agree
# ------------------------------------------------------------------
# Added 2026-12-31 (Open Decision #66, "script verifies agreement across
# pieces"; carries Cowork's requirement that every case it claims to catch
# is shown to be caught). Two structural comparisons, lists only:
#   5a. _ai-context/CONTEXT.md's index rows vs what is in _ai-context/
#   5b. every decision number is either open (PROJECT_STATE.md) or
#       archived (decisions-archive.md) -- never both, never neither
# Whether two files' wording agrees stays out of scope, per .NOTES above.
Write-Host "`n=== Check 5: Index and decision lists agree ===" -ForegroundColor Cyan

$contextDir = Join-Path $RepoRoot "_ai-context"
$indexPath = Join-Path $contextDir "CONTEXT.md"
if (-not (Test-Path $indexPath)) {
    Add-Finding "_ai-context/CONTEXT.md not found -- cannot verify Check 5a."
} else {
    $check5aBefore = $findings.Count
    $indexText = Get-Content $indexPath -Raw -Encoding UTF8
    # Only a row's first cell counts. A file that is merely mentioned in
    # prose, or in another row's description, is not indexed.
    $indexKeys = @([regex]::Matches($indexText, '(?m)^\|\s*`([^`]+)`') | ForEach-Object { $_.Groups[1].Value.TrimEnd('/') })
    if ($indexKeys.Count -eq 0) {
        Add-Finding "Found no index rows in _ai-context/CONTEXT.md -- its table format has likely changed."
    } else {
        $indexed = New-Object System.Collections.Generic.List[string]
        foreach ($key in $indexKeys) {
            # Outside the repo, so not checkable from here.
            if ($key -like 'AI-Working/*') { continue }
            # Scripts are listed by bare name; everything else from the root.
            $relative = $key
            if (-not (Test-Path -LiteralPath (Join-Path $RepoRoot $key))) { $relative = "_ai-context/$key" }
            if (-not (Test-Path -LiteralPath (Join-Path $RepoRoot $relative))) {
                Add-Finding "_ai-context/CONTEXT.md has a row for '$key' but nothing exists there."
                continue
            }
            if ($indexed -contains $relative) {
                Add-Finding "_ai-context/CONTEXT.md has more than one row for '$key'."
            }
            $indexed.Add($relative)
        }
        $onDisk = @(Get-ChildItem -LiteralPath $contextDir | Where-Object { $_.Name -ne 'CONTEXT.md' })
        foreach ($item in $onDisk) {
            if ($indexed -notcontains "_ai-context/$($item.Name)") {
                Add-Finding "_ai-context/$($item.Name) exists but has no row in _ai-context/CONTEXT.md."
            }
        }
        if ($findings.Count -eq $check5aBefore) {
            Write-Host "  OK -- _ai-context/CONTEXT.md has a row for all $($onDisk.Count) items in _ai-context/, and no row points at nothing." -ForegroundColor Green
        }
    }
}

# A missing archive or NEXT_DECISION_NUMBER is already a finding in Check 2.
if ($nextDecisionMatch.Success -and (Test-Path $check2Archive)) {
    $check5bBefore = $findings.Count
    $openNums = @([regex]::Matches($openSectionText, '(?m)^\|\s*(\d+)\s*\|') | ForEach-Object { [int]$_.Groups[1].Value })
    $closedNums = @([regex]::Matches($check2ArchiveText, '(?m)^## Decision #(\d+)') | ForEach-Object { [int]$_.Groups[1].Value })
    for ($n = 1; $n -lt $nextDecision; $n++) {
        $openCount = @($openNums | Where-Object { $_ -eq $n }).Count
        $closedCount = @($closedNums | Where-Object { $_ -eq $n }).Count
        if ($openCount -gt 0 -and $closedCount -gt 0) {
            Add-Finding "Decision #$n is open in PROJECT_STATE.md and also archived in decisions-archive.md."
        } elseif ($openCount -eq 0 -and $closedCount -eq 0) {
            Add-Finding "Decision #$n is in neither PROJECT_STATE.md's open table nor decisions-archive.md."
        } elseif (($openCount + $closedCount) -gt 1) {
            Add-Finding "Decision #$n is listed more than once in the same file."
        }
    }
    if ($findings.Count -eq $check5bBefore) {
        Write-Host "  OK -- decisions #1 to #$($nextDecision - 1) are each open or archived, never both." -ForegroundColor Green
    }
} else {
    Write-Host "  Decision lists skipped -- see Check 2's finding." -ForegroundColor Yellow
}

# ------------------------------------------------------------------
# REPORT
# ------------------------------------------------------------------
Write-Host "`n=== Summary ===" -ForegroundColor Cyan
if ($findings.Count -eq 0) {
    Write-Host "No drift found. All checked claims in PROJECT_STATE.md, page-inventory.md and CONTEXT.md match actual repo state." -ForegroundColor Green
} else {
    Write-Host "$($findings.Count) finding(s):" -ForegroundColor Yellow
    $i = 1
    foreach ($f in $findings) {
        Write-Host "  $i. $f"
        $i++
    }
}

# Non-zero exit on any finding -- makes the script composable into
# automation (a future CI step, pre-commit hook, or session-start check)
# without needing to parse Write-Host output to know whether it passed.
# Flagged by cold review (Fable 5, Brief B) as cheap and worth having
# given Open Decision #59's consensus-gating context. Exit code 2, not 1
# -- 1 is already used above for a genuine script error (PROJECT_STATE.md
# missing or unreadable) and needs to stay distinguishable from "the
# script ran fine and found real drift to report," or an automated caller
# can't tell the two apart. Caught in review (Cowork).
#
# Known, deliberately unresolved edge case (follow-up cold review, Fable
# 5): if git itself is unavailable, or $RepoRoot isn't a git repository,
# Check 1 reports that as a finding, which lands here as exit 2 alongside
# genuine content drift -- even though nothing was actually compared. An
# automated caller can't currently distinguish "PROJECT_STATE.md has
# drifted" from "re-run this somewhere git works." Left as-is for now:
# in this script's actual deployment (manual invocation by the Publish
# Agent, which always runs inside a working git checkout as ordinary
# practice), the case is not expected to occur in real use. Revisit if it
# ever does.
if ($findings.Count -gt 0) {
    exit 2
}
exit 0
