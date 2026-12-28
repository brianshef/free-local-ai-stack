Write-Host "Starting Free Local AI Stack..." -ForegroundColor Cyan

# Start Ollama if not running
if (-not (Get-Process -Name "ollama" -ErrorAction SilentlyContinue)) {
    Start-Process -FilePath "$env:LOCALAPPDATA\Programs\Ollama\ollama app.exe" -ErrorAction SilentlyContinue
}

# Start Rancher Desktop if not running
if (-not (Get-Process -Name "Rancher Desktop" -ErrorAction SilentlyContinue)) {
    Start-Process -FilePath "$env:LOCALAPPDATA\Programs\Rancher Desktop\Rancher Desktop.exe" -ErrorAction SilentlyContinue
}

# Wait for Docker inside WSL2
Write-Host "Waiting for Docker engine in WSL2..." -ForegroundColor Yellow
$retries = 30
while ($retries -gt 0) {
    wsl -d Ubuntu -- bash -lc "docker info >/dev/null 2>&1"
    if ($LASTEXITCODE -eq 0) { break }
    Start-Sleep -Seconds 2
    $retries--
}

# Start OmniRoute + Redis
wsl -d Ubuntu -- bash -lc "cd ~/omniroute && docker compose up -d"

# Open OmniRoute UI and launch WSL2 ready for OpenCode
Start-Process "http://localhost:20128"
Start-Process wsl.exe -ArgumentList "-d Ubuntu -- bash -lc `"cd ~/omniroute; echo 'OmniRoute is running at http://localhost:20128. Type opencode to start coding.'; exec bash`""
