# =========================================== #
#    VIRTUAL MACHINES - OPENTOFU VARIABLES    #
# =========================================== #

# -----===== NODE CONFIGURATION =====----- #
variable "node_name" {
  description = "Proxmox node name"
  type        = string
  default     = "NODE_NAME_GOES_HERE"
}

variable "storage_pool" {
  description = "Storage pool for disks"
  type        = string
}

variable "bridge" {
  description = "Network bridge"
  type        = string
  default     = "NETWORK_BRIDGE_GOES_HERE"
}

variable "dns_servers" {
  description = "DNS servers"
  type        = list(string)
  default     = ["1.1.1.1"]
}

variable "domain_name" {
  description = "Domain name for resources"
  type        = string
  default     = "DOMAIN_NAME_GOES_HERE"
}

# -----===== VM CONFIGURATION =====----- #
variable "vm_id" {
  description = "VM ID number"
  type        = number
  default     = null
}

variable "vm_name" {
  description = "VM name"
  type        = string
  default     = null
}

variable "vm_description" {
  description = "Description for the instance"
  type        = string
  default     = ""
}

variable "vm_ip_address" {
  description = "VM IP address with CIDR"
  type        = string
  default     = null
}

variable "vm_gateway" {
  description = "VM gateway"
  type        = string
  default     = null
}

variable "vm_vlan_id" {
  description = "VM VLAN ID"
  type        = number
  default     = null
}

variable "vm_maximum_memory" {
  description = "Maximum VM memory in MB"
  type        = number
  default     = null
}

variable "vm_minimum_memory" {
  description = "Minimum memory in MB for ballooning, 0 to disable"
  type        = number
  default     = 0
}

variable "vm_cores" {
  description = "VM CPU cores"
  type        = number
  default     = null
}

variable "vm_sockets" {
  description = "VM CPU sockets"
  type        = number
  default     = null
}

variable "vm_disk_size" {
  description = "VM disk size in GB"
  type        = number
  default     = null
}

variable "vm_template_id" {
  description = "Template ID to clone from"
  type        = number
  default     = 9999 #TEMPLATE_ID_GOES_HERE
}

variable "vm_tags" {
  description = "VM tags"
  type        = list(string)
  default     = []
}

variable "vm_pool_id" {
  description = "VM pool ID"
  type        = string
  default     = "VM_POOL_ID_GOES_HERE"
}

# -----===== FIREWALL =====----- #
variable "firewall_enabled" {
  description = "Enable firewall on VM"
  type        = bool
  default     = true
}

variable "firewall_group" {
  description = "Proxmox firewall security group to apply to VM"
  type        = string
  default     = ""
}

# -----===== BACKUPS =====----- #
variable "backup_schedule" {
  type    = string
  default = "BACKUP_SCHEDULE_GOES_HERE"
}

variable "backup_mailto" {
  type    = list(string)
  default = ["EMAIL_ADDRESS_GOES_HERE"]
}

# -----===== USERS =====----- #
variable "users" {
  type = map(object({
    uid                 = optional(number)
    gid                 = optional(number)
    shell               = optional(string, "/bin/bash")
    gecos               = optional(string)
    groups              = optional(list(string), [])
    sudo                = optional(string)
    lock_passwd         = optional(bool, true)
    ssh_authorized_keys = optional(list(string), [])
  }))
  default = {}
}

# -----===== MISC =====----- #
variable "timezone" {
  description = "Timezone configuration for resources"
  type        = string
  default     = "PREFERRED_TIMEZONE_GOES_HERE"
}
