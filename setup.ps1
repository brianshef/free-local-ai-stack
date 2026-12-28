$ErrorActionPreference = "Stop"

Write-Host "=== Free Local AI Stack Setup ===" -ForegroundColor Cyan

# Install Rancher Desktop and Ollama via winget if missing
if (-not (Get-Command rdctl -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Rancher Desktop..." -ForegroundColor Yellow
    winget install --id SUSE.RancherDesktop -e --accept-source-agreements --accept-package-agreements
}
if (-not (Get-Command ollama -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Ollama..." -ForegroundColor Yellow
    winget install --id Ollama.Ollama -e --accept-source-agreements --accept-package-agreements
}

# Configure Ollama for WSL2 access and keep-alive VRAM persistence
[Environment]::SetEnvironmentVariable("OLLAMA_HOST", "0.0.0.0:11434", "User")
[Environment]::SetEnvironmentVariable("OLLAMA_KEEP_ALIVE", "-1", "User")
$env:OLLAMA_HOST = "0.0.0.0:11434"
$env:OLLAMA_KEEP_ALIVE = "-1"

# Pull default local coding model
$model = "qwen2.5-coder:7b"
Write-Host "Pulling local fallback model: $model..." -ForegroundColor Yellow
ollama pull $model

# Copy docker-compose.yml into WSL2 ~/omniroute and start stack
$repoPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$wslRepo = wsl wslpath -a "$repoPath"
wsl -d Ubuntu -- bash -lc "mkdir -p ~/omniroute && cp '$wslRepo/docker-compose.yml' ~/omniroute/ && cd ~/omniroute && docker compose up -d"

# Install OpenCode in WSL2 if missing
wsl -d Ubuntu -- bash -lc 'command -v opencode >/dev/null 2>&1 || curl -fsSL https://opencode.ai/install | bash'

# Detect Windows host IP from WSL2
$winIp = (wsl -d Ubuntu -- bash -lc "ip route show | grep -i default | awk '{ print \$3 }'").Trim()
Write-Host "`nOllama Self-Hosted Base URL for OmniRoute: http://$winIp`:11434/v1" -ForegroundColor Green

# Write OpenCode config from template
$omniKey = Read-Host "Paste your OmniRoute API key (or press Enter to fill it in later)"
if ([string]::IsNullOrWhiteSpace($omniKey)) { $omniKey = "YOUR_OMNIROUTE_KEY" }

wsl -d Ubuntu -- bash -lc "mkdir -p ~/.config/opencode && sed 's/YOUR_OMNIROUTE_KEY/$omniKey/g' '$wslRepo/opencode.template.json' > ~/.config/opencode/opencode.json"

# Create Desktop shortcut for start-ai-stack.ps1
$desktop = [Environment]::GetFolderPath("Desktop")
$wshell = New-Object -ComObject WScript.Shell
$shortcut = $wshell.CreateShortcut("$desktop\Start AI Stack.lnk")
$shortcut.TargetPath = "powershell.exe"
$shortcut.Arguments = "-ExecutionPolicy Bypass -File `"$repoPath\start-ai-stack.ps1`""
$shortcut.WorkingDirectory = $repoPath
$shortcut.Save()

Write-Host "`nSetup complete! Run the 'Start AI Stack' shortcut on your Desktop." -ForegroundColor Cyan