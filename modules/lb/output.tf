output "lb_id" {
  value = azurerm_lb.lb_aka.id
}

output "public_ip" {
  value = azurerm_public_ip.pip_aka.ip_address
}

output "backend_pool_id" {
  value = azurerm_lb_backend_address_pool.lb_pool_aka.id
}

