resource "azurerm_virtual_network" "this" {
  name                = "${var.name_prefix}-vnet"
  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = [var.vnet_cidr]
  tags                = var.tags
}
resource "azurerm_subnet" "session_hosts" {
  name                 = "snet-avd-session-hosts"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.subnet_cidr]
}
resource "azurerm_network_security_group" "session_hosts" {
  name                = "${var.name_prefix}-sessionhosts-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
  # Intentionally no internet-facing inbound RDP/SSH rules.
  # Defaults deny unsolicited inbound traffic; review outbound reachability
  # for AVD service endpoints, Azure AD/Entra, DNS, management and application dependencies.
}
resource "azurerm_subnet_network_security_group_association" "this" {
  subnet_id                 = azurerm_subnet.session_hosts.id
  network_security_group_id = azurerm_network_security_group.session_hosts.id
}
