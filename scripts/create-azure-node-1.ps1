# Provisions the second worker described in docs\01-prerequisites.md.
& "$PSScriptRoot\create-azure-private-vm.ps1" -Role Node1
exit $LASTEXITCODE
