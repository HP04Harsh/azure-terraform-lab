resource "azurerm_resource_group" "rg" {
 name = "RG-1"
 location = "eastus" 
}

resource "azurerm_virtual_network" "vnet" {
    name = "vnet1"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
    address_space = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "default" {
    name = "default"
    resource_group_name = azurerm_resource_group.rg.name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes = ["10.0.1.0/24"]
}

resource "azurerm_network_security_group" "nsg" {
    name = "nsg-1"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location

    dynamic "security_rule" {
      for_each = var.rules

      content {
        name = security_rule.value.name
        priority = security_rule.value.priority
        protocol = "Tcp"
        access = "Allow"
        direction = "Inbound"
        source_address_prefix = "*"
        destination_address_prefix = "*"
        source_port_range = "*"
        destination_port_range = security_rule.value.port
      }
    }
}


resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
   name = "vmss-servers-india"
   resource_group_name = azurerm_resource_group.rg.name
   location = azurerm_resource_group.rg.location  
   sku = "Standard_DS1_v2"
   instances = 2
   admin_username = "Harsh"
   admin_ssh_key {
     username = "Harsh"
     public_key = file("${path.module}/id_rsa.pub")

   }


   source_image_reference {
       publisher = "Canonical"
       offer     = "0001-com-ubuntu-server-focal"
       sku       = "20_04-lts"
       version   = "latest"
   }

   os_disk {
     caching = "ReadWrite"
     storage_account_type = "Standard_LRS"
   }
    
   network_interface {
       name = "nic-primary"
       primary = true 
       ip_configuration {
           name      = "internal"
           primary   = true
           subnet_id = azurerm_subnet.default.id

           public_ip_address {
             name = "pip"
           }
    }  
   } 


}