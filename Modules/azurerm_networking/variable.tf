variable "vnets" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = list(string)
    bgp_community       = string
    edge_zone           = string
    flow_timeout_in_minutes = number
    private_endpoint_vnet_policies = string
    tags = map(string)

    ddos_protection_plan = list(object({
      id     = string
      enable = bool
    }))

    encryption = list(object({
      enforcement = string
    }))

    ip_address_pool = list(object({
      id                     = string
      number_of_ip_addresses = string
    }))

    subnets = map(object({
      name                                      = string
      address_prefixes                          = list(string)
      security_group                            = string
      default_outbound_access_enabled           = bool
      private_endpoint_network_policies         = string
      private_link_service_network_policies_enabled = bool
      route_table_id                            = string
      service_endpoints                         = list(string)
      service_endpoint_policy_ids               = list(string)

      delegation = list(object({
        name = string
        service_delegation = list(object({
          name    = string
          actions = list(string)
        }))
      }))
    }))
  }))
}
 