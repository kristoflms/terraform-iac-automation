terraform {
  required_version = "1.17.3"

  cloud {

    organization = "Lets-make-IT-simple-dot-tech"

    workspaces {
      name = "homelab-proxmox-test"
    }
  }
}