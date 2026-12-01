resource "azurerm_resource_group" "this" {
  name     = "rg-${var.name_prefix}"
  location = var.location
  tags     = var.tags
}
resource "azurerm_log_analytics_workspace" "this" {
  name                = "${replace(var.name_prefix, "-", "")}-law"
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  tags                = var.tags
}
module "network" {
  source              = "../../modules/network"
  name_prefix         = var.name_prefix
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  vnet_cidr           = var.vnet_cidr
  subnet_cidr         = var.subnet_cidr
  tags                = var.tags
}
module "avd_control_plane" {
  source              = "../../modules/avd-control-plane"
  name_prefix         = var.name_prefix
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  max_session_limit   = var.max_session_limit
  tags                = var.tags
}
# Optional: see docs/identity-and-access.md. Never commit tfvars with secrets.
module "session_hosts" {
  count                        = var.enable_session_hosts ? 1 : 0
  source                       = "../../modules/session-hosts"
  name_prefix                  = var.name_prefix
  location                     = var.location
  resource_group_name          = azurerm_resource_group.this.name
  subnet_id                    = module.network.subnet_id
  host_pool_id                 = module.avd_control_plane.host_pool_id
  host_count                   = var.host_count
  vm_size                      = var.vm_size
  local_admin_username         = var.local_admin_username
  local_admin_password         = var.local_admin_password
  host_pool_registration_token = var.host_pool_registration_token
  tags                         = var.tags
}
