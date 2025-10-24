# Crea un resource group
resource "azurerm_resource_group" "rg" {
  location = var.resource_group_location
  name     = var.resource_group_name
}

# Crea VNet
resource "azurerm_virtual_network" "tf_network" {
  name                = "myVnet"
  address_space       = var.address_space
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

# Crea subnet
resource "azurerm_subnet" "tf_subnet" {
  name                 = "mySubnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.tf_network.name
  address_prefixes     = var.address_prefixes
}

# Crea IP pública
resource "azurerm_public_ip" "tf_public_ip" {
  name                = "myPublicIP"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  allocation_method   = "Static"
}

# Crea Network Security Group
resource "azurerm_network_security_group" "tf_nsg" {
  name                = "myNetworkSecurityGroup"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dynamic "security_rule"{
    for_each = var.security_rules
    content {
        name                       = security_rule.value.name
        priority                   = security_rule.value.priority
        direction                  = security_rule.value.direction
        access                     = security_rule.value.access
        protocol                   = security_rule.value.protocol
        source_port_range          = security_rule.value.source_port_range
        destination_port_range     = security_rule.value.destination_port_range
        source_address_prefix      = security_rule.value.source_address_prefix
        destination_address_prefix = security_rule.value.destination_address_prefix
      }
  }
}

# Crea network interface
resource "azurerm_network_interface" "tf_nic" {
  name                = "myNIC"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "my_nic_configuration"
    subnet_id                     = azurerm_subnet.tf_subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.tf_public_ip.id
  }
}

# Enlaza el security group al network interface
resource "azurerm_network_interface_security_group_association" "link_nsg_nic" {
  network_interface_id      = azurerm_network_interface.tf_nic.id
  network_security_group_id = azurerm_network_security_group.tf_nsg.id
}

# Crea la virtual machine
resource "azurerm_linux_virtual_machine" "tf_vm" {
  name                  = var.vm_name
  location              = azurerm_resource_group.rg.location
  resource_group_name   = azurerm_resource_group.rg.name
  network_interface_ids = [azurerm_network_interface.tf_nic.id]
  size                  = var.vm_size

 # Tipo de disco
  os_disk {
    name                 = "OsDisk"
    caching              = "ReadWrite"
    storage_account_type = var.storage_account_type
  }

 # Imagen de la máquina
  source_image_reference {
        publisher = var.source_image_reference.publisher
        offer     = var.source_image_reference.offer
        sku       = var.source_image_reference.sku
        version   = var.source_image_reference.version
  }

  admin_username = var.vm_username

  admin_ssh_key {
    username   = var.vm_username
    public_key = file("~/.ssh/id_rsa.pub")
  }

}