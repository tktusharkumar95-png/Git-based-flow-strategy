output "names" {
  description = "Virtual network names keyed by the input map."
  value       = { for key, vnet in azurerm_virtual_network.vnet : key => vnet.name }
}

output "ids" {
  description = "Virtual network IDs keyed by the input map."
  value       = { for key, vnet in azurerm_virtual_network.vnet : key => vnet.id }
}
