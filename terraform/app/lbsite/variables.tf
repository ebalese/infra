variable "app_name" {
  description = "The name of the web application"
  type        = string
  default     = "lbsite"
}

variable "environment" {
  description = "The environment (e.g., dev, tst, prd)"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
  default     = "West Europe"
}

variable "sequence" {
  description = "Sequence suffix for naming, e.g., 001"
  type        = string
  default     = "001"
}

variable "app_service_plan_sku" {
  description = "The SKU of the App Service Plan"
  type        = string
  default     = "B1"
}

variable "runtime_stack" {
  description = "The runtime stack configuration"
  type = object({
    dotnet_version      = optional(string)
    java_version        = optional(string)
    node_version        = optional(string)
    php_version         = optional(string)
    python_version      = optional(string)
    java_server         = optional(string)
    java_server_version = optional(string)
    docker_image        = optional(string)
    docker_image_tag    = optional(string)
  })
  default = {
    node_version = "18-lts" # Default to Node.js 18 LTS
  }
}

variable "container_port" {
  description = "The port that the application listens on"
  type        = string
  default     = "80"
}

variable "app_settings" {
  description = "A map of key-value pairs for App Settings"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default = {
    environment = "dev"
    managed_by  = "terraform"
  }
}

# Azure Subscription ID used by the provider (optional when using Azure CLI default subscription)
variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "pg_admin_login" {
  description = "PostgreSQL admin login"
  type        = string
}

variable "pg_admin_password" {
  description = "PostgreSQL admin password"
  type        = string
  sensitive   = true
}

# Explicit Postgres server name (e.g., pg-lwebsite-tst-002)
variable "pg_server_name" {
  description = "Name of the PostgreSQL Flexible Server"
  type        = string
}
