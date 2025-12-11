module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs = var.rgs
}  

module "virtual_network" {
  source = "../../modules/azurerm_networking"
  rgs    = var.rgs
  
}