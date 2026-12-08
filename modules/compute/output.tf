output "vm_ids" {
  description = "VM ID Details"

  value = {
    for key, vm in azurerm_linux_virtual_machine.vm_aka :
    key => vm.id
  }
}

