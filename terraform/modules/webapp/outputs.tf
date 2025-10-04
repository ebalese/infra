output "web_app_name" {
  description = "The name of the web app"
  value       = azurerm_linux_web_app.web_app.name
}

output "web_app_default_hostname" {
  description = "The default hostname of the web app"
  value       = azurerm_linux_web_app.web_app.default_hostname
}

output "web_app_id" {
  description = "The ID of the web app"
  value       = azurerm_linux_web_app.web_app.id
}

output "app_insights_instrumentation_key" {
  description = "The Instrumentation Key for Application Insights"
  value       = azurerm_application_insights.app_insights.instrumentation_key
  sensitive   = true
}

output "app_insights_connection_string" {
  description = "The Connection String for Application Insights"
  value       = azurerm_application_insights.app_insights.connection_string
  sensitive   = true
}

output "app_service_plan_id" {
  description = "The ID of the App Service Plan"
  value       = azurerm_service_plan.app_service_plan.id
}

output "web_app_identity" {
  description = "The identity block of the web app"
  value       = azurerm_linux_web_app.web_app.identity
}
