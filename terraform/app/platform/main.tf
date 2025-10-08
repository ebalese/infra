# Load existing Resource Group
data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

# Key Vault for platform
module "keyvault" {
  source = "../../modules/keyvault"

  name                = var.name
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = var.location

  sku_name                  = "standard"
  enable_rbac_authorization = true
  purge_protection_enabled  = true

  secrets = var.secrets

  tags = var.tags
}
