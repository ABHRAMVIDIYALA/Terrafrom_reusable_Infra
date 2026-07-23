terraform {
  required_version = ">=1.2.0"
  required_providers {
    azurerm = {
        source = "hasicorp/azurerm"
        version = "4.75.0"
    }
  }
  backend "azurerm" {
    key = "vm001.tfstatefile"
    
  }
}

provider "azurerm" {
    #tenant_id = ""
    subscriptio_id = ""
    
}