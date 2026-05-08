param()

# Derive project root from this script's location (.claude/hooks/ -> root)
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path

# --- Guard: skip if Claude Code is already running a Stop hook (prevents recursion) ---
$d = [Console]::In.ReadToEnd() | ConvertFrom-Json
if ($d.stop_hook_active) { exit 0 }

# --- Only proceed when meaningful files changed (ignore noise) ---
try   { $st = git -C $root status --porcelain }
catch { exit 0 }

$sig = ($st -split "`n") | Where-Object {
    $_ -and
    $_ -notmatch 'prompt-log\.txt' -and
    $_ -notmatch '\.claude/'
}
if (-not $sig) { exit 0 }

# --- Gather context for the API call ---
$rm = if (Test-Path "$root\README.md") { Get-Content "$root\README.md" -Raw -Encoding UTF8 } else { '(empty)' }
$cm = if (Test-Path "$root\CLAUDE.md") { Get-Content "$root\CLAUDE.md" -Raw -Encoding UTF8 } else { '' }
$fl = try { git -C $root ls-files } catch { '' }

$k = $env:ANTHROPIC_API_KEY
if (-not $k) { exit 0 }

# --- Build prompt ---
$prompt =
    'You maintain README.md. Decide if it needs updating given recent changes.' +
    "`n`nCLAUDE.md:`n"  + $cm +
    "`n`nCurrent README:`n" + $rm +
    "`n`nRecent changes (git status):`n" + ($sig -join "`n") +
    "`n`nTracked files:`n" + $fl +
    "`n`nRules: only update for meaningful structural changes (new features, files, architecture)." +
    "`nRespond ONLY with NO_UPDATE  -or-  NEEDS_UPDATE followed by the full updated README."

# --- Call Claude API ---
$body = @{
    model      = 'claude-haiku-4-5-20251001'
    max_tokens = 2048
    messages   = @(@{ role = 'user'; content = $prompt })
} | ConvertTo-Json -Depth 5 -Compress

$resp = Invoke-RestMethod `
    -Uri         'https://api.anthropic.com/v1/messages' `
    -Method      POST `
    -Headers     @{ 'x-api-key' = $k; 'anthropic-version' = '2023-06-01' } `
    -Body        $body `
    -ContentType 'application/json'

# --- Write README if update needed ---
$text = $resp.content[0].text
if ($text -match '^NEEDS_UPDATE') {
    $updated = ($text -replace '^NEEDS_UPDATE\r?\n', '').Trim() + "`n"
    [System.IO.File]::WriteAllText("$root\README.md", $updated, [System.Text.Encoding]::UTF8)
}
