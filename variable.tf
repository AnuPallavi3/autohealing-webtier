variable "location" {}
variable "resource_group_name" {}
variable "tags"{
    type = map(string)
}

variable "vnet_name" {}
variable "vnet_address_space" {}
variable "subnet_name"{}
variable "subnet_prefix" {}
variable "nsg_name" {}


variable "lb_name" {}
variable "public_ip_name" {}


variable "vmss_name" {}
variable "vm_size" {}
variable "instance_count" {}
variable "admin_username" {}





variable "client_id" {}
variable "client_secret" {}
#variable "subscription_id" {}
#variable "tenant_id" {}