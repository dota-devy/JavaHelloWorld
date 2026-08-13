param(
    [string]$HookDir = "$PWD/.git/hooks"
)
$sourceDir = "$PWD/.githooks"
if (-not (Test-Path $HookDir)) {
    Write-Host "No .git/hooks folder found at $HookDir. Ensure you're running this from the repo root." -ForegroundColor Yellow
    exit 1
}
# Copy files
Copy-Item -Path "$sourceDir\pre-commit" -Destination "$HookDir\pre-commit" -Force
Copy-Item -Path "$sourceDir\pre-commit.ps1" -Destination "$HookDir\pre-commit.ps1" -Force
# Make Unix hook executable if on WSL or Git Bash
try { icacls "$HookDir\pre-commit" /grant Everyone:RX } catch {}
Write-Host 'Installed pre-commit hooks. Make sure the Unix hook is executable if using Git Bash/WSL.' -ForegroundColor Green
