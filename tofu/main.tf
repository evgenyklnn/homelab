resource "proxmox_virtual_environment_file" "user_data" {
  for_each = var.nodes

  content_type = "snippets"
  datastore_id = "local"
  node_name = var.node_name

  source_raw {
    file_name = "${each.key}-user-data.yaml"
    data = templatefile("${path.module}/../cloud-init/k3s-node.yaml.tftpl", {
      hostname = each.key
      ssh_public_key = var.ssh_public_key
    })
  }
}

resource "proxmox_virtual_environment_vm" "node" {
  for_each = var.nodes

  name = each.key
  vm_id = each.value.vm_id
  node_name = var.node_name
  tags = ["k3s", each.value.role, "tofu"]
  on_boot = true
  stop_on_destroy = true

  clone {
    vm_id = var.template_id
    datastore_id = var.datastore_id
    full = true
  }

  agent {
    enabled = true
  }

  cpu {
    cores = each.value.cores
    type = "host"
  }

  memory {
    dedicated = each.value.memory
  }

  disk {
    datastore_id = var.datastore_id
    interface = "scsi0"
    size = each.value.disk_gb
    discard = "on"
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    datastore_id = var.datastore_id
    user_data_file_id = proxmox_virtual_environment_file.user_data[each.key].id

    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = var.gateway
      }
    }

    dns {
      servers = [var.gateway]
    }
  }
}
