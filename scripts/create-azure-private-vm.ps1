param(
    [Parameter(Mandatory)]
    [ValidateSet("Server", "Node0", "Node1")]
    [string]$Role
)

$Config = Import-PowerShellDataFile -Path "$PSScriptRoot\azure-config.psd1" -ErrorAction Stop

$SubnetId = az network vnet subnet show --resource-group $Config.ResourceGroup --vnet-name $Config.VnetName `
    --name $Config.SubnetName --query id --output tsv
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

az vm create --resource-group $Config.ResourceGroup --location $Config.Location --name $Config.VmNames[$Role] `
    --image $Config.Image --size $Config.ClusterVmSize --subnet $SubnetId --public-ip-address= `
    --admin-username $Config.AdminUsername --generate-ssh-keys `
    --storage-sku $Config.StorageSku --os-disk-size-gb $Config.OsDiskSizeGb
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
