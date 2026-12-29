resource "azurerm_virtual_network" "vnet" {

  for_each = var.virtual_networks

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  address_space       = each.value.address_space

  dns_servers             = each.value.dns_servers
  bgp_community           = each.value.bgp_community
  flow_timeout_in_minutes = each.value.flow_timeout_in_minutes

  tags = each.value.tags

  lifecycle {
    precondition {
      condition = length(each.value.address_space) > 0
      error_message = "At least one address space must be provided."
    }
  }
}
