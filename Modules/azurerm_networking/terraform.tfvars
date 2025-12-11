vnets = {
  vnet1 = {
    name                = "vnet-hub"
    location            = "centralindia"
    resource_group_name = "rg-sleep"
    address_space       = ["10.0.0.0/16"]
    dns_servers         = ["8.8.8.8"]
    bgp_community       = "12076:20000"
    edge_zone           = ""
    flow_timeout_in_minutes = 10
    private_endpoint_vnet_policies = "Disabled"
    tags = { env = "dev" }

    ddos_protection_plan = [
      {
        id     = "/subscriptions/xxxx/resourceGroups/rg/providers/Microsoft.Network/ddosProtectionPlans/ddos1"
        enable = true
      }
    ]

    encryption = [
      {
        enforcement = "AllowUnencrypted"
      }
    ]

    ip_address_pool = []

    subnets = {
      subnet1 = {
        name                                      = "subnet-app"
        address_prefixes                          = ["10.0.1.0/24"]
        security_group                            = null
        default_outbound_access_enabled           = true
        private_endpoint_network_policies         = "Disabled"
        private_link_service_network_policies_enabled = true
        route_table_id                            = null
        service_endpoints                         = []
        service_endpoint_policy_ids               = []
        delegation = [
          {
            name = "delegation1"
            service_delegation = [
              {
                name    = "Microsoft.Web/serverFarms"
                actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
              }
            ]
          }
        ]
      }
    }
  }
}
