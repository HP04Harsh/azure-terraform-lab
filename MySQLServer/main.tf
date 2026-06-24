resource "azurerm_resource_group" "rg" {
    name = "RG-1"
    location = "westus"
}



resource "azurerm_mysql_flexible_server" "db" {
    name = "RG-1"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
    
    administrator_login = "Harsh"
    administrator_password = "Qwerty@321"

    sku_name = "GP_Standard_D2ds_v4"
    version = "5.2.7"

    delegated_subnet_id = azurerm_subnet.db_subnet.id
    private_dns_zone_id = azurerm_private_dns_zone.mysql_dns.id

}