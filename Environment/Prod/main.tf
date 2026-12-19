module "resource_group" {
  source = "../../Modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "vnet" {
  source = "../../Modules/azurerm_vnet"
  vnets  = var.vnets
}

module "subnet" {
  source  = "../../Modules/azurerm_subnet"
  subnets = var.subnets
}

module "network_interface" {
  source     = "../../Modules/azurerm_network_interface"
  depends_on = [module.subnet]
  nics       = var.nics
}

module "vm" {
  source     = "../../Modules/Azurerm_vm"
  depends_on = [module.network_interface]
  vms        = var.vms
}
