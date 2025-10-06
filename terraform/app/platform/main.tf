# Call the resource group module
module "resource_group" {
  source = "../../modules/rg"

  resource_group_name = var.resource_group_name
  location           = var.location
  tags               = var.tags
}
