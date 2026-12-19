output "vm_id" {
  description = "ID of the Prod Linux VM."
  value       = module.vm.ids["main"]
}

output "vm_private_ip_address" {
  description = "Private IP address of the Prod VM's NIC."
  value       = module.vm.private_ip_addresses["main"]
}
