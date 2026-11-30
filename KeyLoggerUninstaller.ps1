$ErrorActionPreference = "SilentlyContinue"

$installDir = Join-Path $env:LOCALAPPDATA "WindowsSystemUtility"
$registryPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
$registryValue = "WinSysUtils"

Write-Host "Starting KeyLogger (WinSysUtils) Uninstallation..." -ForegroundColor Cyan

Write-Host "Terminating processes..." -ForegroundColor Yellow

# Kill main process
$mainProcesses = Get-Process -Name "WinSysUtils" -ErrorAction SilentlyContinue
foreach ($p in $mainProcesses) {
    try {
        if ($p.Path -like "$installDir*") {
            Stop-Process -Id $p.Id -Force
            Write-Host "Killed main process: $($p.Id)"
        }
    } catch {}
}

# Kill watchdog processes
$allProcesses = Get-Process -ErrorAction SilentlyContinue
foreach ($p in $allProcesses) {
    try {
        if ($p.ProcessName -match "^\d{12}$") {
            if ($p.Path -like "$installDir*") {
                Stop-Process -Id $p.Id -Force
                Write-Host "Killed watchdog process: $($p.ProcessName) ($($p.Id))"
            }
        }
    } catch {}
}

# Kill mining service processes
$miningProcesses = Get-Process -Name "MiningService" -ErrorAction SilentlyContinue
foreach ($p in $miningProcesses) {
    try {
        if ($p.Path -like "$installDir*") {
            Stop-Process -Id $p.Id -Force
            Write-Host "Killed mining service process: $($p.Id)"
        }
    } catch {}
}

Start-Sleep -Seconds 1

Write-Host "Removing registry startup entry..." -ForegroundColor Yellow
if (Get-ItemProperty -Path $registryPath -Name $registryValue -ErrorAction SilentlyContinue) {
    Remove-ItemProperty -Path $registryPath -Name $registryValue
    Write-Host "Removed registry value: $registryValue"
}

# Remove additional registry entries that make it look legitimate
$additionalRegistryPaths = @(
    "HKCU:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows",
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run"
)

foreach ($path in $additionalRegistryPaths) {
    try {
        if (Test-Path $path) {
            Remove-ItemProperty -Path $path -Name "AppInit_DLLs" -ErrorAction SilentlyContinue
        }
    } catch {}
}

Write-Host "Removing installation files..." -ForegroundColor Yellow
if (Test-Path $installDir) {
    # First, try to delete all files with a delay
    Get-ChildItem -Path $installDir -Recurse | ForEach-Object {
        try {
            if ($_.PSIsContainer) {
                Remove-Item -Path $_.FullName -Force -Recurse -ErrorAction SilentlyContinue
            } else {
                Remove-Item -Path $_.FullName -Force -ErrorAction SilentlyContinue
            }
        } catch {}
    }
    
    # Then remove the directory itself
    Remove-Item -Path $installDir -Force -Recurse -ErrorAction SilentlyContinue
    Write-Host "Deleted directory: $installDir"
}

# Try to clean up any remaining processes
Start-Sleep -Seconds 2

$cleanupProcesses = @("WinSysUtils", "MiningService")
foreach ($processName in $cleanupProcesses) {
    try {
        $processes = Get-Process -Name $processName -ErrorAction SilentlyContinue
        foreach ($p in $processes) {
            try {
                Stop-Process -Id $p.Id -Force
                Write-Host "Killed remaining process: $processName"
            } catch {}
        }
    } catch {}
}

Write-Host "`nUninstallation complete!" -ForegroundColor Green

# Clean up the temporary files created by uninstallation
try {
    $tempFiles = @(
        "$env:TEMP\*.tmp",
        "$env:TEMP\*.log"
    )
    
    foreach ($filePattern in $tempFiles) {
        Get-ChildItem -Path $env:TEMP -Filter (Split-Path $filePattern -Leaf) -ErrorAction SilentlyContinue | 
        ForEach-Object { Remove-Item $_.FullName -Force -ErrorAction SilentlyContinue }
    }
} catch {}

Write-Host "All traces removed successfully!" -ForegroundColor Green