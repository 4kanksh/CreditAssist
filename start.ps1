# Requires PowerShell 5.1+

Write-Host "Starting CreditAssist AI Initialization..." -ForegroundColor Cyan

# 1. Start Backend
Write-Host "Setting up backend..." -ForegroundColor Yellow
Set-Location backend

# Create venv if it doesn't exist
if (-not (Test-Path "venv")) {
    python -m venv venv
}

# Activate venv
$env:VIRTUAL_ENV="$PWD\venv"
$env:PATH="$PWD\venv\Scripts;$env:PATH"

pip install -r requirements.txt

Write-Host "Initializing Knowledge Base and ChromaDB..." -ForegroundColor Yellow
python -c "from rag_engine import RAGEngine; r = RAGEngine(); r.initialize()"

Write-Host "Starting FastAPI Server..." -ForegroundColor Green
Start-Process -NoNewWindow -FilePath "python" -ArgumentList "-m", "uvicorn", "main:app", "--reload", "--port", "8000" -PassThru

# 2. Start Frontend
Write-Host "Setting up frontend..." -ForegroundColor Yellow
Set-Location ../frontend
npm install

Write-Host "Starting Vite Server..." -ForegroundColor Green
Start-Process -NoNewWindow -FilePath "npm" -ArgumentList "run", "dev" -PassThru

Write-Host "Both servers are starting in the background." -ForegroundColor Green
Write-Host "Backend usually runs on http://localhost:8000"
Write-Host "Frontend usually runs on http://localhost:5173"

# Keep the script running to hold the window open if needed, or user can just exit
Write-Host "Press Ctrl+C to exit."
while ($true) { Start-Sleep -Seconds 1 }
