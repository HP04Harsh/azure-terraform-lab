terraform {
  required_version = ">=1"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.1"
    }
  }

  backend "azurerm" {
      resource_group_name = "myrg"
      storage_account_name = "strg-1-rgf"
      container_name = "strg-container-1"
      key = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "75c3f7fc-74c8-457f-a736-4516b6276c01"
}