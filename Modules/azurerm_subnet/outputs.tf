output "names" {
  description = "Subnet names keyed by the input map."
  value       = { for key, subnet in azurerm_subnet.subnet : key => subnet.name }
}

output "ids" {
  description = "Subnet IDs keyed by the input map."
  value       = { for key, subnet in azurerm_subnet.subnet : key => subnet.id }
}
