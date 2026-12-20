variable "rgs" {}
variable "vnets" {}
variable "subnets" {}
variable "publicip" {}
variable "nics" {}
variable "vms" {}
variable "admin_password" {
  type      = string
  sensitive = true
}
