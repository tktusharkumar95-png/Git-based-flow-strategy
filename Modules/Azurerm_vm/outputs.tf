output "ids" {
  description = "Virtual machine IDs keyed by the input map."
  value       = { for key, vm in azurerm_linux_virtual_machine.vm : key => vm.id }
}

output "private_ip_addresses" {
  description = "Private IP addresses keyed by the input map."
  value       = { for key, nic in data.azurerm_network_interface.nic : key => nic.private_ip_address }
}
