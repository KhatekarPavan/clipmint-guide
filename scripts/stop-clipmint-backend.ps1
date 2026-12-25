# ClipMint 1-Click Backend + Cloudflare Tunnel Stopper
# Cleanly stops uvicorn (port 8000) and cloudflared processes on Windows.

Write-Host "Stopping cloudflared tunnel processes..." -ForegroundColor Yellow
Get-Process -Name "cloudflared" -ErrorAction SilentlyContinue | Stop-Process -Force

Write-Host "Stopping uvicorn / ClipMint backend on port 8000..." -ForegroundColor Yellow
$conns = Get-NetTCPConnection -LocalPort 8000 -State Listen -ErrorAction SilentlyContinue
foreach ($c in $conns) {
    Stop-Process -Id $c.OwningProcess -Force -ErrorAction SilentlyContinue
    Write-Host "Stopped PID $($c.OwningProcess)" -ForegroundColor Green
}

Write-Host "Done! Both backend services are stopped. Your Netlify frontend stays live 24/7." -ForegroundColor Cyan
