variable "virtual_networks" {
  description = "Map of Azure Virtual Networks"

  type = map(object({

    # Mandatory arguments
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)

    # Optional arguments
    dns_servers             = optional(list(string), [])
    bgp_community           = optional(string)
    edge_zone               = optional(string)
    flow_timeout_in_minutes = optional(number)

    tags = optional(map(string), {})

    # Optional timeouts
    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})

  }))
}
