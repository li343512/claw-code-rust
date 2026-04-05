# Claw-Code TurboQuant Launcher (PowerShell)
# This script starts llama-server with optimized KV cache compression (TurboQuant)
# to reduce memory usage by ~3.8x while maintaining quality.

param (
    [string]$ModelPath = "D:\Models\qwen2.5-7b-instruct-q4_k_m.gguf",
    [string]$CacheTypeK = "turbo4",  # Options: f16, q8_0, q4_0, turbo2, turbo3, turbo4
    [string]$CacheTypeV = "turbo4",
    [int]$ContextLength = 32768,
    [int]$Port = 8080
)

# === Configuration ===
$LLAMA_SERVER = ".\build\bin\llama-server.exe"  # Path to your llama-server binary

# Check if model exists
if (-not (Test-Path $ModelPath)) {
    Write-Error "Model file not found: $ModelPath"
    exit 1
}

# Build the command with TurboQuant optimization
$cmd = @(
    $LLAMA_SERVER,
    "-m", $ModelPath,
    "--cache-type-k", $CacheTypeK,
    "--cache-type-v", $CacheTypeV,
    "-c", $ContextLength,
    "-fa", "on",  # Enable Flash Attention (if supported)
    "-ngl", "99", # Offload all layers to GPU
    "--port", $Port,
    "--host", "0.0.0.0"
)

Write-Host "🚀 Starting llama-server with TurboQuant optimization..."
Write-Host "   Model: $ModelPath"
Write-Host "   KV Cache: $CacheTypeK / $CacheTypeV (Compressed)"
Write-Host "   Context: $ContextLength tokens"
Write-Host "   Port: http://localhost:$Port"
Write-Host ""

# Start the server
Start-Process -FilePath $cmd[0] -ArgumentList ($cmd[1..($cmd.Length-1)] -join " ") -NoNewWindow -PassThru

Write-Host ""
Write-Host "✅ Server started! Connect Claw-Code to http://localhost:$Port"
Write-Host "   (Press Ctrl+C to stop this script, server will continue running)"
