output "server_id" {
  value = azurerm_postgresql_flexible_server.server.id
}

output "server_name" {
  value = azurerm_postgresql_flexible_server.server.name
}

output "fqdn" {
  value = azurerm_postgresql_flexible_server.server.fqdn
}

output "administrator_login" {
  value = azurerm_postgresql_flexible_server.server.administrator_login
}
