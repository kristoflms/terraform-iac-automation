variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/homelab_ansible.pub"
}

variable "vm_started" {
  type    = bool
  default = false
}

variable "proxmox_api_token" {
  type      = string
  sensitive = true
  default   = "terraform@pam!homelab-terraform=9b54542a-e154-4164-9bbe-49a74a84d26a"
}

variable "ssh_public_key" {
  description = "SSH public key for the automation user"
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJInWbAtp3kelXRTGA9i005vw2s9QtfvCU+s9qYirVfT homelab-ansible"
}

variable "dns_tsig_secret" {
  description = "Technitium DNS TSIG shared secret"
  type        = string
  sensitive   = true
}