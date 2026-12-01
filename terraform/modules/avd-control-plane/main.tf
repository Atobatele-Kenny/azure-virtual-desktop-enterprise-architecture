resource "azurerm_virtual_desktop_host_pool" "pooled" {
  name                     = "${var.name_prefix}-hp"
  location                 = var.location
  resource_group_name      = var.resource_group_name
  type                     = "Pooled"
  load_balancer_type       = "BreadthFirst"
  maximum_sessions_allowed = var.max_session_limit
  preferred_app_group_type = "Desktop"
  friendly_name            = "Reference pooled workspace"
  validate_environment     = true
  tags                     = var.tags
}
resource "azurerm_virtual_desktop_application_group" "desktop" {
  name                = "${var.name_prefix}-dag"
  location            = var.location
  resource_group_name = var.resource_group_name
  type                = "Desktop"
  host_pool_id        = azurerm_virtual_desktop_host_pool.pooled.id
  friendly_name       = "Reference desktop"
  tags                = var.tags
}
resource "azurerm_virtual_desktop_workspace" "this" {
  name                = "${var.name_prefix}-ws"
  location            = var.location
  resource_group_name = var.resource_group_name
  friendly_name       = "Engineering reference workspace"
  tags                = var.tags
}
resource "azurerm_virtual_desktop_workspace_application_group_association" "desktop" {
  workspace_id         = azurerm_virtual_desktop_workspace.this.id
  application_group_id = azurerm_virtual_desktop_application_group.desktop.id
}
