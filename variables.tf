variable "suscription_id" {
  type        = string
  description = "ID of suscription from azure"
}

variable "resource_group_location" {
  type        = string
  default     = "eastus"
  description = "Location of the resource group."
}

variable "resource_group_name" {
  type        = string
  default     = "main"
  description = "Resource group name"
}

variable "vm_name" {
  type        = string
  description = "Nombre de la máquina virtual"
  default     = "testVM"
}

variable "vm_size" {
  type        = string
  description = "Capacidad de la máquina virtual"
  default     = "Standard_DS1_v2"
}

variable "vm_username" {
  type        = string
  description = "Nombre de usuario de sistema operativo"
  default     = "azure"
}

variable "security_rules"{
    type= list
}

variable "address_space"{
  description = "Lista de redes"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "address_prefixes"{
  description = "Lista de subredes"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "storage_account_type"{
  description = "Tipo de disco"
  type        = string
  default     = "Standard_LRS"
}

variable "source_image_reference"{
  description = "Imagen base de la máquina"
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}
