output "host_pool_id" { value = module.avd_control_plane.host_pool_id }
output "workspace_id" { value = module.avd_control_plane.workspace_id }
output "desktop_app_group_id" { value = module.avd_control_plane.desktop_app_group_id }
output "session_host_subnet_id" { value = module.network.subnet_id }
output "log_analytics_workspace_id" { value = azurerm_log_analytics_workspace.this.id }
output "session_host_ids" { value = var.enable_session_hosts ? module.session_hosts[0].vm_ids : [] }
