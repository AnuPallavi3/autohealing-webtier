#terraform {
# backend "azurerm" {
    #resource_group_name  = "rg-tfstate"
    #storage_account_name = "tfstatewebtier"
    #container_name       = "tfstatefiles"
    #key                  = "autoheal-webtier.tfstate"
  #}
#}


provider "azurerm" {
features {}
skip_provider_registration = true
use_msi                      = false

#resource_provider_registrations = "none"
}


