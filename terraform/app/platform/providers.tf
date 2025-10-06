# Configure the Azure provider
provider "azurerm" {
  features {}
  
  # Use subscription ID from variables
  subscription_id = var.subscription_id
  
  # This will use the credentials from Azure CLI
  use_cli = true
}
