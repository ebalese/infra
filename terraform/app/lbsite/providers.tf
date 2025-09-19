terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.44"
    }
  }
}

provider "azurerm" {
  features {}
  
  # Use subscription ID from variables (optional when using Azure CLI default subscription)
  subscription_id = var.subscription_id

  # Authenticate using Azure CLI logged-in context
  use_cli = true
}
