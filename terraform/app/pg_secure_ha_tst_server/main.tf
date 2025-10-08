# Load existing network objects

data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

data "azurerm_virtual_network" "vnet" {
  name                = var.virtual_network_name
  resource_group_name = data.azurerm_resource_group.rg.name
}

data "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = data.azurerm_resource_group.rg.name
}

# Key Vault lookup and secret retrieval
data "azurerm_key_vault" "kv" {
  name                = var.key_vault_name
  resource_group_name = data.azurerm_resource_group.rg.name
}

data "azurerm_key_vault_secret" "pg_admin" {
  name         = var.pg_admin_secret_name
  key_vault_id = data.azurerm_key_vault.kv.id
}

# Secure HA PostgreSQL Flexible Server in delegated subnet
resource "azurerm_postgresql_flexible_server" "server" {
  name                = var.pg_server_name
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location

  administrator_login    = var.pg_admin_login
  administrator_password = data.azurerm_key_vault_secret.pg_admin.value

  version                       = var.server_version
  sku_name                      = var.sku_name
  storage_mb                    = var.storage_mb
  backup_retention_days         = var.backup_retention_days
  public_network_access_enabled = var.public_network_access_enabled

  # Networking
  delegated_subnet_id = data.azurerm_subnet.subnet.id
  private_dns_zone_id = var.private_dns_zone_id

  # Availability zone for primary (optional)
  zone = var.availability_zone

  # High availability configuration
  high_availability {
    mode                      = var.ha_mode
    standby_availability_zone = var.standby_availability_zone
  }

  tags = var.tags
}

resource "azurerm_postgresql_flexible_server_database" "db" {
  name      = "appdb"
  server_id = azurerm_postgresql_flexible_server.server.id
}
