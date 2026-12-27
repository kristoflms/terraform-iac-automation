module "vm" {
  source   = "../../modules/proxmox-vm"
  for_each = local.vms

  vm = {
    name      = each.key
    cores     = each.value.cores
    memory    = each.value.memory
    disk_size = each.value.disk_size
    started   = each.value.started
    ssh_keys  = [var.ssh_public_key]
    tags      = ["terraform", "ubuntu", "test"]
  }
}