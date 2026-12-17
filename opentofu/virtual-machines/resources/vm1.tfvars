# ======================================= #
#               VM1 - TFVARS              #
# ======================================= #

# -----===== VM CONFIGURATION =====----- #
vm_id          = 100
vm_name        = "vm1"
vm_tags        = ["tag1", "tag2", "tag3"]
vm_description = "Proxmox VM - VM1"

# ----- Node ----- #
node_name      = "NODE_NAME_GOES_HERE"
vm_pool_id     = "POOL_ID_GOES_HERE"
vm_template_id = 9999

# ----- CPU ----- #
vm_cores   = 2
vm_sockets = 1

# ----- Memory ----- #
vm_maximum_memory = 8192
vm_minimum_memory = 4096

# ----- Disk ----- #
vm_disk_size = 500
storage_pool = "STORAGE_POOL_NAME"

# ----- Network ----- #
vm_vlan_id    = 10
vm_ip_address = "10.1.10.0/24"
vm_gateway    = "10.1.10.1"

# ----- DNS ----- #
domain_name = "DOMAIN_NAME_GOES_HERE"
dns_servers = ["10.1.10.1"]

# ----- Firewall ----- #
firewall_enabled = true
firewall_group   = "FIREWALL_GROUP_NAME_GOES_HERE"

# ----- Identity ----- #
users = {
  admin = {
    uid                 = 1000
    gecos               = "Admin Account"
    sudo                = "ALL=(ALL) NOPASSWD:ALL"
    shell               = "/bin/bash"
    lock_passwd         = true
    ssh_authorized_keys = ["SOPS_FILE_ENTRY_GOES_HERE"]
  }
  recovery = {
    uid                 = 1001
    gecos               = "Recovery Account"
    sudo                = "ALL=(ALL) NOPASSWD:ALL"
    shell               = "/bin/bash"
    lock_passwd         = true
    ssh_authorized_keys = ["SOPS_FILE_ENTRY_GOES_HERE"]
  }
}

# ----- Backups ----- #
backup_schedule = "*-*-* 04:00"
backup_mailto   = ["EMAIL_ADDRESS_GOES_HERE"]
