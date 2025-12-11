public_ips = {
    pip1 = {
      name                = "myPublicIP"
      resource_group_name = "rg-sleep"
      location            = "centralindia"
      allocation_method   = "Static"
      sku                 = "Standard"
      sku_tier            = "Regional"
      ip_version          = "IPv4"
      tags = {
        env = "dev"
        owner = "teamA"
      }
    }

    pip2 = {
      name                = "myDynamicPIP"
      resource_group_name = "rg-sleep"
      location            = "centralindia"
      allocation_method   = "Dynamic"
      sku                 = "Basic"
      tags = {
        env = "test"
      }
    }
  }

