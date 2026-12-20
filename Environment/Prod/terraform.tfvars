rgs = {
  main = {
    name     = "rg-gfs-prod-krc-001"
    location = "koreacentral"
  }
}

vnets = {
  main = {
    name                = "vnet-gfs-prod-krc-001"
    address_space       = "10.30.0.0/16"
    location            = "koreacentral"
    resource_group_name = "rg-gfs-prod-krc-001"
  }
}

subnets = {
  main = {
    name                 = "snet-gfs-prod-krc-001"
    resource_group_name  = "rg-gfs-prod-krc-001"
    virtual_network_name = "vnet-gfs-prod-krc-001"
    address_prefix       = "10.30.1.0/24"
  }
}

publicip = {
  main = {
    name                = "pip-gfs-prod-krc-001"
    location            = "koreacentral"
    resource_group_name = "rg-gfs-prod-krc-001"
  }
}

nics = {
  main = {
    name                 = "nic-gfs-prod-krc-001"
    location             = "koreacentral"
    resource_group_name  = "rg-gfs-prod-krc-001"
    subnet_name          = "snet-gfs-prod-krc-001"
    virtual_network_name = "vnet-gfs-prod-krc-001"
    public_name          = "pip-gfs-prod-krc-001"
  }
}

vms = {
  main = {
    name                    = "vm-gfs-prod-krc-001"
    resource_group_name     = "rg-gfs-prod-krc-001"
    location                = "koreacentral"
    size                    = "Standard_B2s"
    admin_username          = "admintushar"
    disable_password_authentication = false
    nic_name                = "nic-gfs-prod-krc-001"
    nic_resource_group_name = "rg-gfs-prod-krc-001"
  }
}
