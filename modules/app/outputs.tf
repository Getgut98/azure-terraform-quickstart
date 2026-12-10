output "default_hostname" {
  value = azurerm_storage_account.app.primary_web_endpoint
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.this.id
}