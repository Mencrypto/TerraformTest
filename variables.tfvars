suscription_id="xxxxxxx"
resource_group_name="testTerraform"
vm_name="test"
vm_size="Standard_B1s"

security_rules=[
    {      
        name                       = "SSH"
        priority                   = 1001
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    },
        {      
        name                       = "HTTPS"
        priority                   = 1002
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }
]

source_image_reference = {
    publisher = "RedHat"
    offer     = "RHEL"
    sku       = "96-gen2"
    version   = "latest"
}