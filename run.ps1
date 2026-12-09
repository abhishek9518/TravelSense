# TravelSense One-Click PowerShell Launcher
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "       TRAVELSENSE AI FULL-STACK PLATFORM LAUNCHER        " -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan

$ProjectRoot = $PSScriptRoot
$PythonPath = "C:\Users\abhia\AppData\Local\Programs\Python\Python313\python.exe"
if (-not (Test-Path $PythonPath)) {
    $PythonPath = "$env:LOCALAPPDATA\Programs\Python\Python313\python.exe"
}

Write-Host "`n[1/3] Starting FastAPI Backend on http://127.0.0.1:8000 ..." -ForegroundColor Green
$BackendArgs = "-m uvicorn main:app --app-dir `"$ProjectRoot\backend`" --host 127.0.0.1 --port 8000"
Start-Process -FilePath $PythonPath -ArgumentList $BackendArgs -WindowStyle Normal

Start-Sleep -Seconds 2

Write-Host "[2/3] Opening Browser at http://localhost:5173 ..." -ForegroundColor Green
Start-Process "http://localhost:5173"

Write-Host "[3/3] Starting Vite Frontend Server on port 5173 ..." -ForegroundColor Green
Set-Location $ProjectRoot
npx vite --port 5173 --host
