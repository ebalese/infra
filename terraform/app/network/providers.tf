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
  # If left empty in tfvars, Azure CLI/default will be used
  subscription_id = var.subscription_id != "" ? var.subscription_id : null
}
