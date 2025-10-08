resource "azurerm_key_vault" "kv" {
  name                        = var.name
  location                    = var.location
  resource_group_name         = var.resource_group_name
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  sku_name                    = var.sku_name
  purge_protection_enabled    = var.purge_protection_enabled
  soft_delete_retention_days  = var.soft_delete_retention_days
  enable_rbac_authorization   = var.enable_rbac_authorization

  tags = var.tags
}

# Current tenant lookup (required for tenant_id)
data "azurerm_client_config" "current" {}

# Optional secrets creation
resource "azurerm_key_vault_secret" "this" {
  for_each     = { for s in var.secrets : s.name => s }
  name         = each.value.name
  value        = each.value.value
  key_vault_id = azurerm_key_vault.kv.id

  content_type = lookup(each.value, "content_type", null)
  tags         = lookup(each.value, "tags", var.tags)
}
