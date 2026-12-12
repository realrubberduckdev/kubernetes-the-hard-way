# Provisions the jumpbox described in docs\01-prerequisites.md.
param(
    [string]$Location = "uksouth",
    [string]$ResourceGroup = "kubernetes-hard-way"
)

az group create --name $ResourceGroup --location $Location --output none
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

az network vnet create --resource-group $ResourceGroup --name kubernetes-vnet `
    --address-prefixes 10.0.0.0/16 --subnet-name default --subnet-prefixes 10.0.0.0/24 --output none
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

az vm create --resource-group $ResourceGroup --name jumpbox `
    --image Debian:debian-12:12:latest --size Standard_B1s `
    --vnet-name kubernetes-vnet --subnet default --public-ip-address jumpbox-ip --public-ip-sku Standard `
    --admin-username azureuser --generate-ssh-keys `
    --storage-sku Premium_LRS --os-disk-size-gb 64
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
