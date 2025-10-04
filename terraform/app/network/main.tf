# Network app: creates a VNet and one or more Subnets

# Resource Group
module "resource_group" {
  source = "../../modules/rg"

  resource_group_name = "rg-${var.app_name}-${var.environment}-${var.sequence}"
  location            = var.location
  tags = merge(var.tags, {
    environment = var.environment
    app_name    = var.app_name
  })
}

# Virtual Network
module "vnet" {
  source = "../../modules/vnet"

  name                = "vnet-${var.app_name}-${var.environment}-${var.sequence}"
  location            = var.location
  resource_group_name = module.resource_group.name

  address_space = var.address_space
  dns_servers   = var.dns_servers

  tags = merge(var.tags, {
    environment = var.environment
    app_name    = var.app_name
    managed_by  = "terraform"
  })
}

# Subnets (map of subnet definitions)
module "subnet" {
  source   = "../../modules/subnet"
  for_each = { for s in var.subnets : s.role => s }

  name                 = "snet-${var.app_name}-${var.environment}-${var.sequence}-${each.value.role}"
  resource_group_name  = module.resource_group.name
  virtual_network_name = module.vnet.name
  address_prefixes     = each.value.address_prefixes
  delegations          = try(each.value.delegations, [])
}
