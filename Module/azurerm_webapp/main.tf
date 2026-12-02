resource "azurerm_service_plan" "this" {
    for_each = var.webapp
  name                = each.value.spname
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "this" {
    for_each = var.webapp
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  service_plan_id     = azurerm_service_plan.this[each.key].id

  site_config {
     always_on = true

     application_stack {
      python_version = each.value.python_version
      node_version   = each.value.node_version
    }

    app_command_line = each.value.app_command_line
  }

  app_settings = {
    SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
    
  }

  https_only = true
  }
