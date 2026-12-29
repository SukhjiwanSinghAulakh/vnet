output "vnet_ids" {
  description = "IDs of created Virtual Networks"
  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.id
  }
}

output "vnet_names" {
  description = "Names of created Virtual Networks"
  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.name
  }
}
