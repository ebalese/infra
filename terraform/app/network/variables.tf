variable "subscription_id" {
  description = "Azure Subscription ID (optional if provider is configured elsewhere)"
  type        = string
  default     = ""
}

variable "app_name" { type = string }
variable "environment" { type = string }
variable "location" { type = string }

variable "sequence" {
  description = "Sequence suffix for naming, e.g., 001"
  type        = string
  default     = "001"
}

variable "address_space" {
  description = "VNet address space"
  type        = list(string)
}

variable "dns_servers" {
  description = "Optional DNS servers for the VNet"
  type        = list(string)
}

variable "subnets" {
  description = "List of subnets to create (role-based naming)"
  type = list(object({
    role             = string  # e.g., "app", "db", "gw"
    address_prefixes = list(string)
    delegations = optional(list(object({
      name    = string
      service = string
      actions = list(string)
    })), [])
  }))
  default = []
}

variable "tags" {
  type        = map(string)
  default     = {}
}
