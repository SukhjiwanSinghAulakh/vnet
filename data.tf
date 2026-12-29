data "azurerm_resource_group" "rg" {
  for_each = var.virtual_networks

  name = "${lower(var.environment)}-rg-${each.value.resource_group_name}"
}
