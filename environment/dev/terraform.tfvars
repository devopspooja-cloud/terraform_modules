rgs = {
  rg1 = {
    name       = "rg-sleep"
    location   = "centralindia"
    managed_by = "terraform"
    tags = {
      environment = "dev"
    }
  }
    rg2 = {
    name       = "rg-dreams"
    location   = "centralindia"
    managed_by = "terraform"
    tags = {
      environment = "devops"
    }
  }
  
}

vnets = {
  vnet1 = {
    name                = "vnet-sleep"
    location            = "centralindia"
    resource_group_name = "rg-sleep"
    cidr       = ["10.0.0.0/16"]

    subnets = {
      subnet1 = {
        name           = "frontend-subnet"
        cidr           = ["10.0.1.0/24"]
        }
        subnet2 = {
        name           = "backend-subnet"
        cidr           = ["10.0.2.0/24"]
        }
    } 
  }
}