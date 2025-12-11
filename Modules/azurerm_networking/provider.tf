terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.50.0"
    }
  }

backend "azurerm" {
    resource_group_name  = "monobackend"
    storage_account_name = "backenddb"
    container_name       = "backendcontainer"
    key                  = "testing.terraform.tfstate"

    subscription_id      = "21ae3826-7c53-4112-a85b-3782e5ef3301"
    tenant_id            = "8e63d253-4bfa-48d1-af9e-7cacbf7f8ef5"
  }


}

provider "azurerm" {
  features {}
  subscription_id = "21ae3826-7c53-4112-a85b-3782e5ef3301"
}