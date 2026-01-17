resource "azurerm_public_ip" "example" {
  name                = "Test"
  resource_group_name = "resource1"
  location            = "east us"
  allocation_method   = "Static"

  tags = {
    environment = "Production"
  }
}