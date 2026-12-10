output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "app_service_url" {
  value = module.app.default_hostname
}

output "log_analytics_workspace_id" {
  value = module.app.log_analytics_workspace_id
}