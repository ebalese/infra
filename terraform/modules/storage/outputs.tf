output "storage_account_name" {
  description = "The name of the storage account"
  value       = azurerm_storage_account.tfstate.name
}

output "storage_account_id" {
  description = "The ID of the storage account"
  value       = azurerm_storage_account.tfstate.id
}

output "primary_access_key" {
  description = "The primary access key for the storage account"
  value       = azurerm_storage_account.tfstate.primary_access_key
  sensitive   = true
}

output "secondary_access_key" {
  description = "The secondary access key for the storage account"
  value       = azurerm_storage_account.tfstate.secondary_access_key
  sensitive   = true
}

output "container_name" {
  description = "The name of the container created for storing the state file"
  value       = azurerm_storage_container.tfstate.name
}

output "container_id" {
  description = "The ID of the container created for storing the state file"
  value       = azurerm_storage_container.tfstate.id
}
