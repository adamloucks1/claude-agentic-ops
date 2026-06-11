# Auto-resume watchdog.
# Run hourly by a scheduled task. If a checkpoint file exists, continue the work in a headless
# session; otherwise exit at zero cost. A lockfile prevents overlapping runs.

$ErrorActionPreference = "Stop"

$repoRoot   = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$checkpoint = Join-Path $repoRoot ".claude\resume-pending.md"
$lockFile   = Join-Path $repoRoot ".claude\resume.lock"
$logFile    = Join-Path $PSScriptRoot "resume.log"

function Write-Log($msg) {
    "$(Get-Date -Format s)  $msg" | Out-File -FilePath $logFile -Append -Encoding utf8
}

# Nothing to do.
if (-not (Test-Path $checkpoint)) {
    exit 0
}

# Another resume run is already in progress.
if (Test-Path $lockFile) {
    Write-Log "lock present, skipping"
    exit 0
}

try {
    New-Item -ItemType File -Path $lockFile | Out-Null
    Write-Log "checkpoint found, launching headless continuation"

    # Pull the resume model out of the checkpoint, default to a cheaper model for unattended runs.
    $model = "sonnet"
    $modelLine = Select-String -Path $checkpoint -Pattern '^\s*model:\s*(\S+)' -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($modelLine) { $model = $modelLine.Matches[0].Groups[1].Value }

    $prompt = "Resume the task described in .claude/resume-pending.md. You are unattended: " +
              "follow .claude/rules/security-gating.md strictly and queue any gated action " +
              "instead of executing it. Update the checkpoint at each loop boundary and delete " +
              "it when the task is complete."

    # Headless, non-interactive continuation.
    & claude --model $model --print $prompt
    Write-Log "continuation finished with exit code $LASTEXITCODE"
}
catch {
    Write-Log "error: $($_.Exception.Message)"
}
finally {
    if (Test-Path $lockFile) { Remove-Item $lockFile -Force }
}
