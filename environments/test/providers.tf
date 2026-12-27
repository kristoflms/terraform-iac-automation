provider "proxmox" {
  api_token = var.proxmox_api_token
  insecure  = true
}
provider "dns" {
  update {
    server        = "192.168.3.167"
    key_name      = "vandenborn.local."
    key_algorithm = "hmac-sha256"
    key_secret    = var.dns_tsig_secret
  }
}