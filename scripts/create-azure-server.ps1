# Provisions the server described in docs\01-prerequisites.md.
& "$PSScriptRoot\create-azure-private-vm.ps1" -Role Server
exit $LASTEXITCODE
