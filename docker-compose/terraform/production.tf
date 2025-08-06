resource "proxmox_vm_qemu" "terraform-test-Fedora" {
  name        = "terraform-test-01"
  target_node = "proxmox-server"
  vmid = 0
  desc = "terraform test vm with fedora"
  memory = 2000
  scsihw = "virtio-scsi-single"

  cpu {
    cores = 2
  }

  network {
    id = 1
    model = "virtio"
    bridge = "vmbr0"
  }

  disk {
    type = "disk"
    slot = "scsi0"
    storage = "local-lvm"
    size = "32"
    
  }

  disk {
    type = "cdrom"
    slot = "ide2"
    iso = "local:iso/Fedora-Workstation-Live-42-1.1.x86_64.iso"
  }
/*
  /disks {
    ide {
      ide2 {
        cdrom {
          iso = "local:iso/Fedora-Workstation-Live-42-1.1.x86_64.iso"
        }
      }
    }
    
  }*/
}