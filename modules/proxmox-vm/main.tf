resource "proxmox_virtual_environment_vm" "this" {
  name          = var.vm.name
  node_name     = var.vm.node_name
  pool_id       = var.vm.pool_id
  description   = "Managed by Terraform"
  started       = var.vm.started
  tags          = var.vm.tags
  scsi_hardware = "virtio-scsi-single"

  clone {
    vm_id        = var.vm.template_id
    full         = true
    datastore_id = var.vm.datastore_id
  }

  cpu {
    cores = var.vm.cores
    type  = "host"
  }

  memory {
    dedicated = var.vm.memory
  }

  agent {
    enabled = var.vm.guest_agent
  }

  network_device {
    bridge  = var.vm.bridge
    model   = "virtio"
    vlan_id = var.vm.vlan_id
  }

  dynamic "disk" {
    for_each = var.vm.disk_size == null ? [] : [var.vm.disk_size]

    content {
      datastore_id = var.vm.datastore_id
      interface    = "scsi0"
      size         = disk.value
    }
  }

  initialization {
    datastore_id = var.vm.datastore_id
    interface    = "scsi1"

    dns {
      domain  = var.vm.dns_domain
      servers = var.vm.dns_servers
    }

    ip_config {
      ipv4 {
        address = var.vm.ipv4_address
        gateway = var.vm.gateway
      }
    }

    user_account {
      username = var.vm.username
      keys     = var.vm.ssh_keys
    }
  }
}