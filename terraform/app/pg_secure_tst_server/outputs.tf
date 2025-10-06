output "pg_server_name" {
  description = "PostgreSQL server name"
  value       = azurerm_postgresql_flexible_server.server.name
}

output "pg_fqdn" {
  description = "PostgreSQL server FQDN"
  value       = azurerm_postgresql_flexible_server.server.fqdn
}
