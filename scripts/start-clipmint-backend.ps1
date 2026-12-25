# ClipMint 1-Click Backend + Cloudflare Tunnel Launcher
# Usage: Run from PowerShell to enable real MP4/MP3 downloads via your home IP (no YouTube bot-check).

param(
    [string]$BackendDir = "",
    [int]$Port = 8000
)

if (-not $BackendDir) {
    $BackendDir = Read-Host "Enter full path to your clipmint-yt\backend folder"
}

if (-not (Test-Path (Join-Path $BackendDir "server.py"))) {
    Write-Host "ERROR: server.py not found in $BackendDir" -ForegroundColor Red
    exit 1
}

$cloudflared = Get-Command cloudflared -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source
if (-not $cloudflared) {
    $defaultPath = "C:\Program Files (x86)\cloudflared\cloudflared.exe"
    if (Test-Path $defaultPath) { $cloudflared = $defaultPath }
}

if (-not $cloudflared) {
    Write-Host "ERROR: cloudflared not found. Install with: winget install --id Cloudflare.cloudflared" -ForegroundColor Red
    exit 1
}

Write-Host "Starting ClipMint FastAPI backend on http://127.0.0.1:$Port ..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$BackendDir'; python -m uvicorn server:app --host 127.0.0.1 --port $Port"

Start-Sleep -Seconds 2
Write-Host "Starting free Cloudflare Tunnel..." -ForegroundColor Green
Write-Host "Copy the generated https://*.trycloudflare.com URL into ClipMint Settings!" -ForegroundColor Yellow
& $cloudflared tunnel --url "http://127.0.0.1:$Port" --no-autoupdate
