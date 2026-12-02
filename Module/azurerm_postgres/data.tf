data "http" "myip" {
  url = "https://api.ipify.org/"
}
data "azurerm_key_vault" "this" {
  name                = "nextops-keyvault"
  resource_group_name = "rg-nextops-ci-dev"
}

data "azurerm_key_vault_secret" "dbusername" {
  name         = "dbusername"
  key_vault_id = data.azurerm_key_vault.this.id
}
data "azurerm_key_vault_secret" "dbpassword" {
  name         = "dbpassword"
  key_vault_id = data.azurerm_key_vault.this.id
}
