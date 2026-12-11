$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "=== SMB CyberGuard Launcher ===" -ForegroundColor Cyan

# Ensure backend DB migrations and demo seed data are applied
Push-Location (Join-Path $root "backend")
& .\.venv\Scripts\alembic.exe upgrade head
& .\.venv\Scripts\python.exe seed_db.py
Pop-Location

Write-Host "Starting FastAPI backend on http://127.0.0.1:8000 ..." -ForegroundColor Green
$backendProc = Start-Process -FilePath (Join-Path $root "backend\.venv\Scripts\uvicorn.exe") `
    -ArgumentList "app.main:app", "--host", "127.0.0.1", "--port", "8000" `
    -WorkingDirectory (Join-Path $root "backend") `
    -PassThru

Write-Host "Starting Vite frontend on http://127.0.0.1:5173 ..." -ForegroundColor Green
$frontendProc = Start-Process -FilePath "npm.cmd" `
    -ArgumentList "run", "dev", "--", "--host", "127.0.0.1", "--port", "5173" `
    -WorkingDirectory (Join-Path $root "frontend") `
    -PassThru

Write-Host ""
Write-Host "SMB CyberGuard is running:" -ForegroundColor Cyan
Write-Host "  Web App : http://127.0.0.1:5173"
Write-Host "  API Docs: http://127.0.0.1:8000/docs"
Write-Host "  Demo    : admin@abc-demo.example / CyberDemo@2026 (or click 'Explore Live Demo')"
Write-Host ""
Write-Host "Press Ctrl+C to stop both servers." -ForegroundColor Yellow

try {
    Wait-Process -Id $backendProc.Id, $frontendProc.Id
} finally {
    if (!$backendProc.HasExited) { Stop-Process -Id $backendProc.Id -Force }
    if (!$frontendProc.HasExited) { Stop-Process -Id $frontendProc.Id -Force }
}
