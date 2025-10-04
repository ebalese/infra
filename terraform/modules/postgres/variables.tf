variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "administrator_login" {
  type = string
}

variable "administrator_password" {
  type      = string
  sensitive = true
}

variable "server_version" {
  type    = string
  default = "14"
}

# Examples: B_Standard_B1ms, GP_Standard_D2s_v3, MO_Standard_E2ds_v4 (use azurerm docs for valid values)
variable "sku_name" {
  type    = string
  default = "B_Standard_B1ms"
}

variable "storage_mb" {
  type    = number
  default = 32768
}

variable "backup_retention_days" {
  type    = number
  default = 7
}

variable "public_network_access_enabled" {
  type    = bool
  default = false
}

# Networking (optional). If provided, server will be placed in this delegated subnet
variable "delegated_subnet_id" {
  type    = string
  default = null
}

variable "private_dns_zone_id" {
  type    = string
  default = null
}

variable "databases" {
  type    = list(string)
  default = []
}

# Optional firewall rules (only used if public access enabled)
variable "firewall_rules" {
  description = "List of firewall rules: name, start_ip, end_ip"
  type = list(object({
    name     = string
    start_ip = string
    end_ip   = string
  }))
  default = []
}

variable "tags" {
  type    = map(string)
  default = {}
}
