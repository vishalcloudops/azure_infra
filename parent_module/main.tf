module "rgs" {
  source = "../azurerm_resorce"
  rgs    = var.rgs

}

module "strg" {
  depends_on = [module.rgs]
  source     = "../azurerm_storage"
  strg       = var.strg

}

module "azurerm_virtual_network" {
  depends_on              = [module.rgs]
  source                  = "../azurerm_vnet"
  azurerm_virtual_network = var.azurerm_virtual_network

}

module "azurerm_subnet" {
  depends_on     = [module.azurerm_virtual_network]
  source         = "../azurerm_subnet"
  azurerm_subnet = var.azurerm_subnet

}

module "vm" {
  depends_on = [module.azurerm_subnet]
  source     = "../vm"
  vm_details = var.vm_details

}