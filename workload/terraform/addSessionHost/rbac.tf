data "azurerm_role_definition" "role" { # access an existing built-in role
  name = "Desktop Virtualization User"
}

# Grant users access to Microsoft Entra ID-joined virtual machines
data "azurerm_role_definition" "vm_useraad" {
  name = "Virtual Machine User Login"
}