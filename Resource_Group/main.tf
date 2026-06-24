// Resource Group name RG1 will created

resource "azurerm_resource_group" "rg" {
  name     = "RG1"
  location = "eastus"
  tags = {
    env  = "prod",
    dept = "IT"
  }

}