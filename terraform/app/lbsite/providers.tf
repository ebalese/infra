terraform {
  required_version = ">= 1.3.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
  # Optional: use provided subscription_id, else fall back to CLI/default context
  subscription_id = var.subscription_id != "" ? var.subscription_id : null
}
