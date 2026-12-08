resource "azurerm_public_ip" "pip_aka" {
  name                = var.pip_name
  resource_group_name = var.rg_name
  location            = var.rg_location
  allocation_method   = "Static"
}

resource "azurerm_lb" "lb_aka" {
  name                = var.lb_name
  location            = var.rg_location
  resource_group_name = var.rg_name

  frontend_ip_configuration {
    name                 = var.f_ip_name
    public_ip_address_id = azurerm_public_ip.pip_aka.id
  }
}

resource "azurerm_lb_backend_address_pool" "lb_pool_aka" {
  loadbalancer_id = azurerm_lb.lb_aka.id
  name            = "BackEndAddressPool"
}

resource "azurerm_lb_probe" "lb_probe_aka" {
  loadbalancer_id = azurerm_lb.lb_aka.id
  name            = "http-running-probe"
  port            = 80
}

resource "azurerm_lb_rule" "lb_rule_aka" {
  loadbalancer_id                = azurerm_lb.lb_aka.id
  name                           = "HTTPRule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = var.f_ip_name
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.lb_pool_aka.id]
  probe_id                       = azurerm_lb_probe.lb_probe_aka.id
}

