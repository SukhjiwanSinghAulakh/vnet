
output "vnet_ids" {
  description = "Virtual Network IDs"

  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.id
  }
}

output "vnet_names" {
  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.name
  }
}

output "vnet_address_spaces" {
  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.address_space
  }
}
