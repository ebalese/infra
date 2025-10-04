variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }

variable "address_space" {
  description = "List of address spaces for the VNet"
  type        = list(string)
}

variable "dns_servers" {
  description = "Optional list of DNS server IPs"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags to apply to the VNet"
  type        = map(string)
  default     = {}
}
