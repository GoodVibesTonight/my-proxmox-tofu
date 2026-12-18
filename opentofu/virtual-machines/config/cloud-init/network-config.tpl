# server network-config
version: 2
ethernets:
  enp6s18:
    dhcp4: false
    addresses:
      - ${vm_ip_address}
    routes:
      - to: default
        via: ${vm_gateway}
    nameservers:
      addresses:
        - ${vm_gateway}