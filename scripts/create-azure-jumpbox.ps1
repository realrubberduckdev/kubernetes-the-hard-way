# Provisions the jumpbox described in docs\01-prerequisites.md.
$Config = Import-PowerShellDataFile -Path "$PSScriptRoot\azure-config.psd1" -ErrorAction Stop

az group create --name $Config.ResourceGroup --location $Config.Location --output none
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

az network vnet create --resource-group $Config.ResourceGroup --name $Config.VnetName `
    --address-prefixes $Config.VnetPrefix --subnet-name $Config.SubnetName --subnet-prefixes $Config.SubnetPrefix --output none
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

az vm create --resource-group $Config.ResourceGroup --location $Config.Location --name $Config.VmNames.Jumpbox `
    --image $Config.Image --size $Config.JumpboxSize `
    --vnet-name $Config.VnetName --subnet $Config.SubnetName --public-ip-address $Config.JumpboxPublicIp --public-ip-sku Standard `
    --admin-username $Config.AdminUsername --generate-ssh-keys `
    --storage-sku $Config.StorageSku --os-disk-size-gb $Config.OsDiskSizeGb
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
