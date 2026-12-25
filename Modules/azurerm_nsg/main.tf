resource "azurerm_network_security_group" "nsg" {
  for_each = var.nsgs

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "security_rule" {
    for_each = try(each.value.security_rules, [])
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = try(security_rule.value.direction, "Inbound")
      access                     = try(security_rule.value.access, "Allow")
      protocol                   = try(security_rule.value.protocol, "Tcp")
      source_port_range          = try(security_rule.value.source_port_range, "*")
      destination_port_range     = try(security_rule.value.destination_port_range, security_rule.value.destination_port)
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = try(security_rule.value.destination_address_prefix, "*")
  }
  }
}