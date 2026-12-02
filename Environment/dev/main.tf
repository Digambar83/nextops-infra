module "rg" {
  source = "../../Module/azurerm_resource_group"
  config = var.config
}
module "postgres" {
  depends_on  = [module.rg]
  source      = "../../Module/azurerm_postgres"
  postgressql = var.postgressql

}
module "webapp" {
  depends_on = [module.rg]
  source     = "../../Module/azurerm_webapp"
  webapp     = var.webapp
}
module "hubandspoke" {
  depends_on = [ module.rg ]
  source = "../../Module/hub_and_spoke"
  vnet   = var.vnet
  subnet = var.subnet

}
module "vms" {
  depends_on = [ module.hubandspoke ]
  source = "../../Module/azurerm_virtual_machine"
  vms    = var.vms
  

}
