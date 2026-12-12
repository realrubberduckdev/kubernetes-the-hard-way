# Provisions the four machines described in docs\01-prerequisites.md.
$ErrorActionPreference = "Stop"

foreach ($Script in @(
    "create-azure-jumpbox.ps1"
    "create-azure-server.ps1"
    "create-azure-node-0.ps1"
    "create-azure-node-1.ps1"
)) {
    & "$PSScriptRoot\$Script"
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
