output "vnet-id" {
  value = azurerm_virtual_network.hub.id
}

output "subnet_ids" {
    value = {
    management = azurerm_subnet.management.id
    apps = azurerm_subnet.apps.id
    data = azurerm_subnet.data.subnet_id
    }
}