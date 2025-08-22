location = "Australia-East"
resource_group_name = "rg-webtier"

tags = {
    environment = "dev"
    owner = "AnuPallavi"
    project = "webtier-selfhealing"
}

vnet_name = "selfheal-vnet"
vnet_address_space = "10.0.0.0/16"
subnet_name = "webtier-subnet"
subnet_prefix = "10.0.1.0/24"
nsg_name = "webtier-nsg"


lb_name = "selfheal-lb"
public_ip_name = "selfheal-public-ip"

vmss_name = "selfheal-vmss"
vm_size = "Standard_B1S"
instance_count = 2
admin_username = "azureuser"


# just putting dummy values
#client_id = "dummy-client-id"
#client_secret = "dummy-client-secret"
#subscription_id = "dummy-subscription-id"
#tenant_id = "dummy-tenant-id"
