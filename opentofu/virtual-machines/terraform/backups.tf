# ========================================== #
#     VM BACKUPS - PROXMOX CONFIGURATION     #
# ========================================== #

resource "proxmox_backup_job" "daily" {
  id       = "${var.vm_name}-daily"
  schedule = var.backup_schedule
  storage  = "BACKUP_STORAGE_NAME_GOES_HERE"

  vmid = [tostring(proxmox_virtual_environment_vm.vm.vm_id)]

  mode     = "snapshot"
  compress = "zstd"
  enabled  = true

  prune_backups = {
    keep-daily   = "7"
    keep-weekly  = "4"
    keep-monthly = "3"
  }

  mailnotification = "failure"
  mailto           = var.backup_mailto
}
