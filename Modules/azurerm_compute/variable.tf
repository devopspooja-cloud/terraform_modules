variable "network_interface" {
  type = map(object({
    nic_name            = string
    location            = string
    resource_group_name = string
  }))
}