output "zone_id" {
  description = "Private DNS Zone ID"
  value       = azurerm_private_dns_zone.pdz.id
}

output "zone_name" {
  description = "Private DNS Zone name"
  value       = azurerm_private_dns_zone.pdz.name
}
