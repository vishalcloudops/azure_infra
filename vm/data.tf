data "azurerm_subnet" "subnets" {
    name = "subnet1"
    resource_group_name = "resource1"
    virtual_network_name = "vnet1"

}
