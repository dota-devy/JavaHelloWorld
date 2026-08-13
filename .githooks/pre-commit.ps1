param()
# PowerShell pre-commit hook for Windows
$ErrorActionPreference = 'Stop'
$repoRoot = git rev-parse --show-toplevel
if (Test-Path "$repoRoot\mvnw.cmd") { $mvnw = "$repoRoot\mvnw.cmd" } else { $mvnw = 'mvn' }
Write-Host 'Running Spotless formatter...'
& $mvnw com.diffplug.spotless:spotless-maven-plugin:2.38.0:apply
Write-Host 'Running Checkstyle (maven verify)...'
& $mvnw verify -q
Write-Host 'Pre-commit checks passed.'
exit 0
