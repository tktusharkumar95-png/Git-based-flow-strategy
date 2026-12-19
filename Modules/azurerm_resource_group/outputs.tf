output "names" {
  description = "Resource group names keyed by the input map."
  value       = { for key, rg in azurerm_resource_group.rg : key => rg.name }
}

output "ids" {
  description = "Resource group IDs keyed by the input map."
  value       = { for key, rg in azurerm_resource_group.rg : key => rg.id }
}
