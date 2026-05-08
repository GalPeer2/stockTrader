param()

# Derive project root from this script's location (.claude/hooks/ -> root)
$root    = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$logFile = Join-Path $root 'prompt-log.txt'

# --- Parse hook payload ---
$d   = [Console]::In.ReadToEnd() | ConvertFrom-Json
$ts  = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
$sid = if ($d.session_id) { $d.session_id } else { 'unknown' }

# --- Per-session prompt counter (stored in %TEMP%) ---
$cf = "$env:TEMP\cc_$(($sid -replace '[^a-zA-Z0-9]', '_')).cnt"
$n  = if (Test-Path $cf) { [int](Get-Content $cf -Raw -ErrorAction SilentlyContinue) + 1 } else { 1 }
Set-Content $cf $n -Encoding utf8

# --- Append entry to prompt log ---
Add-Content $logFile `
    -Value "$('=' * 60)`nDate    : $ts`nSession : $sid`nPrompt# : $n`n$('-' * 60)`n$($d.prompt)`n" `
    -Encoding utf8
