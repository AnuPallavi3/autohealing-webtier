resource "azurerm_lb" "lb" {
    name = var.lb_name
    location = var.location
    resource_group_name = var.resource_group_name
    sku = "Standard"
    tags = var.tags

    frontend_ip_configuration {
        name = "Public_IP"
        public_ip_address_id = var.public_ip_id

    }
}

resource "azurerm_lb_backend_address_pool" "backendpool" {
    name = "backend-pool"
    #resource_group_name = var.resource_group_name
    loadbalancer_id = azurerm_lb.lb.id
}

resource "azurerm_lb_probe" "http_probe" {
    name = "http-probe"
    #resource_group_name = var.resource_group_name
    loadbalancer_id = azurerm_lb.lb.id
    protocol = "Http"
    port = 80
    request_path = "/"
    interval_in_seconds = 5
    number_of_probes = 2

}




