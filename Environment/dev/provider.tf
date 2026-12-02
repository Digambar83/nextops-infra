terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.14.0"
    }
    
  }
   backend "azurerm" {
    resource_group_name = "rg-nextops-ci-dev"
    storage_account_name = "mynextopsstorage"
    container_name = "terraformcontainer"
    key = terraform.dev.tfstate
  }
}
provider "azurerm" {
  features {}
}
provider "http" {}