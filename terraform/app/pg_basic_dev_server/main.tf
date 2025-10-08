# Create Resource Group
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# Basic PostgreSQL Flexible Server
resource "azurerm_postgresql_flexible_server" "server" {
  name                = var.pg_server_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location

  administrator_login    = var.pg_admin_login
  administrator_password = var.pg_admin_password

  version                       = "14"
  sku_name                      = var.sku_name
  storage_mb                    = var.storage_mb
  backup_retention_days         = var.backup_retention_days
  public_network_access_enabled = var.public_network_access_enabled

  tags = var.tags
}

# Example database (optional, small showcase)
resource "azurerm_postgresql_flexible_server_database" "db" {
  name      = "devdb"
  server_id = azurerm_postgresql_flexible_server.server.id
}
