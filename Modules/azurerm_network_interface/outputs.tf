output "names" {
  description = "Network interface names keyed by the input map."
  value       = { for key, nic in azurerm_network_interface.nic : key => nic.name }
}

output "private_ip_addresses" {
  description = "Private IP addresses keyed by the input map."
  value       = { for key, nic in azurerm_network_interface.nic : key => nic.private_ip_address }
}

output "ids" {
  description = "Network interface IDs keyed by the input map."
  value       = { for key, nic in azurerm_network_interface.nic : key => nic.id }
}
