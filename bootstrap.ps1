# ===========================
# bootstrap.ps1
# Configure VM with:
# - Chocolatey
# - Python 3.11
# - Node.js LTS
# - Git
# - Azure CLI
# - VS Code + extensions
# - Microsoft Graph PowerShell
# - Core Python libraries
# ===========================
Write-Host "Starting bootstrap..." -ForegroundColor Cyan
# 1. Install Chocolatey
Write-Host "Installing Chocolatey..." -ForegroundColor Cyan
Set-ExecutionPolicy Bypass -Scope Process -Force
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12
Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.# 2. Install core tools via Chocolatey
Write-Host "Installing development tools..." -ForegroundColor Cyan
choco install -y git vscode python311 nodejs-lts azure-cli
# 3. Microsoft Graph PowerShell
Write-Host "Installing Microsoft Graph PowerShell module..." -ForegroundColor Cyan
Install-Module Microsoft.Graph -Scope AllUsers -Force
# 4. Python packages
Write-Host "Installing Python packages..." -ForegroundColor Cyan
$python = "C:\Python311\python.exe"
if (-Not (Test-Path $python)) { $python = "python" }
$requirements = @"
flask
gunicorn
httpx
requests
openai
azure-identity
azure-core
msal
msal-extensions
python-dotenv
pydantic
loguru
"@
New-Item -ItemType Directory -Force -Path "C:\Setup" | Out-Null
$reqFile = "C:\Setup\requirements.txt"
$requirements | Out-File -FilePath $reqFile -Encoding utf8
& $python -m pip install --upgrade pip
& $python -m pip install -r $reqFile
# 5. VS Code Extensions
Write-Host "Installing VS Code extensions..." -ForegroundColor Cyan
$codeCmd = "C:\Program Files\Microsoft VS Code\bin\code.cmd"
if (Test-Path $codeCmd) {
& $codeCmd --install-extension ms-python.python --force
& $codeCmd --install-extension ms-python.vscode-pylance --force
& $codeCmd --install-extension GitHub.copilot --force
& $codeCmd --install-extension GitHub.copilot-chat --force
}
Write-Host "Bootstrap completed successfully." -ForegroundColor Green