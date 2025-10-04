resource "azurerm_postgresql_flexible_server" "server" {
  name                   = var.name
  resource_group_name    = var.resource_group_name
  location               = var.location

  administrator_login    = var.administrator_login
  administrator_password = var.administrator_password

  version  = var.server_version
  sku_name = var.sku_name

  storage_mb = var.storage_mb

  backup_retention_days = var.backup_retention_days

  public_network_access_enabled = var.public_network_access_enabled

  delegated_subnet_id = var.delegated_subnet_id
  private_dns_zone_id = var.private_dns_zone_id

  tags = var.tags
}

resource "azurerm_postgresql_flexible_server_database" "db" {
  for_each = toset(var.databases)

  name      = each.value
  server_id = azurerm_postgresql_flexible_server.server.id
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "rule" {
  for_each = { for fr in var.firewall_rules : fr.name => fr }

  name      = each.value.name
  server_id = azurerm_postgresql_flexible_server.server.id
  start_ip_address = each.value.start_ip
  end_ip_address   = each.value.end_ip
}
