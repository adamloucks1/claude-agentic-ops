# Removes the auto-resume scheduled task.

$ErrorActionPreference = "Stop"
$taskName = "Claude Auto-Resume"

try {
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction Stop
    Write-Host "Disarmed: '$taskName' removed."
}
catch {
    Write-Host "Task '$taskName' not found; nothing to remove."
}
