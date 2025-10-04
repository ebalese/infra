resource "azurerm_storage_account" "tfstate" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type
  min_tls_version          = "TLS1_2"
  allow_nested_items_to_be_public = false

  # Enable blob soft delete with 30 days retention
  blob_properties {
    delete_retention_policy {
      days = 30
    }
  }

  # Enable infrastructure encryption
  infrastructure_encryption_enabled = true

  # Enable network rules if provided
  dynamic "network_rules" {
    for_each = var.network_rules != null ? [1] : []
    content {
      default_action             = var.network_rules.default_action
      ip_rules                   = var.network_rules.ip_rules
      virtual_network_subnet_ids = var.network_rules.virtual_network_subnet_ids
      bypass                     = var.network_rules.bypass
    }
  }

  tags = merge(
    var.tags,
    {
      "tfstate" = "true"
      "purpose" = "terraform-state-storage"
    }
  )
}

# Create a container for storing the state file
resource "azurerm_storage_container" "tfstate" {
  name                  = var.container_name
  storage_account_name  = azurerm_storage_account.tfstate.name
  container_access_type = "private"
}
