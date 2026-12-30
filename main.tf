# Linux App Service
resource "azurerm_linux_web_app" "linux" {
  for_each = {
    for key, app in var.app_services :
    key => app if lower(app.os_type) == "linux"
  }

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  service_plan_id = data.azurerm_service_plan.plan[each.key].id

  https_only                    = each.value.https_only
  public_network_access_enabled = each.value.public_network_access_enabled

  site_config {
    always_on         = each.value.site_config.always_on
    minimum_tls_version = each.value.site_config.minimum_tls_version
    http2_enabled     = each.value.site_config.http2_enabled

    application_stack {
      python_version = each.value.site_config.application_stack.python_version
      node_version   = each.value.site_config.application_stack.node_version
      dotnet_version = each.value.site_config.application_stack.dotnet_version
      java_version   = each.value.site_config.application_stack.java_version
      php_version    = each.value.site_config.application_stack.php_version
    }
  }

  app_settings = each.value.app_settings
  tags         = each.value.tags
}


# Windows App Service
resource "azurerm_windows_web_app" "windows" {
  for_each = {
    for key, app in var.app_services :
    key => app if lower(app.os_type) == "windows"
  }

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = each.value.location

  service_plan_id = data.azurerm_service_plan.plan[each.key].id

  https_only                    = each.value.https_only
  public_network_access_enabled = each.value.public_network_access_enabled

  site_config {
    always_on           = each.value.site_config.always_on
    minimum_tls_version = each.value.site_config.minimum_tls_version
    http2_enabled       = each.value.site_config.http2_enabled
  }

  app_settings = each.value.app_settings
  tags         = each.value.tags
}