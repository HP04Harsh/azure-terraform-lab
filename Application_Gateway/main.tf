resource "azurerm_resource_group" "rg" {
    name = "RG-1"
    location = "eastus"  
}

resource "azurerm_virtual_network" "vnet" {
    name  = "vnet1"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
    address_space = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "ag_subnet" {
  name                 = "ag-subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_public_ip" "ag_pip" {
  name                = "ag-public-ip"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_application_gateway" "app-gt" {
    name = "App-GT"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location

    sku {
      name = "Standard_v2"
      tier = "Standard_v2"
      capacity = 2
    }

    gateway_ip_configuration {
      subnet_id = azurerm_subnet.ag_subnet.id 
      name = "my-gateway-ip-config"
    }

    frontend_port {
      name = "HTTP"
      port = 80
    }

    frontend_ip_configuration {
      name = "frontend-ip"
      public_ip_address_id = azurerm_public_ip.ag_pip.id 
    }

    backend_address_pool {
      name = "bg-pool"
    }

    backend_http_settings {
      name                  = "backend-http-settings"
      cookie_based_affinity = "Disabled"
      port                  = 80
      protocol              = "Http"
    }

    http_listener {
      name                           = "http-listener"
      frontend_ip_configuration_name = "frontend-ip"
      frontend_port_name             = "port_80"
      protocol                       = "Http"
    }

    request_routing_rule {
    name                       = "rule-1"
    rule_type                  = "Basic"
    http_listener_name         = "http-listener"
    backend_address_pool_name  = "backend-pool"
    backend_http_settings_name = "backend-http-settings"
  }

  
}
