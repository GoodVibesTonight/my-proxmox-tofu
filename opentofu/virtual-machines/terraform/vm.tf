# ========================================== #
#  VIRTUAL MACHINES - PROXMOX CONFIGURATION  #
# ========================================== #

# -----===== VM CONFIGURATION =====----- #
resource "proxmox_virtual_environment_vm" "vm" {

  node_name   = var.node_name

  vm_id       = var.vm_id
  name        = var.vm_name
  pool_id     = var.vm_pool_id
  description = var.vm_description
  tags        = var.vm_tags

  clone {
    vm_id = var.vm_template_id
    full  = true
  }

  cpu {
    cores   = var.vm_cores
    sockets = var.vm_sockets
    type    = "x86-64-v2-AES"
  }

  memory {
    dedicated = var.vm_maximum_memory
    floating  = var.vm_minimum_memory
  }

  bios    = "ovmf"
  machine = "q35"

  efi_disk {
    datastore_id      = var.storage_pool
    file_format       = "qcow2"
    type              = "4m"
    pre_enrolled_keys = true
  }

  tpm_state {
    datastore_id = var.storage_pool
    version      = "v2.0"
  }

  disk {
    datastore_id = var.storage_pool
    interface    = "scsi0"
    size         = var.vm_disk_size
    file_format  = "raw"
    discard      = "on"
    cache        = "writethrough"
  }

  network_device {
    bridge   = var.bridge
    vlan_id  = var.vm_vlan_id
    firewall = true
  }

  initialization {
    datastore_id = var.storage_pool

    user_data_file_id    = proxmox_virtual_environment_file.user_data.id
    meta_data_file_id    = proxmox_virtual_environment_file.meta_data.id
    network_data_file_id = proxmox_virtual_environment_file.network_data.id
  }

  agent {
    enabled = true
  }

  lifecycle {
    ignore_changes = [initialization]
  }

  delete_unreferenced_disks_on_destroy = false

  serial_device {}
}

# -----===== CLOUD-INIT CONFIGURATION =====----- #
resource "proxmox_virtual_environment_file" "meta_data" {
  content_type = "snippets"
  datastore_id = var.storage_pool
  node_name    = var.node_name

  source_raw {
    data = templatefile("${path.module}/../config/cloud-init/meta-data.tpl", {
      hostname = var.vm_name
    })

    file_name = "meta-data-${var.vm_name}.yaml"
  }
}

resource "proxmox_virtual_environment_file" "network_data" {
  content_type = "snippets"
  datastore_id = var.storage_pool
  node_name    = var.node_name

  source_raw {
    data = templatefile("${path.module}/../config/cloud-init/network-config.tpl", {
      vm_ip_address = var.vm_ip_address
      vm_gateway    = var.vm_gateway
    })

    file_name = "network-config-${var.vm_name}.yaml"
  }
}

resource "proxmox_virtual_environment_file" "user_data" {
  content_type = "snippets"
  datastore_id = var.storage_pool
  node_name    = var.node_name

  source_raw {
    data = templatefile("${path.module}/../config/cloud-init/user-data.tpl", {
      hostname    = var.vm_name
      domain_name = var.domain_name
      timezone    = var.timezone
      users       = local.users
    })

    file_name = "user-data-${var.vm_name}.yaml"
  }
}
