# Azure Web App Module

This Terraform module creates an Azure Web App with the following resources:
- App Service Plan
- Linux Web App with Docker container support
- Application Insights integration
- Diagnostic settings for monitoring

## Usage

```hcl
module "webapp" {
  source = "../../modules/webapp"

  app_name      = "myapp"
  environment   = "dev"
  location      = "West Europe"
  resource_group_name = azurerm_resource_group.example.name
  
  app_service_plan_sku = "B1"
  docker_image         = "myregistry.azurecr.io/myapp"
  docker_image_tag     = "latest"
  container_port       = "8080"
  
  log_analytics_workspace_id = azurerm_log_analytics_workspace.example.id
  
  app_settings = {
    "WEBSITES_PORT"     = "8080"
    "DATABASE_URL"      = "postgresql://user:pass@db:5432/mydb"
    "APP_ENV"           = "production"
  }
  
  tags = {
    environment = "dev"
    team        = "devops"
  }
}
```

## Requirements

- Terraform >= 1.0.0
- Azure Provider >= 3.0.0

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| app_name | The name of the web application | `string` | n/a | yes |
| environment | The environment (e.g., dev, tst, prd) | `string` | n/a | yes |
| location | The Azure region where resources will be created | `string` | n/a | yes |
| resource_group_name | The name of the resource group | `string` | n/a | yes |
| app_service_plan_sku | The SKU of the App Service Plan | `string` | `"B1"` | no |
| docker_image | The Docker image to deploy | `string` | `"mcr.microsoft.com/azuredocs/containerapps-helloworld"` | no |
| docker_image_tag | The tag of the Docker image to deploy | `string` | `"latest"` | no |
| container_port | The port that the container exposes | `string` | `"80"` | no |
| app_settings | A map of key-value pairs for App Settings | `map(string)` | `{}` | no |
| log_analytics_workspace_id | The ID of the Log Analytics Workspace to send diagnostics to | `string` | n/a | yes |
| tags | A map of tags to apply to all resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| web_app_name | The name of the web app |
| web_app_default_hostname | The default hostname of the web app |
| web_app_id | The ID of the web app |
| app_insights_instrumentation_key | The Instrumentation Key for Application Insights |
| app_insights_connection_string | The Connection String for Application Insights |
| app_service_plan_id | The ID of the App Service Plan |
| web_app_identity | The identity block of the web app |
