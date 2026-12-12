# Provisions the first worker described in docs\01-prerequisites.md.
& "$PSScriptRoot\create-azure-private-vm.ps1" -Role Node0
exit $LASTEXITCODE
