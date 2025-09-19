resource "azurerm_service_plan" "app_service_plan" {
  name                = "asp-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = var.app_service_plan_sku
  
  tags = merge(var.tags, {
    environment = var.environment
    managed_by  = "terraform"
  })
}

resource "azurerm_linux_web_app" "web_app" {
  name                = "app-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.app_service_plan.id
  https_only          = true

  site_config {
    always_on        = true
    ftps_state       = "Disabled"
    app_command_line = ""

    # Set runtime stack based on provided values
    dynamic "application_stack" {
      for_each = var.runtime_stack.dotnet_version != null ? [1] : []
      content {
        dotnet_version = var.runtime_stack.dotnet_version
      }
    }

    dynamic "application_stack" {
      for_each = var.runtime_stack.node_version != null ? [1] : []
      content {
        node_version = var.runtime_stack.node_version
      }
    }

    dynamic "application_stack" {
      for_each = (var.runtime_stack.java_version != null || var.runtime_stack.java_server != null) ? [1] : []
      content {
        java_version    = var.runtime_stack.java_version
        java_server     = var.runtime_stack.java_server
        java_server_version = var.runtime_stack.java_server_version
      }
    }

    dynamic "application_stack" {
      for_each = var.runtime_stack.python_version != null ? [1] : []
      content {
        python_version = var.runtime_stack.python_version
      }
    }

    ip_restriction {
      action     = "Allow"
      priority   = 100
      name       = "AllowAll"
      ip_address = "0.0.0.0/0"
    }
  }

  app_settings = merge({
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "false"
    DOCKER_ENABLE_CI                    = "true"
    WEBSITES_PORT                       = var.container_port
  }, var.app_settings)

  identity {
    type = "SystemAssigned"
  }

  tags = merge(var.tags, {
    environment = var.environment
    managed_by  = "terraform"
  })
}

# Application Insights integration
resource "azurerm_application_insights" "app_insights" {
  name                = "appi-${var.app_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  workspace_id        = var.log_analytics_workspace_id
  
  tags = merge(var.tags, {
    environment = var.environment
    managed_by  = "terraform"
  })
}

# Diagnostic settings for the web app
resource "azurerm_monitor_diagnostic_setting" "web_app_diag" {
  name                       = "diag-${azurerm_linux_web_app.web_app.name}"
  target_resource_id         = azurerm_linux_web_app.web_app.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "AppServiceHTTPLogs"
  }

  enabled_log {
    category = "AppServiceConsoleLogs"
  }

  enabled_log {
    category = "AppServiceAppLogs"
  }

  enabled_log {
    category = "AppServiceAuditLogs"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}
