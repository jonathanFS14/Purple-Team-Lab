resource "proxmox_virtual_environment_vm" "dc01" {
  name      = "DC01"
  node_name = var.target-node
  vm_id     = 201

  clone {
    vm_id   = 100
    full    = true
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 4096
  }

  network_device {
    bridge = "vmbr0"
  }
  
  agent {
    enabled = true
  }
  
  initialization {
    ip_config {
      ipv4 {
        address = "192.168.0.100/24"
        gateway = "192.168.0.1"
      }
    }
    user_account {
      username = "vagrant"
      password = "vagrant"
    }
  }

  started = true
}

resource "proxmox_virtual_environment_vm" "dc02" {
  name      = "DC02"
  node_name = var.target-node
  vm_id     = 202

  clone {
    vm_id = 100
    full  = true
  }

  cpu {
    cores = 2
    type = "host"
  }

  memory {
    dedicated = 4096
  }

  network_device {
    bridge = "vmbr0"
  }
  
  agent {
    enabled = true
  }
  
  initialization {
    ip_config {
      ipv4 {
        address = "192.168.0.101/24"
        gateway = "192.168.0.1"
      }
    }
    user_account {
      username = "vagrant"
      password = "vagrant"
    }
  }
  
  started = true
}

resource "proxmox_virtual_environment_vm" "srv02" {
  name      = "srv02"
  node_name = var.target-node
  vm_id     = 203

  clone {
    vm_id = 100
    full  = true
  }

  cpu {
    cores = 2
    type = "host"
  }

  memory {
    dedicated = 4096
  }

  network_device {
    bridge = "vmbr0"
  }
  
  agent {
    enabled = true
  }
  
  initialization {
    ip_config {
      ipv4 {
        address = "192.168.0.102/24"
        gateway = "192.168.0.1"
      }
    }
    user_account {
      username = "vagrant"
      password = "vagrant"
    }
  }
  
  started = true
}



resource "local_file" "ansible_inventory" {
  content = <<EOT
[windows]
dc01 ansible_host=192.168.0.100
dc02 ansible_host=192.168.0.101
srv02 ansible_host=192.168.0.102

[windows:vars]
ansible_user=vagrant
ansible_password=vagrant
ansible_connection=winrm
ansible_port=5985
ansible_winrm_server_cert_validation=ignore
ansible_winrm_transport=basic

EOT
  filename = "../ansible/hosts.ini"
}
