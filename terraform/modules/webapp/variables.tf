variable "app_name" {
  description = "The name of the web application"
  type        = string
}

variable "environment" {
  description = "The environment (e.g., dev, tst, prd)"
  type        = string
}

variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "app_service_plan_sku" {
  description = "The SKU of the App Service Plan"
  type        = string
  default     = "B1"
}

variable "runtime_stack" {
  description = "The runtime stack configuration"
  type = object({
    dotnet_version  = optional(string)
    java_version    = optional(string)
    node_version    = optional(string)
    php_version     = optional(string)
    python_version  = optional(string)
    java_server     = optional(string)
    java_server_version = optional(string)
    docker_image    = optional(string)
    docker_image_tag = optional(string)
  })
  default = {
    node_version = "18-lts"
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

variable "log_analytics_workspace_id" {
  description = "The ID of the Log Analytics Workspace to send diagnostics to"
  type        = string
}

variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}
