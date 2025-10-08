variable "zone_name" {
  description = "Private DNS zone name, e.g., privatelink.postgres.database.azure.com"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group where the Private DNS zone will be created"
  type        = string
}

variable "virtual_network_id" {
  description = "VNet ID to link to this Private DNS zone"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
