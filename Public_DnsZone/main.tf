resource "azurerm_resource_group" "rg" {
  name     = "rg-1"
  location = "eastus"
}

resource "azurerm_virtual_network" "vnet" {
  depends_on = [ azurerm_resource_group.rg]
  name                = "vnet-1"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  address_space       = ["10.0.0.0/16"]
}


resource "azurerm_public_ip" "pip" {
  name =  "pip"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  allocation_method = "Static"
  sku = "Standard"
  
}

resource "azurerm_lb" "public-lb" {
    name = "public-lb"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location

    frontend_ip_configuration {
      name = "defaul"
      public_ip_address_id = azurerm_public_ip.pip.id
    }
}

resource "azurerm_dns_zone" "public-dns-zone" {
   name = "myapp.com"
   resource_group_name = azurerm_resource_group.rg.name
}


resource "azurerm_dns_a_record" "public-a-record" {
  name = "globalit"
  resource_group_name = azurerm_resource_group.rg.name
  zone_name = azurerm_dns_zone.public-dns-zone.name
  ttl = 300
  records = [azurerm_public_ip.pip.ip_address]
  
}