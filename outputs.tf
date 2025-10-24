output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}
output "public_IP" {
  value = azurerm_public_ip.tf_public_ip.ip_address
}