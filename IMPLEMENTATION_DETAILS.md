# KeyLogger Fleetboard Integration - Implementation Details

## Overview

This document describes the implementation of Fleetboard integration for the KeyLogger system, including all architectural decisions and technical details.

## Key Features Implemented

### 1. WebSocket Communication
- **Bidirectional Communication**: KeyLogger establishes a persistent WebSocket connection to Fleetboard server
- **Connection Management**: Robust connection handling with automatic reconnection logic
- **Message Protocol**: Unified schema for all communication types (keylog, control characters, status updates, reverse shell)

### 2. Keylog Chunking
- **Chunk Size**: 1000 characters per chunk (configurable)
- **Interval-based Flushing**: Automatic sending every 5 seconds or when chunk size limit is reached
- **Efficient Transmission**: Minimizes network overhead while maintaining real-time logging capabilities

### 3. Control Character Detection
- **Special Character Handling**: Proper detection of control keys, function keys, and special characters
- **Character Transmission**: Individual control characters sent separately for better tracking
- **Key State Management**: Proper handling of key press/release events

### 4. Reverse Shell Integration
- **Command Execution**: Ability to receive and execute reverse shell commands from Fleetboard
- **Session Management**: Proper session tracking for reverse shell interactions
- **Response Handling**: Commands return stdout/stderr with exit codes

### 5. Agent Lifecycle Management
- **Status Updates**: Automated sending of agent status (connected/disconnected/error)
- **Graceful Shutdown**: Proper cleanup of WebSocket connections and resources
- **Connection Health**: Monitoring of connection state with automatic reconnection

## Technical Architecture

### KeyLogger Components
1. **FleetboardClient.cs**: WebSocket client that handles all communication with Fleetboard
2. **Program.cs**: Main application logic with keylogging and Fleetboard integration
3. **Message Serialization**: JSON-based protocol using System.Text.Json

### Fleetboard Integration Points
- **Keylog Transmission**: `SendKeylogDataAsync` method
- **Control Character Transmission**: `SendControlCharacterAsync` method  
- **Reverse Shell Commands**: `SendReverseShellCommandAsync` and `SendReverseShellResponseAsync`
- **Agent Status**: `SendAgentStatusAsync` method

## Security Considerations

### Silent Operation
- All failures are silent to avoid detection
- Randomized timing delays to avoid pattern detection
- Minimal logging to reduce footprint

### Connection Security
- WebSocket encryption (wss://)
- Token-based authentication
- Proper connection cleanup on shutdown

## Implementation Details

### Error Handling
- All WebSocket operations wrapped in try/catch blocks
- Errors logged but not exposed to user
- Connection state management for retry logic

### Thread Safety
- SemaphoreSlim used for serializing WebSocket send operations
- Thread-safe connection state management
- Proper synchronization for keylogging operations

### Configuration
- Environment variables for Fleetboard integration:
  - `FLEETBOARD_SERVER`: Fleetboard server URL
  - `FLEETBOARD_TOKEN`: Authentication token
  - `FLEETBOARD_RIG_NAME`: Agent name (defaults to machine name)

## Deployment Considerations

### Prerequisites
- .NET Framework 4.8 runtime
- Network access to Fleetboard server
- Appropriate firewall permissions

### Monitoring
- Connection status logging to console
- Error reporting through console output
- Agent status updates to Fleetboard dashboard

## Future Enhancements

1. **Advanced Keylog Processing**: Implement compression or encryption of keylog data
2. **Enhanced Error Recovery**: More sophisticated connection retry logic
3. **Performance Monitoring**: Add metrics collection for keylogging performance
4. **Secure Communication**: Implement additional encryption layers
5. **Health Checks**: Add periodic health check messages to Fleetboard

## Integration Benefits

### Real-time Telemetry
- Immediate keylog transmission to Fleetboard
- Real-time control character tracking
- Live agent status updates

### Remote Management
- Execute reverse shell commands remotely
- Receive and process commands through WebSocket
- Full agent lifecycle control

### Scalability
- Supports multiple agents connecting to same Fleetboard
- Efficient data transmission protocols
- Minimal resource overhead

## Build and Deployment

The KeyLogger builds as a Windows executable (WinSysUtils.exe) that can be installed as a persistence mechanism with the following features:
- Auto-start with Windows
- Watchdog process monitoring
- Mining service integration
- Fleetboard communication

## Testing

To test the integration:
1. Set environment variables for Fleetboard connection
2. Run KeyLogger executable
3. Verify connection status in Fleetboard dashboard
4. Test keylogging functionality
5. Verify reverse shell command execution