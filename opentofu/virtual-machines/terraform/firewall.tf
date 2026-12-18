# ========================================== #
#    VM FIREWALLS - PROXMOX CONFIGURATION    #
# ========================================== #

# -----===== FIREWALL CONFIGURATION =====----- #
resource "proxmox_virtual_environment_firewall_options" "target" {
  node_name = var.node_name

  vm_id = proxmox_virtual_environment_vm.vm.vm_id

  enabled       = var.firewall_enabled
  input_policy  = "DROP"
  output_policy = "ACCEPT"
  log_level_in  = "warning"
  log_level_out = "nolog"
}

resource "proxmox_virtual_environment_firewall_rules" "target" {
  count     = var.firewall_group != "" ? 1 : 0
  node_name = var.node_name

  vm_id = proxmox_virtual_environment_vm.vm.vm_id

  rule {
    security_group = var.firewall_group
    comment        = "${var.firewall_group} firewall security group"
    iface          = "net0"
  }
}
