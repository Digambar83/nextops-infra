resource "azurerm_virtual_network" "this" {
    for_each = var.vnet
  name                = each.value.name
  address_space       = each.value.address_space
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_subnet" "this" {
  
    for_each = var.subnet
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = azurerm_virtual_network.this[each.value.vnetkey].name
  address_prefixes     = each.value.address_prefixes
}