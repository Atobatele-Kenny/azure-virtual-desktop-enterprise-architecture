# Optional baseline VMs only: this module does NOT enrol VMs into AVD.
# A supported join, access assignment and AVD agent registration workflow must
# be separately implemented and validated against current Microsoft guidance.
resource "azurerm_network_interface" "session" {
  count               = var.host_count
  name                = format("%s-nic-%02d", var.name_prefix, count.index + 1)
  location            = var.location
  resource_group_name = var.resource_group_name
  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
  tags = var.tags
}
resource "azurerm_windows_virtual_machine" "session" {
  count                 = var.host_count
  name                  = format("avdref%02d", count.index + 1)
  computer_name         = format("avdref%02d", count.index + 1)
  location              = var.location
  resource_group_name   = var.resource_group_name
  size                  = var.vm_size
  admin_username        = var.local_admin_username
  admin_password        = var.local_admin_password
  network_interface_ids = [azurerm_network_interface.session[count.index].id]
  provision_vm_agent    = true
  identity { type = "SystemAssigned" }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }
  source_image_reference {
    publisher = "MicrosoftWindowsDesktop"
    offer     = "windows-11"
    sku       = "win11-23h2-avd"
    version   = "latest"
  }
  tags = var.tags
}
# Entra join and AVD agent registration intentionally excluded until verified.
