resource "azurerm_public_ip" "lb_pip" {
  name                = "${var.prefix}-lb-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = local.common_tags
}

resource "azurerm_lb" "lb" {
  name                = "${var.prefix}-lb"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "lb-frontend"
    public_ip_address_id = azurerm_public_ip.lb_pip.id
  }

  tags = local.common_tags
}

resource "azurerm_lb_backend_address_pool" "backend_pool" {
  name            = "lb-backend"
  loadbalancer_id = azurerm_lb.lb.id
}

resource "azurerm_network_interface_backend_address_pool_association" "linux_lb_assoc" {
  count                   = length(var.linux_nic_ids)
  network_interface_id    = var.linux_nic_ids[count.index]
  ip_configuration_name   = "${var.prefix}-u-vm${count.index + 1}-ipconfig"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pool.id
}

