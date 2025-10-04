# Load existing Resource Group (created by network app)
data "azurerm_resource_group" "rg" {
  name = "rg-${var.app_name}-${var.environment}-${var.sequence}"
}

# Create Log Analytics Workspace for Application Insights
resource "azurerm_log_analytics_workspace" "logs" {
  name                = "log-${var.app_name}-${var.environment}-${var.sequence}"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30

  tags = merge(var.tags, {
    environment = var.environment
    managed_by  = "terraform"
  })
}

# Create the Web App
module "webapp" {
  source = "../../modules/webapp"

  app_name            = var.app_name
  environment         = var.environment
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name

  app_service_plan_sku = var.app_service_plan_sku
  runtime_stack        = var.runtime_stack
  container_port       = var.container_port

  log_analytics_workspace_id = azurerm_log_analytics_workspace.logs.id

  app_settings = merge({
    "WEBSITES_PORT" = var.container_port
    "ENVIRONMENT"   = var.environment
  }, var.app_settings)

  tags = merge(var.tags, {
    environment = var.environment
    app_name    = var.app_name
  })
}

module "postgres" {
  source = "../../modules/postgres"

  name                = var.pg_server_name
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = var.location

  administrator_login    = var.pg_admin_login
  administrator_password = var.pg_admin_password

  server_version                = "14"
  sku_name                      = "B_Standard_B1ms"
  storage_mb                    = 32768
  backup_retention_days         = 7
  public_network_access_enabled = true

  # Explicitly no VNET integration (satisfy validators)
  delegated_subnet_id = null
  private_dns_zone_id = null

  databases = ["appdb"]
  tags      = merge(var.tags, { component = "postgres" })
}

# Output the web app URL
output "web_app_url" {
  description = "The URL of the web app"
  value       = "https://${module.webapp.web_app_default_hostname}"
}

output "web_app_name" {
  description = "The name of the web app"
  value       = module.webapp.web_app_name
}
