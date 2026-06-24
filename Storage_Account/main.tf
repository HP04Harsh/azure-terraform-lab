resource "azurerm_resource_group" "rg" {
  name     = "Test-RG"
  location = "eastus"
}


resource "azurerm_storage_account" "strg" {
  name                     = local.strg_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "container" {
  name                  = "container1"
  storage_account_id    = azurerm_storage_account.strg.id
  container_access_type = "private"
}

resource "azurerm_storage_blob" "blob" {
  name                   = "Images"
  storage_account_name   = azurerm_storage_account.strg.name
  storage_container_name = azurerm_storage_container.container.name
  type                   = "Block"
  source                 = "${path.module}/files/app.txt"
}