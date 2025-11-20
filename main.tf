# resource "azurerm_resource_group" "vm-rg" {
#   name     = "vm-rg"
#   location = "West Europe"
# }
# resource "azurerm_virtual_network" "vm-vnet" {
#   name                = "vm-vnet"
#   location            = azurerm_resource_group.vm-rg.location
#   resource_group_name = azurerm_resource_group.vm-rg.name
#   address_space       = ["10.0.0.0/16"]
#   dns_servers         = ["10.0.0.4", "10.0.0.5"]
# }
# resource "azurerm_subnet" "vm-subnet" {
#   name                 = "vm-subnet"
#   resource_group_name  = azurerm_resource_group.vm-rg.name
#   virtual_network_name = azurerm_virtual_network.vm-vnet.name
#   address_prefixes     = ["10.0.1.0/24"]
# }
# resource "azurerm_public_ip" "vm-ip" {
#   name                = "vm-ip"
#   resource_group_name = azurerm_resource_group.vm-rg.name
#   location            = azurerm_resource_group.vm-rg.location
#   allocation_method   = "Static"
# }
# resource "azurerm_network_interface" "vm-nic" {
#   name                = "vm-nic"
#   location            = azurerm_resource_group.vm-rg.location
#   resource_group_name = azurerm_resource_group.vm-rg.name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = azurerm_subnet.vm-subnet.id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id          = azurerm_public_ip.vm-ip.id

#   }
# }
# resource "azurerm_linux_virtual_machine" "vm-vm" {
#   name                            = "vm"
#   resource_group_name             = azurerm_resource_group.vm-rg.name
#   location                        = azurerm_resource_group.vm-rg.location
#   size                            = "Standard_F2"
#   admin_username                  = "adminuser"
#   admin_password                  = "Abc@1234"
#   disable_password_authentication = false
#   network_interface_ids = [
#     azurerm_network_interface.vm-nic.id
#   ]


#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = "22_04-lts"
#     version   = "latest"
#   }
# }