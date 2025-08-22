variable "resource_group_name" {}
variable "location" {}
variable "vmss_name" {}
variable "vm_size" {}
variable "instance_count" {}
variable "admin_username" {}
variable "subnet_id" {}
variable "lb_backend_pool_id" {}
variable "tags" {
type = map(string)
}