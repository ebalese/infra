variable "name" {
  description = "Key Vault name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "sku_name" {
  description = "Key Vault SKU name (standard or premium)"
  type        = string
  default     = "standard"
}

variable "enable_rbac_authorization" {
  description = "Use RBAC for data plane (true) or access policies (false)"
  type        = bool
  default     = true
}

variable "purge_protection_enabled" {
  description = "Enable purge protection"
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "Soft delete retention days (7-90)"
  type        = number
  default     = 7
}

variable "access_policies" {
  description = "List of access policies when RBAC is disabled"
  type = list(object({
    object_id           = string
    secret_permissions  = optional(list(string), ["Get", "List"])
  }))
  default = []
}

variable "secrets" {
  description = "List of secrets to create in the Key Vault"
  type = list(object({
    name         = string
    value        = string
    content_type = optional(string)
    tags         = optional(map(string))
  }))
  default = []
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
