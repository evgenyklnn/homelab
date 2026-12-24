terraform {
  required_version = ">= 1.8"

  required_providers {
    proxmox = {
      source = "bpg/proxmox"
      version = ">= 0.90.0"
    }
  }
}

terraform {
  backend "http" {
    address        = "https://gitlab.com/api/v4/projects/90402353/terraform/state/k3s"
    lock_address   = "https://gitlab.com/api/v4/projects/90402353/terraform/state/k3s/lock"
    unlock_address = "https://gitlab.com/api/v4/projects/90402353/terraform/state/k3s/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = 5
  }
}

# endpoint и токен берутся из PROXMOX_VE_ENDPOINT и PROXMOX_VE_API_TOKEN
provider "proxmox" {
  insecure = false
  
  ssh {
    agent = true
    username = var.ssh_username
  }
}
