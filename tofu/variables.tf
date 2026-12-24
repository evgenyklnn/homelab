variable "node_name" {
  description = "Proxmox node name"
  type = string
  default = "pve"
}

variable "template_id" {
  type = number
  default = 9000
}

variable "datastore_id" {
  description = "VM data storage (512 GB SATA SSD)"
  type = string
  default = "data"
}

variable "gateway" {
  type = string
  default = "192.168.2.1"
}

variable "ssh_public_key" {
  type = string
}

variable "ssh_username" {
  description = "Proxmox SSH user"
  type = string
  default = "root"
}

variable "nodes" {
  type = map(object({
    vm_id = number
    role = string
    cores = number
    memory = number
    disk_gb = number
    ip = string
  }))
  default = {
    k3s-cp = { vm_id = 201, role = "server", cores = 2, memory = 3072, disk_gb = 30, ip = "192.168.2.51/24" }
    k3s-w1 = { vm_id = 202, role = "agent", cores = 1, memory = 2048, disk_gb = 200, ip = "192.168.2.52/24" }
    k3s-w2 = { vm_id = 203, role = "agent", cores = 1, memory = 2048, disk_gb = 60, ip = "192.168.2.53/24" }
  }
}
