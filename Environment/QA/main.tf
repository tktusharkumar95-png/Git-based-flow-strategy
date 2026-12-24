module "resource_group" {
  source = "../../Modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "vnet" {
  source     = "../../Modules/azurerm_vnet"
  depends_on = [module.resource_group]
  vnets      = var.vnets
}

module "subnet" {
  source     = "../../Modules/azurerm_subnet"
  depends_on = [module.vnet]
  subnets    = var.subnets
}

module "public_ip" {
  source     = "../../Modules/azurerm_public_ip"
  depends_on = [module.resource_group]
  publicip   = var.publicip
}

module "nsgs" {
  source     = "../../Modules/azurerm_nsg"
  depends_on = [module.resource_group]
  nsgs       = var.nsgs
}

module "network_interface" {
  source = "../../Modules/azurerm_network_interface"

  depends_on = [module.subnet, module.public_ip]

  nics    = var.nics
  nsg_ids = module.nsgs.nsg_ids
}

module "vm" {
  source     = "../../Modules/Azurerm_vm"
  depends_on = [module.network_interface]
  vms        = var.vms
}