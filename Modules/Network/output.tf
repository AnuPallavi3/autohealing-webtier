
output "subnet_id" {
    value = azurerm_subnet.subnet.id
}

output "public_ip_address" {
  value = azurerm_public_ip.my_public_ip.ip_address
}

output "public_ip_id" {
  value = azurerm_public_ip.my_public_ip.id
}