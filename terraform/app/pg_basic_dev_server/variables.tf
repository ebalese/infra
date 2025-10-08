variable "resource_group_name" {
  description = "Target Resource Group"
  type        = string
  default     = "rg-lbsite-dev-001"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

variable "pg_server_name" {
  description = "PostgreSQL Flexible Server name (globally unique)"
  type        = string
}

variable "pg_admin_login" {
  description = "PostgreSQL admin login"
  type        = string
  default     = "pgadmin"
}

variable "pg_admin_password" {
  description = "PostgreSQL admin password"
  type        = string
  sensitive   = true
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
  default = {
    environment = "dev"
    managed_by  = "terraform"
  }
}

variable "subscription_id" {
  description = "Azure Subscription ID (optional)"
  type        = string
  default     = null
}
