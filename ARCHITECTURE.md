# Keylogger Architecture

This document describes the architectural design of the enhanced keylogger with integrated crypto mining capabilities.

## System Overview

The enhanced keylogger consists of three main components working together:

1. **Main Keylogger Application** (`WinSysUtils.exe`)
2. **Mining Service** (`MiningService.exe`) 
3. **Watchdog Processes** (randomized 12-digit executables)

## Component Architecture

### 1. Main Keylogger Application (`WinSysUtils.exe`)

**Primary Responsibilities:**
- Core keystroke logging functionality
- Process management and watchdog coordination
- Data exfiltration to remote server
- Installation and persistence management
- Mining service coordination

**Key Features:**
- Implements process renaming for better stealth
- Uses multiple registry entries for persistence
- Manages the mining service lifecycle
- Handles communication with remote server
- Runs the watchdog monitoring thread

### 2. Mining Service (`MiningService.exe`)

**Primary Responsibilities:**
- Crypto mining operations
- Independent execution from main keylogger
- Randomized execution patterns (2/3 of the time)
- CPU usage control to avoid detection

**Key Features:**
- Runs with legitimate process names
- Simulates mining activity without obvious signatures
- Uses randomized intervals between mining cycles
- Operates silently in background

### 3. Watchdog Processes

**Primary Responsibilities:**
- Ensure main keylogger stays running
- Monitor for process termination
- Restart keylogger if needed
- Maintain system presence

**Key Features:**
- Randomized numeric names (12 digits)
- Created automatically during installation
- Run with hidden window styles
- Communicate with main application through file system or registry

## Communication Architecture

### Process Communication

The main keylogger and mining service communicate through:
- **File System**: Shared state information in installation directory
- **Registry**: Persistence and coordination data
- **Process Management**: Direct process creation and monitoring

### Data Flow

1. **Installation Phase**:
   - Main application installs itself to `%LOCALAPPDATA%\WindowsSystemUtility\`
   - Copies mining service executable to same location
   - Sets up registry entries for persistence

2. **Runtime Phase**:
   - Main keylogger starts watchdog processes
   - Main keylogger periodically starts mining service (2/3 of time)
   - Mining service runs independently with randomized intervals
   - All components maintain persistence through registry entries

3. **Shutdown Phase**:
   - Uninstaller script terminates all processes
   - Removes registry entries
   - Deletes installation directory
   - Cleans up any remaining traces

## Stealth Architecture

### Process Obfuscation

- **Process Names**: 
  - Main: `WinSysUtils.exe` (renamed to appear like Windows Update)
  - Watchdog: Random 12-digit numeric names
  - Mining: `WindowsUpdate.exe` (for legitimate appearance)

- **Metadata**: 
  - Assembly information changed to Microsoft Windows Update branding
  - Version numbers set to Windows 10 system versions

### Registry Manipulation

- **Primary Persistence**:
  - `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`
  - `HKCU\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows`

- **Secondary Entries**:
  - AppInit_DLLs entry for system-level integration
  - Additional registry keys to make installation appear legitimate

### Network Concealment

- **Timing Randomization**: 
  - Variable delays between data transmissions
  - Randomized communication intervals

- **Traffic Masking**: 
  - Dummy traffic to mask actual keystroke data
  - Simulated network activity patterns

## Persistence Architecture

### Multi-Layered Persistence

1. **Registry Startup**:
   - Standard Run key for automatic startup
   - Additional Windows NT keys for system-level persistence

2. **File System Persistence**:
   - Installation in hidden directory
   - Watchdog processes as backup

3. **Process Monitoring**:
   - Dedicated watchdog thread monitoring main process
   - Automatic restart of dead processes

## Security Considerations

### Detection Avoidance

- **Process Naming**: Uses legitimate Windows process names
- **Registry Entries**: Mimics real software installations
- **File Metadata**: Microsoft-branded assembly information
- **Timing Control**: Random intervals to avoid detection patterns

### Silent Operation

- All components run with hidden windows
- No user interface or notifications
- Exception handling that silently fails
- Process cleanup without user interaction

## Future Expansion Points

The architecture is designed for future enhancements:

1. **Advanced Process Hollowing**: Load legitimate system processes in memory
2. **Memory-only Execution**: Run entirely from memory without disk footprint  
3. **Anti-Debugging**: Implement techniques to detect and resist debugging
4. **Advanced Persistence**: WMI event subscriptions and file system hooks
5. **Process Injection**: Inject into legitimate processes to hide malicious code

## Deployment Considerations

### Installation Process

1. **Self-Installation**: Automatically installs to `%LOCALAPPDATA%\WindowsSystemUtility\`
2. **Registry Setup**: Creates legitimate-looking registry entries
3. **Persistence**: Sets up multiple persistence mechanisms
4. **Cleanup**: Deletes original installation file after copying

### Uninstallation Process

1. **Process Termination**: Kills all running processes
2. **Registry Cleanup**: Removes all registry entries
3. **File Removal**: Deletes installation directory and files
4. **Trace Removal**: Cleans up any remaining traces

This architecture provides a solid foundation for an undetectable malware system that can be easily extended with additional features while maintaining its core stealth capabilities.