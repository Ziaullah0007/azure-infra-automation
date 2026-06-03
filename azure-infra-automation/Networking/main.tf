terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "`> 3.0"
    }

  }
}

provider "azurerm" {
  features {

  }
}

resource "azurerm_resource_group" "networking" {
  name     = "var.resource_group_name"
  location = "var.location"
}

resource "azurerm_virtual_network" "hub" {
  name = "vnet-hub-01"
  resource_group_name = "azurerm_resource_group.networking.name"
  location = "azurerm.networking.location"
  address_space = ["10.0.0.0/16"]


  tags = { 
    "environment" = "learning"
    "created_by" = "Shaik"
    }
}

resource "azurerm_subnet" "management" {
  name = "snet-management"
  resource_group_name = "azurerm_resource_group.networking.name"
  virtual_network_name = "azurerm_virtual_network.hub.name"
  address_prefixes = [ "10.0.1.0/24" ]
}

resource "azurerm_subnet" "apps" {
  name = "snet-apps"
  resource_group_name = "azurerm_resource_group.networking.name"
  virtual_network_name = "azurerm_virtual_network.hub.name"
  address_prefixes = [ "10.0.2.0/24" ]
}

resource "azurerm_subnet" "data" {
  name = "snet-data"
  resource_group_name = "azurerm_resource_group.networking.name"
  virtual_network_name = "azurerm_virtual_network.hub.name"
  address_prefixes = [ "10.0.3.0/24" ]
}