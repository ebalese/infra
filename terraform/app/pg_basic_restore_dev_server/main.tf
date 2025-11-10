# Create Resource Group for the restored server
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# Point-in-Time Restore (PITR) of a PostgreSQL Flexible Server
resource "azurerm_postgresql_flexible_server" "restore" {
  name                = var.pg_server_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location

  # Create from backup
  create_mode                          = "PointInTimeRestore"
  source_server_id                     = var.source_server_id
  point_in_time_restore_time_in_utc    = var.point_in_time_restore_time_in_utc

  # Basic shape (some properties may be inherited by Azure during restore)
  version                       = var.server_version
  sku_name                      = var.sku_name
  storage_mb                    = var.storage_mb
  backup_retention_days         = var.backup_retention_days
  public_network_access_enabled = var.public_network_access_enabled

  tags = var.tags
}
