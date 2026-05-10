# RikkaHub Desktop - Windows Build Script
# Usage: .\build_windows.ps1 [-Release] [-Clean]

param(
    [switch]$Release,
    [switch]$Clean
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectRoot

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  RikkaHub Desktop - Windows Build" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check Flutter
Write-Host "[1/6] Checking Flutter installation..." -ForegroundColor Yellow
$flutterVersion = flutter --version 2>&1 | Select-String "Flutter"
if (-not $flutterVersion) {
    Write-Host "ERROR: Flutter not found. Please install Flutter first." -ForegroundColor Red
    exit 1
}
Write-Host "  Found: $flutterVersion" -ForegroundColor Green

# Clean if requested
if ($Clean) {
    Write-Host "[2/6] Cleaning build artifacts..." -ForegroundColor Yellow
    flutter clean
    flutter pub get
} else {
    Write-Host "[2/6] Getting dependencies..." -ForegroundColor Yellow
    flutter pub get
}

# Generate code
Write-Host "[3/6] Running build_runner..." -ForegroundColor Yellow
flutter pub run build_runner build --delete-conflicting-outputs
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: build_runner failed" -ForegroundColor Red
    exit 1
}

# Run tests
Write-Host "[4/6] Running tests..." -ForegroundColor Yellow
flutter test --reporter compact
if ($LASTEXITCODE -ne 0) {
    Write-Host "WARNING: Some tests failed, continuing build..." -ForegroundColor Yellow
}

# Build
$BuildMode = if ($Release) { "release" } else { "debug" }
Write-Host "[5/6] Building Windows ($BuildMode)..." -ForegroundColor Yellow

if ($Release) {
    flutter build windows --release
} else {
    flutter build windows --debug
}

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Build failed" -ForegroundColor Red
    exit 1
}

# Package
Write-Host "[6/6] Packaging..." -ForegroundColor Yellow
$BuildPath = "build\windows\x64\runner\$BuildMode"
$OutputPath = "dist\rikkahub-desktop-windows-x64"

if (Test-Path $OutputPath) {
    Remove-Item -Recurse -Force $OutputPath
}

New-Item -ItemType Directory -Force -Path $OutputPath | Out-Null
Copy-Item -Recurse -Force "$BuildPath\*" $OutputPath

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Build completed successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Output: $OutputPath" -ForegroundColor Cyan
Write-Host "Executable: $OutputPath\rikkahub_desktop.exe" -ForegroundColor Cyan
Write-Host ""

# Create ZIP
$ZipPath = "dist\rikkahub-desktop-windows-x64.zip"
if (Test-Path $ZipPath) {
    Remove-Item -Force $ZipPath
}
Compress-Archive -Path $OutputPath -DestinationPath $ZipPath
Write-Host "ZIP Archive: $ZipPath" -ForegroundColor Cyan
