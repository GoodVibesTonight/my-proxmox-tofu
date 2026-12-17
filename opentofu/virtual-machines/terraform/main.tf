# ========================================== #
#      VIRTUAL MACHINES - OPENTOFU MAIN      #
# ========================================== #

# -----===== LOCALS BLOCK =====----- #
locals {
  users = [
    for name, cfg in var.users : merge(
      {
        name        = name
        shell       = cfg.shell
        lock_passwd = cfg.lock_passwd
      },
      cfg.uid   != null ? { uid   = cfg.uid }   : {},
      cfg.gecos != null ? { gecos = cfg.gecos } : {},
      cfg.sudo  != null ? { sudo  = cfg.sudo }  : {},
      length(cfg.groups) > 0 ? { groups = cfg.groups } : {},
      length(cfg.ssh_authorized_keys) > 0 ? {
        ssh_authorized_keys = [
          for key_path in cfg.ssh_authorized_keys :
          data.sops_file.secrets.data[key_path]
        ]
      } : {}
    )
  ]
}

# -----===== SOPS FILE CONFIGURATION =====----- #
data "sops_file" "secrets" {
  source_file = "${path.module}/../virtual-machines.sops.yaml"
}
