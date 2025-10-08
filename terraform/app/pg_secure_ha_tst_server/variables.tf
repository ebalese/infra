variable "resource_group_name" {
  description = "Existing Resource Group name"
  type        = string
}

variable "virtual_network_name" {
  description = "Existing Virtual Network name"
  type        = string
}

variable "subnet_name" {
  description = "Existing delegated Subnet name"
  type        = string
}

variable "pg_server_name" {
  description = "PostgreSQL Flexible Server name (globally unique)"
  type        = string
}

variable "pg_admin_login" {
  description = "PostgreSQL admin login"
  type        = string
}

variable "server_version" {
  description = "PostgreSQL version"
  type        = string
  default     = "14"
}

variable "sku_name" {
  description = "SKU for the server (e.g., GP_Standard_D4s_v3)"
  type        = string
  default     = "GP_Standard_D4s_v3"
}

variable "storage_mb" {
  description = "Storage in MB (min 32768)"
  type        = number
  default     = 131072
}

variable "backup_retention_days" {
  description = "Backup retention in days (7-35)"
  type        = number
  default     = 35
}

variable "public_network_access_enabled" {
  description = "Allow public access (should be false when using delegated subnet)"
  type        = bool
  default     = false
}

variable "private_dns_zone_id" {
  description = "Optional Private DNS Zone ID to attach (e.g., privatelink.postgres.database.azure.com zone id)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}

variable "subscription_id" {
  description = "Azure Subscription ID (optional)"
  type        = string
  default     = null
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

# Key Vault integration to fetch admin password
variable "key_vault_name" {
  description = "Key Vault name containing the PostgreSQL admin password secret"
  type        = string
}

variable "pg_admin_secret_name" {
  description = "Secret name in Key Vault for the PostgreSQL admin password"
  type        = string
}

# High Availability settings
variable "ha_mode" {
  description = "High availability mode: ZoneRedundant or SameZone"
  type        = string
  default     = "ZoneRedundant"
}

variable "standby_availability_zone" {
  description = "Standby availability zone when using ZoneRedundant (e.g., '2'). Leave null to let Azure choose."
  type        = string
  default     = null
}

variable "availability_zone" {
  description = "Primary server availability zone (e.g., '1'). Leave null to let Azure choose."
  type        = string
  default     = null
}
