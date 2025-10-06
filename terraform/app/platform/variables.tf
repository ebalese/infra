variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "myAppResourceGroup"
}

variable "location" {
  description = "Azure region where resources will be created"
  type        = string
  default     = "West Europe"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default = {
    environment = "Development"
    app_name    = "myapp"
  }
}

variable "name" {
  description = "Name used for platform resources (e.g., Key Vault)"
  type        = string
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
