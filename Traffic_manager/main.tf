data "terraform_remote_state" "tfstate" {
    backend = "azurerm"
    config = {
       resource_group_name = "TF-STATE"
       storage_account_name = "my-strg-account"
       container_name = "my-container1"
       key = "project1.tfstate"
    }
  
}
// Note - Public ip in Project 1 have domain_name_label= unique label for this pip

resource "azurerm_traffic_manager_profile" "traffic_manager" {
    name = "traffic_manager"
    resource_group_name = "TF-STATE"
    traffic_routing_method = "Priority"

    dns_config {
      relative_name = "my-unique-dns"
      ttl = 300
    }

    monitor_config {
      protocol = "Tcp"
      port = 80
      path = "/"
    }
  
}

resource "azurerm_traffic_manager_azure_endpoint" "tf-endpoint" {
    name = "project1-endpoint"
    profile_id = azurerm_traffic_manager_profile.traffic_manager.id 
    target_resource_id = data.terraform_remote_state.tfstate.outputs.public_ip_id
    weight = 100
    priority = 1
  
}