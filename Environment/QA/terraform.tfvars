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
    size                    = "Standard_D2alds_v6"
    admin_username          = "admintushar"
    disable_password_authentication = false
    admin_password                  = "Tushar@1234"
    nic_name                = "nic-gfs-qa-krc-001"
    nic_resource_group_name = "rg-gfs-qa-krc-001"
    # OS Disk attributes (azurerm_linux_virtual_machine -> os_disk)
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"

    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server" # x64 Gen2 ke liye
    version   = "latest"
  }
}

nsgs = {
  main = {
    name                = "nsg-gfs-qa-krc-001"
    location            = "koreacentral"
    resource_group_name = "rg-gfs-qa-krc-001"

    security_rules = [
      {
        name                 = "Allow-SSH"
        priority             = 100
        destination_port     = "22"
        source_address_prefix = "*"
      },
      {
        name                 = "Allow-HTTP"
        priority             = 110
        destination_port     = "80"
        source_address_prefix = "*"
      }
    ]
  }
}
