// Notice - This code shows implementation only not deployable template

resource "azurerm_resource_group" "rg" {
    name = "Test-RG"
    location = "eastus"
  
}

resource "azurerm_public_ip" "pip" {
    name = "pip"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
    allocation_method = "Static"
    sku = "Standard"
  
}

resource "azurerm_lb" "lb" {
  name = "load-balancer-india"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  sku = "Standard"

  frontend_ip_configuration {
    name = "lb-frontend"
    public_ip_address_id = azurerm_public_ip.pip.id
  }

}

resource "azurerm_lb_backend_address_pool" "backend-pool" {
    name = "Backend-pool"
    loadbalancer_id = azurerm_lb.lb.id
  
}

resource "azurerm_lb_probe" "probe" {
    loadbalancer_id = azurerm_lb.lb.id
    name = "tcp-probe"
    port = 80
    protocol = "Tcp"
}

resource "azurerm_lb_rule" "rules" {
    name = "Loadbalaced-rule"
    loadbalancer_id = azurerm_lb.lb.id 
    protocol = "Tcp"
    frontend_port = 80
    backend_port = 80
    frontend_ip_configuration_name = "lb-frontend"
    probe_id = azurerm_lb_probe.probe.id
    backend_address_pool_ids = [azurerm_lb_backend_address_pool.backend-pool.id]  
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_assoc" {
  network_interface_id    = azurerm_network_interface.vm_nic.id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.lb_pool.id
}

// LB NAT RULE
resource "azurerm_lb_nat_rule" "nat-rule" {
    name = "lb-nat-rule"
    resource_group_name = azurerm_resource_group.rg.name
    loadbalancer_id = azurerm_lb.lb.id 
    protocol = "Tcp"
    frontend_port = 3322
    backend_port = 22
    frontend_ip_configuration_name = "lb-frontend"
}

resource "azurerm_network_interface_nat_rule_association" "nat-assoc" {
    network_interface_id = azurerm_network_interface.vm_nic.id
    ip_configuration_name = "internal-rule"
    nat_rule_id = azurerm_lb_nat_rule.nat-rule.id
}

// After connection do this
// CMD - ssh -i my-private-key.pem -p 2222 azureuser@<LB_PUBLIC_IP>