resource "azurerm_virtual_network" "vnet" {
  for_each = var.virtual_networks

  name                = "${lower(var.environment)}-vnet-${each.value.name}"
  resource_group_name =  data.azurerm_resource_group.rg[each.key].name
  location            =  data.azurerm_resource_group.rg[each.key].location
  address_space       = each.value.address_space

  dns_servers             = each.value.dns_servers
  bgp_community           = each.value.bgp_community
  edge_zone               = each.value.edge_zone
  flow_timeout_in_minutes = each.value.flow_timeout_in_minutes

  tags = merge(
    each.value.tags,
    {
      Environment = upper(var.environment)
    }
  )

  timeouts {
    create = each.value.timeouts.create
    read   = each.value.timeouts.read
    update = each.value.timeouts.update
    delete = each.value.timeouts.delete
  }
}
