variable "resource_group_name" {}
variable "location" {}
variable "lb_name" {}
variable "public_ip_id" {
    type = string
}
variable "tags" {
    type = map(string)
}