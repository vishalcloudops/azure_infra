rgs = {
  "rg1" = {
    name     = "resource1"
    location = "eastus"

  }
  "rg2" = {
    name     = "resource2"
    location = "eastus"
  }

  "rg3" = {
    name     = "resource3"
    location = "eastus"
  }
}

##  Here was have Storage

strg = {

  "strg1" = {
    name                     = "stoooe1"
    resource_group_name      = "resource1"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags                     = { environment = "dev" }

  }
  "strg2" = {
    name                     = "stoooo2"
    resource_group_name      = "resource2"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags = {
      environment = "Dev"
    }

  }
  "strg3" = {
    name                     = "stoooe3"
    resource_group_name      = "resource3"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags                     = { environment = "Dev" }

  }
}

##  Here we have Vnets

azurerm_virtual_network = {
  vnet1 = {
    name                = "vnet1"
    location            = "eastus"
    resource_group_name = "resource1"
    address_space       = ["10.0.0.0/16"]
    tags = {
      environment = "dev"
      owner       = "devops"
    }
  }

  vnet2 = {
    name                = "vnet2"
    location            = "eastus"
    resource_group_name = "resource2"
    address_space       = ["10.1.0.0/16"]
    tags = {
      environment = "dev"
      owner       = "devops"
    }
  }

  vnet3 = {
    name                = "vnet3"
    location            = "eastus"
    resource_group_name = "resource3"
    address_space       = ["10.2.0.0/16"]
    tags = {
      environment = "dev"
      owner       = "devops"
    }
  }
}
##  Here we have subnet
azurerm_subnet = {
  subnet1 = {
    name                 = "subnet1"
    resource_group_name  = "resource1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.1.0/24"]

    delegation = {
      name = "aci-delegation"
      service_delegation = {
        name = "Microsoft.ContainerInstance/containerGroups"
        actions = [
          "Microsoft.Network/virtualNetworks/subnets/join/action",
          "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action"
        ]
      }
    }
  }

  subnet2 = {
    name                 = "subnet2"
    resource_group_name  = "resource2"
    virtual_network_name = "vnet2"
    address_prefixes     = ["10.1.1.0/24"]

    delegation = {
      name = "aci-delegation"
      service_delegation = {
        name = "Microsoft.ContainerInstance/containerGroups"
        actions = [
          "Microsoft.Network/virtualNetworks/subnets/join/action",
          "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action"
        ]
      }
    }
  }

  subnet3 = {
    name                 = "subnet3"
    resource_group_name  = "resource3"
    virtual_network_name = "vnet3"
    address_prefixes     = ["10.2.1.0/24"]

    delegation = {
      name = "aci-delegation"
      service_delegation = {
        name = "Microsoft.ContainerInstance/containerGroups"
        actions = [
          "Microsoft.Network/virtualNetworks/subnets/join/action",
          "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action"
        ]
      }
    }
  }
}


###VM

vm_details = {

  vm1 = {
    nic_name            = "vm_nic_01"
    location            = "eastus"
    resource_group_name = "resource1"

    vm_name        = "vm01"
    size           = "Standrad_B1s"
    admin_username = "testuser"
    admin_password = "pass@1234"

  }
  vm2 = {

    nic_name            = "vm_nic_02"
    location            = "eastus"
    resource_group_name = "resource2"

    vm_name        = "vm02"
    size           = "Standrad_B1s"
    admin_username = "testuser"
    admin_password = "pass@1234"

  }



}














