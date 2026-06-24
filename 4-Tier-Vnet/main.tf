resource "azurerm_resource_group" "rg" {
  name     = "rg-${local.name}"
  location = "eastus"
}

resource "azurerm_virtual_network" "vnet" {
  depends_on = [ azurerm_resource_group.rg]
  name                = "vnet-${local.name}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  address_space       = ["10.0.0.0/16"]
}

resource "time_sleep" "sleep" {
    depends_on = [ azurerm_virtual_network.vnet ]
    create_duration = "30s"
  
}

resource "azurerm_subnet" "subnet" {
  depends_on = [ time_sleep.sleep ]
  for_each             = var.subnets
  name                 = "${each.key}-subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [each.value]
}