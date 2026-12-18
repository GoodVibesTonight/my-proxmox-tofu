#cloud-config

# Proxmox configuration #
manage_etc_hosts: localhost

# VM configuration #
hostname: ${hostname}
local-hostname: ${hostname}
fqdn: ${hostname}.${domain_name}
timezone: ${timezone}

# User configuration #
users:
${yamlencode(users)}

# User SSH access #
ssh_pwauth: false

# Package configuration #
package_update: true
package_upgrade: true
package_reboot_if_required: true

# Base Package installation #
packages:
  - git
  - age
  - qemu-guest-agent
  - unattended-upgrades

# Writing files #
write_files:
  - path: /etc/ssh/sshd_config.d/10-cloud-init.conf
    content: |
      Port 2222
      PermitRootLogin no
      PasswordAuthentication no
      KbdInteractiveAuthentication no
      UsePAM yes

  - path: /etc/apt/apt.conf.d/20-auto-upgrades
    permissions: "0644"
    content: |
      APT::Periodic::Update-Package-Lists "1";
      APT::Periodic::Unattended-Upgrade "1";

# Cloud-init runtime #
runcmd:
  - 'echo "cloud-init: beginning runtime"'

  - apt update
  - apt upgrade -y

  - locale-gen en_US.UTF-8
  - update-locale LANG=en_US.UTF-8

  - systemctl enable --now qemu-guest-agent

# Final message #
final_message: "cloud-init: has completed for ${hostname}! See the log(s) for more detail."
