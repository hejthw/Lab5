resource "proxmox_vm_qemu" "lab_petri_vm" {
 vmid             = 180
 name             = "labPetri"
 target_node      = "max"
 agent            = 1
 cores            = 2
 memory           = 4096
 boot             = "order=scsi0"
 clone            = "ubuntu" #выбираем, с какого темплейта клонируем
 full_clone       = true
 scsihw           = "virtio-scsi-single"
 vm_state         = "running"

 ipconfig0  = "ip=192.168.0.180/24,gw=192.168.0.1"
 skip_ipv6  = true
 ciuser     = "max"
 cipassword = var.password
 sshkeys    = var.ssh_key

 serial {
   id = 0
 }

 disks {
   scsi {
     scsi0 {
       disk {
         storage = "local-lvm"
         size    = "20G"
       }
     }
   }

   ide {
     ide2 {
       cloudinit {
         storage = "local-lvm"
       }
     }
   }
 }

 network {
   id     = 0
   bridge = "vmbr0"
   model  = "virtio"
 }
}
