resource "azurerm_private_dns_zone" "pdz" {
  name                = var.zone_name
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# Link the zone to a single VNet
resource "azurerm_private_dns_zone_virtual_network_link" "link" {
  name                  = "${replace(var.zone_name, ".", "-")}-link"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.pdz.name
  virtual_network_id    = var.virtual_network_id
  registration_enabled  = false
  tags                  = var.tags
}
