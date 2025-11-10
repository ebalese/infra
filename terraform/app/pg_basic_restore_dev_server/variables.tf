variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

variable "pg_server_name" {
  description = "Name for the restored PostgreSQL Flexible Server (must be globally unique)"
  type        = string
}

variable "server_version" {
  description = "PostgreSQL version (may be ignored during restore)"
  type        = string
  default     = "14"
}

variable "sku_name" {
  description = "SKU for the server (e.g., B_Standard_B1ms)"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "storage_mb" {
  description = "Storage in MB (min 32768)"
  type        = number
  default     = 32768
}

variable "backup_retention_days" {
  description = "Backup retention in days (7-35)"
  type        = number
  default     = 7
}

variable "public_network_access_enabled" {
  description = "Allow public access"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}

# Restore inputs
variable "source_server_id" {
  description = "Resource ID of the source PostgreSQL Flexible Server to restore from"
  type        = string
}

variable "point_in_time_restore_time_in_utc" {
  description = "Restore time in UTC (RFC3339, e.g., 2025-10-08T06:00:00Z)"
  type        = string
}
