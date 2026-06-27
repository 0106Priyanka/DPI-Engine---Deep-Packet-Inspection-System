param(
    [ValidateSet("Release", "Debug")]
    [string]$Config = "Release"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command cmake -ErrorAction SilentlyContinue)) {
    Write-Host "cmake is not installed or not on PATH."
    Write-Host "Install Visual Studio 2022 (Desktop development with C++) or CMake + MinGW, then retry."
    exit 1
}

$buildDir = Join-Path $PSScriptRoot "build"

Write-Host "Configuring CMake project..."
cmake -S $PSScriptRoot -B $buildDir
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Building targets ($Config)..."
cmake --build $buildDir --config $Config
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ""
Write-Host "Build complete."
Write-Host "Expected executables:"
Write-Host "  packet_analyzer(.exe)"
Write-Host "  dpi_simple(.exe)"
Write-Host "  dpi_engine(.exe)"
