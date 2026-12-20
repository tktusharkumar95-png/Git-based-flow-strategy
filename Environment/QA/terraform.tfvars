rgs = {
  main = {
    name     = "rg-gfs-qa-krc-001"
    location = "koreacentral"
  }
}

vnets = {
  main = {
    name                = "vnet-gfs-qa-krc-001"
    address_space       = "10.20.0.0/16"
    location            = "koreacentral"
    resource_group_name = "rg-gfs-qa-krc-001"
  }
}

subnets = {
  main = {
    name                 = "snet-gfs-qa-krc-001"
    resource_group_name  = "rg-gfs-qa-krc-001"
    virtual_network_name = "vnet-gfs-qa-krc-001"
    address_prefix       = "10.20.1.0/24"
  }
}

publicip = {
  main = {
    name                = "pip-gfs-qa-krc-001"
    location            = "koreacentral"
    resource_group_name = "rg-gfs-qa-krc-001"
  }
}

nics = {
  main = {
    name                 = "nic-gfs-qa-krc-001"
    location             = "koreacentral"
    resource_group_name  = "rg-gfs-qa-krc-001"
    subnet_name          = "snet-gfs-qa-krc-001"
    virtual_network_name = "vnet-gfs-qa-krc-001"
    public_name          = "pip-gfs-qa-krc-001"
  }
}

vms = {
  main = {
    name                    = "vm-gfs-qa-krc-001"
    resource_group_name     = "rg-gfs-qa-krc-001"
    location                = "koreacentral"
    size                    = "Standard_B2s"
    admin_username          = "admintushar"
    disable_password_authentication = false
    nic_name                = "nic-gfs-qa-krc-001"
    nic_resource_group_name = "rg-gfs-qa-krc-001"
  }
}
