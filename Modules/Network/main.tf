resource "azurerm_virtual_network" "vnet" {
    name = var.vnet_name
    resource_group_name = var.resource_group_name
    location = var.location
    address_space = [var.vnet_address_space]
    tags = var.tags
}

resource "azurerm_subnet" "subnet" {
    name = var.subnet_name
    resource_group_name = var.resource_group_name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes = [var.subnet_prefix]
}

resource "azurerm_network_security_group" "nsg" {
    name = var.nsg_name
    location = var.location
  resource_group_name = "var.resource_group_name"
  tags = var.tags
}

#Load Balancer
resource "azurerm_public_ip" "my_public_ip" {
  name                = var.public_ip_name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}





