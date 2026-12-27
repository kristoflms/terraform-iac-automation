output "vms" {
  value = {
    for name, vm in module.vm : name => {
      id   = vm.vm_id
      name = vm.vm_name
    }
  }
}