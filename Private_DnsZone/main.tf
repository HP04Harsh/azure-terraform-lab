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

resource "azurerm_lb" "internal-lb" {
    name = "internal-lb"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location

    frontend_ip_configuration {
      name = "defaul"
      private_ip_address_allocation = "Static"
      private_ip_address = "10.0.1.5"
    }
}

resource "azurerm_private_dns_zone" "pvt-zone" {
    name = "myapp.internal"
    resource_group_name = azurerm_resource_group.rg.name // give your rg
}

resource "azurerm_private_dns_zone_virtual_network_link" "dns-con" {
    name = "pvt-zone"
    resource_group_name = azurerm_resource_group.rg.name
    private_dns_zone_name = azurerm_private_dns_zone.pvt-zone.name
    virtual_network_id = azurerm_virtual_network.vnet.id
}


resource "azurerm_private_dns_a_record" "a-record" {
    name = "app" //app.myapp.internal
    resource_group_name = azurerm_resource_group.rg.name
    zone_name = azurerm_private_dns_zone.pvt-zone.name
    ttl = 300
    records = ["10.0.1.5"] //static ip of internal load balancer
}