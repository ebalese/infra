variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "virtual_network_name" { type = string }
variable "address_prefixes" { type = list(string) }

variable "delegations" {
  description = "Optional list of delegations (name, service, actions)"
  type = list(object({
    name    = string
    service = string
    actions = list(string)
  }))
  default = []
}
