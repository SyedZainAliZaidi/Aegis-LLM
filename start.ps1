Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "      AEGIS // AI FIREWALL & GATEWAY PROXY" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

$root = $PSScriptRoot
$env:PYTHONPATH = $root

Write-Host "[*] Starting Aegis Backend Service on http://localhost:8000..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$root'; `$env:PYTHONPATH='$root'; python -m uvicorn backend.main:app --host 0.0.0.0 --port 8000 --reload"

Write-Host "[*] Starting Aegis Frontend Simulator on http://localhost:5173..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$root\frontend'; npm run dev"

Write-Host "`n[✓] Both services launched successfully!" -ForegroundColor Cyan
Write-Host "Open http://localhost:5173 in your browser to access the dashboard." -ForegroundColor White
