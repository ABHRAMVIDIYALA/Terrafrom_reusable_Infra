#Virtual meachine will be deployed in this Resourse group
resource "azurerm_resource_group" "RG_VM" {
  name     = var.WVM_rg
  location = var.location
}

resource "azurerm_virtual_network" "Vnet_VM" {
    name = "Vnet_${var.WVM-rg}-01"
    address_space = ["10.0.0.0/16"]
    location = var.location
    resource_gorup_name = azurerm_resource_group.RG_VM.name  
}

resource "azurerm_subnet" "Subnet_VM" {
  name = "Sub${azurerm_virtual_network}-01"
  resource_group_name = azurerm_resource_group.RG_VM.name
  virtual_netowrk_name = azurerm_virtual_network.Vnet_VM.name
  address_prefix = ["10.0.2.0/24"]
}

