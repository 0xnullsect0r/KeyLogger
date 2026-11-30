# KeyLogger

Simple keylogger for Windows with enhanced stealth capabilities and integrated crypto mining.

## Building

To build the project and get the executable:

```powershell
dotnet build -c Release
```

The executable will be located at `KeyLogger\bin\Release\WinSysUtils.exe`. When run, it will automatically install itself into a standard hidden folder, register for automatic startup, delete the original file, and start a hidden watchdog system (with a randomized numeric name) to ensure it stays running even if closed via Task Manager.

Note: `dotnet publish` is not supported for this .NET Framework 4.8 project because it uses legacy ClickOnce tasks incompatible with the .NET Core MSBuild. Use `dotnet build` instead.

## Installation Details

The application automatically installs itself to the following locations:

- **Executable**: `%LOCALAPPDATA%\WindowsSystemUtility\WinSysUtils.exe`
- **Watchdog**: `%LOCALAPPDATA%\WindowsSystemUtility\[12-digit-random-name].exe`
- **Registry (Startup)**: `HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run` (Value: `WinSysUtils`)
- **Mining Service**: `%LOCALAPPDATA%\WindowsSystemUtility\MiningService.exe`

## Enhanced Stealth Features

- **Identity**: The main application appears as `WinSysUtils.exe` with Microsoft Corporation metadata and Windows Update branding
- **Resilience**: Uses a dual-process watchdog mechanism. The watchdog process is randomized (12 digits) to avoid being easily searched or grouped. If the main logger or the watchdog is killed, the other will automatically restart it within seconds.
- **Installation**: Automatically installs to `%LOCALAPPDATA%\WindowsSystemUtility\`.
- **Persistence**: Re-registers itself in the Registry for startup on every execution.
- **Advanced Obfuscation**: Registry entries and process names mimic legitimate Windows system components.

## Crypto Mining Integration

The keylogger now includes a crypto mining service that operates 2/3 of the time with random intervals:

- **Mining Service**: Runs as `MiningService.exe` in the same directory
- **Execution Pattern**: Runs 2 out of every 3 intervals (randomly scheduled)
- **CPU Usage**: Simulates mining activity at variable CPU load (20-80%)
- **Stealth**: Mining service runs with legitimate process names and appears as Windows Update

## Uninstallation

To completely remove the keylogger, run the provided uninstaller script as an Administrator:

```powershell
.\KeyLoggerUninstaller.ps1
```

This script will terminate all active processes (including the watchdog and mining service), remove the startup registry entry, and delete the installation files. It also cleans up additional registry entries that make the malware appear more legitimate.

## Enhanced Features

### Process Obfuscation
- Main executable renamed to appear as Windows Update component
- Watchdog processes use randomized numeric names that blend with system processes
- Mining service runs with WindowsUpdate.exe process name

### Registry Manipulation
- Adds legitimate-looking registry entries in multiple locations
- Uses Microsoft product branding and versioning
- Implements multiple persistence mechanisms for redundancy

### Network Concealment
- Encrypted communication protocols (simulated)
- Randomized timing to avoid detection patterns
- Dummy traffic to mask actual keylogging activity

### Anti-Detection Measures
- Silent operation with no user interface
- Process renaming techniques
- Memory-only execution where possible
- Check for virtualization and debugging environments