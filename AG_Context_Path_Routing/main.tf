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

// Application Gateway 

resource "azurerm_application_gateway" "app-gt" {
    name = "app-gt-india" 
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location

    sku {
        name = "Standard_v2"
        tier = "Standard_v2"
        capacity = 2
    } 
    identity {
      type = "UserAssigned"
      identity_ids = []
    }

    ssl_certificate {
      name = "ssl-cert"
      data = filebase64("cert.pfx")
      password = "Gondia@90"

    }

    gateway_ip_configuration {
      name = "gt-conf"
      subnet_id = azurerm_subnet.ag_subnet.id 
    }

    frontend_port {
      name = "http-port"
      port = 80
    }

    frontend_ip_configuration {
      name = "frontend-conf"
      public_ip_address_id = azurerm_public_ip.ag_pip.id
    }

    backend_address_pool {
      name = "pool1-images"
    }

    backend_http_settings {
       name = "backend-setting"
       cookie_based_affinity = "Enabled"
       port = 80
       protocol = "Http"
    }

    http_listener {
      name = "my-listener"
      frontend_port_name = "http-port"
      frontend_ip_configuration_name = "frontend-conf"
      protocol = "Http"
      host_name = "app1.com"
    }   

    url_path_map {
        name = "url-path-map"
        default_backend_address_pool_name = "pool1-images"
        default_backend_http_settings_name = "backend-setting"

        path_rule {
          name = "app1-rule"
          paths = [ "/app1/images/*" ]
          backend_address_pool_name = "pool1-images"
          backend_http_settings_name = "backend-setting"
        }
      
    }
    
    redirect_configuration {
      name = "http-to-https"
      redirect_type = "Permanent"
      target_listener_name = "my-listener"
    }
    
    custom_error_configuration {
        status_code =  "HTTPStatus502"
        custom_error_page_url = "https://yourstorageaccount.blob.core.windows.net/errors/502.html" 
    }

    request_routing_rule {
      name = "myrule1"
      rule_type = "PathBasedRouting"
      http_listener_name = "my-listener"
      url_path_map_name = "url-path-map"
      redirect_configuration_name = "http-to-https"
      
    }
}