@{
    Location = "uksouth"
    ResourceGroup = "kubernetes-hard-way"
    VnetName = "kubernetes-vnet"
    SubnetName = "default"
    VnetPrefix = "10.0.0.0/16"
    SubnetPrefix = "10.0.0.0/24"
    Image = "Debian:debian-12:12:latest"
    AdminUsername = "azureuser"
    JumpboxSize = "Standard_B1s"
    # B1ms meets the lab's 2 GiB requirement but is not included in the free VM allowance.
    ClusterVmSize = "Standard_B1ms"
    StorageSku = "Premium_LRS"
    OsDiskSizeGb = 64
    JumpboxPublicIp = "jumpbox-ip"
    VmNames = @{
        Jumpbox = "jumpbox"
        Server = "server"
        Node0 = "node-0"
        Node1 = "node-1"
    }
}
