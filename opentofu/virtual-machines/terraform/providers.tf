# =========================================== #
#    VIRTUAL MACHINES - OPENTOFU PROVIDERS    #
# =========================================== #

# -----===== REQUIRED PROVIDERS =====----- #
terraform {
  required_version = ">=1.6.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">=0.66.0"
    }
    sops = {
      source  = "carlpett/sops"
      version = ">=0.7.0"
    }
  }
}

# -----===== PROXMOX PROVIDER CONFIGURATION =====----- #

# COMMENTED OUT TO AVOID GITHUB PIPELINE TOFU VALIDATION FAILURES #
# REMOVE THESE COMMENTS LOCALLY TO UTILIZE THIS VM PROJECT CODE   #

# provider "proxmox" {
#  endpoint  = data.sops_file.secrets.data["proxmox.url"]
#  api_token = data.sops_file.secrets.data["proxmox.token"]
#  insecure  = false
#  ssh {
#    username    = "PROXMOX_USERNAME"
#    private_key = file("~/.ssh/PRIVATE_KEY_FILE_NAME")
#
#    node {
#      name    = "NODE_NAME"
#      address = "FQDN_FOR_NODE"
#      port    = PORT_NUMBER
#    }
#  }
#}