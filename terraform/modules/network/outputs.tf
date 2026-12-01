output "subnet_id" { value = azurerm_subnet.session_hosts.id }
output "vnet_id" { value = azurerm_virtual_network.this.id }
output "nsg_id" { value = azurerm_network_security_group.session_hosts.id }
