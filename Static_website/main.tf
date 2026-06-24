resource "azurerm_resource_group" "rg" {
    name = "BasicWebsite"
    location = "eastus"
}

resource "azurerm_storage_account" "strg" {
    name = "strg-acct-321"
    resource_group_name = azurerm_resource_group.rg.name 
    location = azurerm_resource_group.rg.location
    account_kind = "StorageV2"
    account_replication_type = "LRS"
    account_tier = "Standard"

    static_website {
      index_document     = "index.html"
      error_404_document = "404.html"
    }
}

resource "azurerm_storage_container" "cont" {
    name = "cont-web"
    storage_account_id = azurerm_storage_account.strg.id
    container_access_type = "private"
  
}

resource "azurerm_storage_blob" "webfiles" {
    name = "webfiles"
    storage_account_name = azurerm_storage_account.strg.name
    storage_container_name = azurerm_storage_container.cont.name
    type = "Block"
    content_type = "text/Html"
    source_content = "<h1>Hello from Terraform Static Website!</h1>"

  
}