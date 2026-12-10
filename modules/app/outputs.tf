output "default_hostname" {
  value = "https://${azurerm_linux_web_app.this.default_hostname}"
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.this.id
}