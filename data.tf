data "azurerm_service_plan" "plan" {
  for_each = var.app_services

  name                = each.value.app_service_plan_name
  resource_group_name = each.value.resource_group_name
}
# Get existing Resource Groups
data "azurerm_resource_group" "rg" {
  for_each = var.app_services

  name = each.value.resource_group_name
}