# OpenTofu - Virtual Machines

## Prerequisites

As I have outlined within other files for this repo, I have tried to generalize the prerequesites for getting started to make the IaC (Infrastructure-as-Code) transition as easy as possible. However, Proxmox 9.X is pretty much required, so if you haven't updated, now is the time!

### Install OpenTofu

I won't go into this one too much, because it will depend on your OS, but just look at the official [OpenTofu Website](https://opentofu.org/) for more information.

### Define Your Configurations!

Throughout this section of the project, in the `resources` and `terraform` folder, you will need to define your configuration(s). 

1. To start, go into `providers.tf` and fill out your Proxmox node or cluster information. This includes, your SSH username and private key file location (that has ssh access to your proxmox node or cluster) along with your node connection information. Just a heads-up, this will NOT use your SSH config file, so you will have to define them in the project. 

```hcl
ssh {
    username = "PROXMOX_USERNAME"
    private_key = file("~/.ssh/PRIVATE_KEY_FILE_NAME")

    node {
        name = "NODE_NAME"
        address = "FQDN_FOR_NODE"
        port = PORT_NUMBER_GOES_HERE
    }
}
```

Also, worth mentioning here, if you have a different secrets management solution (whatever that may be), you will need to replace the SOPS pieces - it should mostly be 1-for-1 though. No matter how you do it, just don't put anything that would be a secret value, in plain text. For more information, see the `Secrets Management` section. 

2. Next, go into the `variables.tf` file and begin defining your default values. Not going to too much into this one, as they are mostly self-explainatory. All I will say, is when setting a default, try to think of a value that would "make sense" across your VM deployments. For example, maybe don't set the default value of your virtual disk to 50PB (unless you have that much space, Mr. Moneybags).

3. The semi-final item, is defining your virtual machines configurations. Currently, you define them as their own individual .tfvars files. While this does sort of violate the DRY (Don't Repeat Yourself) mindset I have tried to adhere to with this project. I have outlined some reasons for this under the `Contextual Information` section.

```
# -----===== VM CONFIGURATION =====----- #
vm_id          = 100
vm_name        = "vm"
vm_tags        = ["tag1", "tag2", "tag3"]
vm_description = "Proxmox VM"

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
vm_disk_size = 1000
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
```

### Secrets Management

A big prerequisite, is secrets management. Obviously, every homelab will have a different approach to this, hell you might even just say f*ck it, and put everything in plain text .env file (please don't). This is just what I have setup, that works for me, AND it is semi-safe to commit to a repo - as long as, AI doesn't figure out how to break encryption, but then again, the banks would be screwed too so... oh well.

 - `.sops.yaml` defines the public age keys you will use for decrypting your secrets file
 - `virtual-machines.sops.yaml` is the secrets file that you win use your age keys to decrypt

With some magic to make it work, in the main.tf file:
```hcl
data "sops_file" "secrets" {
  source_file = "${path.module}/../virtual-machines.sops.yaml"
}
```

Pretty much all you need to do is...

Generate your age keys:
```bash
mkdir -p ~/.config/sops/age
age-keygen -pq -o ~/.config/sops/age/keys.txt # Generates post-quantum keys
```

Put the public key in the `.sops.yaml` file:
```bash
vim .sops.yaml
```

Encrypt the file with your new (private) age key:
```bash
sops encrypt -i file.yaml
```

Voila! Step 1, is down, now you can run `sops edit file.yml` and start filling in your secrets. Like I said, this is semi-safe to commit, as it is encrypted. The key generation command provided above should be post-quantum, but with AI (or a 3-letter agency), you never truly know.

## Contextual Information

The way the virtual machine opentofu backend is currently constructed focuses on establishing each "resource" as it's own seperate environment. This has some pros and cons, one of which, is the semi-required `tofu.sh` wrapper script. 

This is because it maps (what would be) each environment as a specific virtual machine resource, allowing for seperation of resource management. Which is great, because that means you can essentially deploy changes incrementally, and don't risk applying a change to EVERY VM without testing it against one first, if you were to put them in a map. 

There are valid reasons to pick this deployment model (like how I am doing it) vs using a map of resources to deploy - this is just what I run live in my homelab. Eventually, I will get around to defining another version of this that uses a map or maybe combine the current resource definitions and maps for blue / green deployments. This is just basically v1.0.0, improvements will come soon(TM).

## Deployments

Now for the fun stuff! If you have everything you need defined, I have listed a couple of steps for running your first deployment.

### Step 1

Confirm that you have updated the project files to match the configuration you wish to deploy - refer to the `Prerequisites` section.

### Step 2

Run the `tofu.sh` script!

If you want to know how to use it, run the following command via the script:

```bash
./tofu.sh
```

This should output the necessary usage information with the values to pass, but basically, you will just pass the name of the tfvars file, and the command you want to run - plan, apply, destroy, etc.

Basic example of a deployment command is:

```bash
./tofu.sh development apply
```

I would put an example of the output from that command, but that would be really long, so just trust me bro. As long as you see this, you should be good, but it won't catch issues with your Proxmox account permissions so keep that in-mind.

```
Do you want to perform these actions?
  OpenTofu will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes
```

### Step 3

Review the output of the script, it (more specifically OpenTofu) will tell you if there are any issues. If you hit anything related to permissions, unknown host, etc. review your PAM token permissions, PVE account permissions, or your provider configuration. 

Ideally, you should see something like below:

```
Apply complete! Resources: 7 added, 0 changed, 0 destroyed.

Outputs:

firewall_rule_security_group = "development"
firewall_security_group = "development"
meta_data_file_id = "local-btrfs:snippets/meta-data-development.yaml"
network_data_file_id = "local-btrfs:snippets/network-config-development.yaml"
user_data_file_id = "local-btrfs:snippets/user-data-development.yaml"
vm_backup_jobs = [
  "development-daily",
]
vm_firewall_options = {
  "enabled" = true
  "input_policy" = "DROP"
  "output_policy" = "ACCEPT"
  "vm_id" = 200
}
vm_id = 200
vm_ip_address = tolist([
  tolist([
    "127.0.0.1",
  ]),
  tolist([
    "10.1.60.20",
  ]),
])
vm_name = "development"
```

If you still have issues, see the `Troubleshooting` section below. I will try to keep it as comprehensive as possible, but some errors you may just need to figure out yourself.

## Troubleshooting

Can't connect to VMs or Proxmox? Builds failing? Errors never before seen by man?

**"skill issue"**

In all honesty, I will lay out some possibly "expected" issues you might hit, but your homelab might be radically different than mine so there is no telling what the issue could be. Nowadays, people will just say ask AI, but that takes away from the fun of spending HOURS (sometimes days) just to find out it was something really simple. Either way, I will put some hopefully helpful errors -> solutions below - good luck.
