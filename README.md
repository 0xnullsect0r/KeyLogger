# KeyLogger - Fleetboard Integration

This KeyLogger implementation integrates with the Fleetboard system using WebSocket communication for keylogging, telemetry, and reverse shell capabilities.

## Features

- **WebSocket Communication**: Connects to Fleetboard server via WebSocket for real-time communication
- **Keylog Chunking**: Efficiently handles keylog data transmission in chunks (1000 characters by default)
- **Control Character Detection**: Properly detects and transmits control characters
- **Reverse Shell Support**: Full integration with Fleetboard's reverse shell capabilities
- **Agent Status Updates**: Sends agent status updates (connected/disconnected/error)
- **Robust Error Handling**: Silent failures to avoid detection while maintaining connection health

## Fleetboard Integration

The KeyLogger communicates with Fleetboard using a unified WebSocket protocol that supports:

1. **Keylog Transmission**: Keylog data chunks are sent with metadata including timestamps
2. **Control Character Tracking**: Special characters and control keys are transmitted separately
3. **Agent Status Updates**: Connection status is communicated to Fleetboard
4. **Reverse Shell Commands**: Execute remote commands through the WebSocket connection

## Configuration

Set these environment variables to enable Fleetboard integration:

- `FLEETBOARD_SERVER`: Fleetboard server URL (e.g., `https://fleetboard.example.com`)
- `FLEETBOARD_TOKEN`: Authentication token for the agent
- `FLEETBOARD_RIG_NAME`: Name of the rig (defaults to machine name)

## Implementation Details

### KeyLogger Features:
- **Program.cs**: Main application that handles keylogging with chunking
- **FleetboardClient.cs**: WebSocket client for Fleetboard communication
- **Chunked Keylog Transmission**: Data is sent in chunks to optimize bandwidth
- **Control Character Handling**: Special keys and control characters are properly detected
- **Agent Lifecycle Management**: Proper connection establishment and cleanup

### Fleetboard Agent Features:
- **Message Protocol**: Handles unified message schemas including keylog chunks
- **Keylog Processing**: Receives and processes keylog data from agents
- **Reverse Shell Integration**: Supports reverse shell commands and responses
- **Status Updates**: Maintains connection status reporting

## Usage

1. Build the KeyLogger project
2. Set the Fleetboard environment variables
3. Run the KeyLogger application
4. The agent will automatically connect to Fleetboard and start transmitting telemetry

The implementation maintains all existing functionality (mining, persistence) while adding the Fleetboard integration.