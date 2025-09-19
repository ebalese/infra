# Create Resource Group
module "resource_group" {
  source = "../../modules/rg"

  resource_group_name = "rg-${var.app_name}-${var.environment}"
  location           = var.location
  tags               = merge(var.tags, {
    environment = var.environment
    app_name    = var.app_name
  })
}

# Create Log Analytics Workspace for Application Insights
resource "azurerm_log_analytics_workspace" "logs" {
  name                = "log-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = module.resource_group.name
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

  app_name      = var.app_name
  environment   = var.environment
  location      = var.location
  resource_group_name = module.resource_group.name
  
  app_service_plan_sku = var.app_service_plan_sku
  runtime_stack       = var.runtime_stack
  container_port      = var.container_port
  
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

# Output the web app URL
output "web_app_url" {
  description = "The URL of the web app"
  value       = "https://${module.webapp.web_app_default_hostname}"
}

output "web_app_name" {
  description = "The name of the web app"
  value       = module.webapp.web_app_name
}
