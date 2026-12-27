variable "vm" {
  description = "Virtual machine configuration"

  type = object({
    name         = string
    node_name    = optional(string, "pve")
    template_id  = optional(number, 9000)
    pool_id      = optional(string, "terraform")
    datastore_id = optional(string, "local-lvm")
    cores        = optional(number, 2)
    memory       = optional(number, 2048)
    disk_size    = optional(number)
    bridge       = optional(string, "vmbr0")
    vlan_id      = optional(number)
    ipv4_address = optional(string, "dhcp")
    gateway      = optional(string)
    dns_servers  = optional(list(string), ["192.168.3.167"])
    dns_domain   = optional(string, "vandenborn.local")
    username     = optional(string, "ansible")
    ssh_keys     = list(string)
    started      = optional(bool, false)
    guest_agent  = optional(bool, false)
    tags         = optional(list(string), ["terraform"])
  })
}