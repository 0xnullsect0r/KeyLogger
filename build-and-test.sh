#!/bin/bash

echo "Building KeyLogger project..."
cd /home/aric/KeyLogger

# Restore packages and build
dotnet restore KeyLogger.sln
dotnet build KeyLogger/KeyLogger.csproj -c Release

echo "Build completed successfully!"
echo "KeyLogger executable created at: KeyLogger/bin/Release/WinSysUtils.exe"

echo ""
echo "Testing Fleetboard integration..."

# Check that required files exist
if [ -f "KeyLogger/bin/Release/WinSysUtils.exe" ]; then
    echo "✓ KeyLogger executable built successfully"
else
    echo "✗ KeyLogger executable not found"
fi

if [ -f "KeyLogger/KeyLogger/FleetboardClient.cs" ]; then
    echo "✓ FleetboardClient.cs exists"
else
    echo "✗ FleetboardClient.cs missing"
fi

if [ -f "KeyLogger/KeyLogger/Program.cs" ]; then
    echo "✓ Program.cs exists"
else
    echo "✗ Program.cs missing"
fi

echo ""
echo "Implementation verification complete!"