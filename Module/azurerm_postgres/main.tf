resource "azurerm_postgresql_flexible_server" "this" {
    for_each = var.postgressql
  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = "16"
#   delegated_subnet_id           = azurerm_subnet.example.id
#   private_dns_zone_id           = azurerm_private_dns_zone.example.id
  public_network_access_enabled = true
  administrator_login           = data.azurerm_key_vault_secret.dbusername.value
  administrator_password        = data.azurerm_key_vault_secret.dbpassword.value
  zone                          = "1"

  storage_mb   = 32768
  storage_tier = "P4"

  sku_name   = "GP_Standard_D2s_v3"
#   depends_on = [azurerm_private_dns_zone_virtual_network_link.example]

}

resource "azurerm_postgresql_flexible_server_firewall_rule" "psql_firewall" {
    for_each = var.postgressql
  name             = each.value.firewallname
  server_id        = azurerm_postgresql_flexible_server.this[each.key].id
  start_ip_address = data.http.myip.response_body
  end_ip_address   = data.http.myip.response_body
}