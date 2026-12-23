module "resource_group" {
  source = "../../Modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "vnet" {
  depends_on = [module.resource_group]
  source = "../../Modules/azurerm_vnet"
  vnets  = var.vnets
}

module "subnet" {
  depends_on = [module.vnet]
  source  = "../../Modules/azurerm_subnet"
  subnets = var.subnets
}

module "public_ip" {
  source     = "../../Modules/azurerm_public_ip"
  depends_on = [module.resource_group]
  publicip   = var.publicip
}

module "network_interface" {
  source     = "../../Modules/azurerm_network_interface"
  depends_on = [module.subnet, module.public_ip]
  nics       = var.nics
}

module "vm" {
  source     = "../../Modules/Azurerm_vm"
  depends_on = [module.network_interface]
  vms        = var.vms
}
