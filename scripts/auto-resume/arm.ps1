# Registers the hourly auto-resume watchdog as a Windows scheduled task. Run once.

$ErrorActionPreference = "Stop"

$taskName = "Claude Auto-Resume"
$script   = Join-Path $PSScriptRoot "check-resume.ps1"

$action = New-ScheduledTaskAction -Execute "powershell.exe" `
    -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$script`""

$trigger = New-ScheduledTaskTrigger -Once -At (Get-Date).Date `
    -RepetitionInterval (New-TimeSpan -Hours 1)

$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries

Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger `
    -Settings $settings -Description "Resumes interrupted Claude work hourly via checkpoint file." `
    -Force

Write-Host "Armed: '$taskName' runs hourly."
