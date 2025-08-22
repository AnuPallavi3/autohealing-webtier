resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
    name = var.vmss_name
    resource_group_name = var.resource_group_name
    location = var.location
    sku = var.vm_size
    instances = var.instance_count
    admin_username = var.admin_username

    source_image_reference {
        publisher = "canonical"
        offer = "UbuntuServer"
        sku = "18.04-LTS"
        version = "latest"
    }

    os_disk {
        caching = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    custom_data = base64encode(file("${path.module}/nginx-init.yaml"))

    network_interface {
        name = "${var.vmss_name}-nic"
        primary = true

        ip_configuration {
            name = "vmss-ipconfig"
            subnet_id = var.subnet_id
            load_balancer_backend_address_pool_ids = [var.lb_backend_pool_id]
        }
    }
tags = var.tags

}




