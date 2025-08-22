output "vmss_id" { 
    value = module.compute.vmss_id 
    }
output "public_ip" {
  value = module.networking.public_ip_address
}
