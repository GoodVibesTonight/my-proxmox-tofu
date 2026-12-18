# =========================================== #
#     VIRTUAL MACHINES - OPENTOFU OUTPUTS     #
# =========================================== #

# -----===== VM OUTPUTS =====----- #
output "vm_id" {
  description = "VM ID"
  value       = proxmox_virtual_environment_vm.vm.vm_id
}

output "vm_name" {
  description = "VM name"
  value       = proxmox_virtual_environment_vm.vm.name
}

output "vm_ip_address" {
  description = "VM IP address"
  value       = proxmox_virtual_environment_vm.vm.ipv4_addresses
}

# -----===== CLOUD-INIT SNIPPETS =====----- #
output "user_data_file_id" {
  description = "Proxmox volume ID of the user-data snippet"
  value       = proxmox_virtual_environment_file.user_data.id
}

output "meta_data_file_id" {
  description = "Proxmox volume ID of the meta-data snippet"
  value       = proxmox_virtual_environment_file.meta_data.id
}

output "network_data_file_id" {
  description = "Proxmox volume ID of the network-config snippet"
  value       = proxmox_virtual_environment_file.network_data.id
}

# -----===== FIREWALLS =====----- #
output "vm_firewall_options" {
  description = "Firewall option settings applied to the VM"
  value = {
    vm_id         = proxmox_virtual_environment_firewall_options.target.vm_id
    enabled       = proxmox_virtual_environment_firewall_options.target.enabled
    input_policy  = proxmox_virtual_environment_firewall_options.target.input_policy
    output_policy = proxmox_virtual_environment_firewall_options.target.output_policy
  }
}

output "firewall_security_group" {
  description = "Security group inserted into the VM's interface"
  value       = var.firewall_group
}

output "firewall_rule_security_group" {
  description = "Security group attached via firewall_rules"
  value       = var.firewall_group != "" ? var.firewall_group : null
}

# -----===== BACKUP OUTPUTS =====----- #
output "vm_backup_jobs" {
  description = "Backup jobs of VMs"
  value       = proxmox_backup_job.daily[*].id
}
