terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
  }
}

provider "proxmox" {
  endpoint  = "https://127.0.0.1:8006/"
  api_token = var.pm_api_token
  insecure  = true
}

locals {
  servidores = {
    grupo1 = "192.168.56.31/24"
    grupo2 = "192.168.56.32/24"
    grupo3 = "192.168.56.33/24"
  }
}

resource "proxmox_virtual_environment_container" "lab" {
  for_each  = local.servidores
  node_name = "pve"
  started   = true

  clone {
    vm_id = 9100
  }

  initialization {
    hostname = each.key

    ip_config {
      ipv4 {
        address = each.value
      }
    }
  }

  network_interface {
      name   = "veth0"
      bridge = "vmbr1"
    }
}