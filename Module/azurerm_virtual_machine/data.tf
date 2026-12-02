data "azurerm_key_vault" "this" {
  name                = "nextops-keyvault"
  resource_group_name = "rg-nextops-ci-dev"
}

data "azurerm_key_vault_secret" "vmusername" {
  name         = "devopsadmin"
  key_vault_id = data.azurerm_key_vault.this.id
}
data "azurerm_key_vault_secret" "vmpassword" {
  name         = "devopspassword"
  key_vault_id = data.azurerm_key_vault.this.id
}

data "azurerm_subnet" "subnet" {
  for_each = var.vms
  name                 = each.value.subnetname
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}