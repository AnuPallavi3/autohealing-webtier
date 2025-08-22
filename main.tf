resource "azurerm_resource_group" "rg" {
    name = var.resource_group_name
    location = var.location
    tags = var.tags
}

module "networking" {
    source = "./Modules/Network"
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    vnet_name = var.vnet_name
    vnet_address_space = var.vnet_address_space
    subnet_name = var.subnet_name
    subnet_prefix = var.subnet_prefix
    nsg_name = var.nsg_name
    public_ip_name = var.public_ip_name
    tags = var.tags
}


module "loadbalancer" {
    source = "./Modules/loadbalancer"
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    lb_name = var.lb_name
    public_ip_id = module.networking.public_ip_id

    tags = var.tags
}


module "compute" {
    source = "./Modules/Compute"
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    vmss_name = var.vmss_name
    vm_size = var.vm_size
    instance_count = var.instance_count
    admin_username = var.admin_username
    subnet_id = module.networking.subnet_id
    lb_backend_pool_id = module.loadbalancer.lb_backend_pool_id
    tags = var.tags
}