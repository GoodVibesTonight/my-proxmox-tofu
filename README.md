# My Proxmox OpenTofu

Does your proxmox server look a little "custom"?

> Yeah... so what, it's a homelab?

When you gander at your proxmox node or cluster, do you feel a pang of fear? 

> Maybe... because, what if I had to rebuild the ENTIRE thing? That would take hours, if not DAYS!

Well, first backups, and I do mean ones you have tested, hopes and prayers do not count.

Next is defining almost EVERYTHING in IaC (Infrastructure as Code)! I know, I know - why would I spend so much time setting all of that up, for what? Well, remember that pang of fear? That goes away once you have this running, because at that point, you are ITCHING to just blow away your entire homelab... like a rabid animal! Then you can watch it rebuild, while you grab a coffee (data not included)! 

Either way, with this project, I can show you everything I have cobbled together with the knowledge that I am running it myself. Your Proxmox server will become immortal, unkillable, and most importantly... version controlled. 

My tofu is strong, and soon, your's will be too!

## IMPORTANT NOTES

### PROJECT DEVELOPMENT

Obviously, from the name of this project, the primary focus for development is under the assumption you will be using [OpenTofu](https://opentofu.org/). 

You may notice that currently, a lot of files still use Terraform specific designations (*.tf, terraform directories, etc.) This is by sort-of by design, as OpenTofu functions as a drop-in replacement for Terraform. 

However, as time goes on, there may be specific functions or features that will begin to differ between the projects. At which point, I may have to switch things over to **only** use OpenTofu designations. If you depend on Terraform always being supported, then this project may not be for you. Of course, you are more than welcome to fork my project, and expand / continue support for Terraform.

In the future, I may make a project that replicates my work but specifically under Terraform, should this possibility become reality. I fully support FOSS (hence the MIT license), and do not wish to dedicate my time to supporting a company that does not support the community that helped build it. So, I just want to make it clear, that this project is OpenTofu first. 

### BPG/PROXMOX PROVIDER

The provider being used for this project `bpg/proxmox` is currently working on building new resources and data sources under the [Terraform Plugin Framework](https://developer.hashicorp.com/terraform/plugin/framework). The old resources are under the [Terraform SDKv2](https://developer.hashicorp.com/terraform/plugin/sdkv2), which is what the majority of this project uses. As progress is made towards the 1.0 release, I will work to update the resources defined here.

If you are thinking; "oh well, if it's still in development, then I will just wait for v1.0 to drop". Why wait? I fully believe with that 1.0 release, we will gain a lot more functionality than what is currently available to us. Here are some issues I am personally watching:
- [Proxmox VM Disk Resources and Attachments](https://github.com/bpg/terraform-provider-proxmox/issues/2890)
- [Creation of Standalone VM Disks](https://github.com/bpg/terraform-provider-proxmox/issues/1465)

My hope is that in the future when the `bpg/proxmox` provider reaches their v1.0 we may see the option for additional configurations; like building seperate virtual disks that aren't connected to VMs. Thus allowing you to transition your virtual machines to a more cattle-like setup, as opposed to pets.

## Prerequisites

Please read the: [Proxmox Terraform Documentation](https://bpg.sh/docs/)

That will outline some necessary pieces that you will need to setup, primarily being a PVE and PAM user. Your PVE user will need to have a FRESH minted API token for interacting with the Proxmox API. Your PAM user will need to have some option for accessing the Proxmox installation (I recommend the use of a key-pair, if using a password, reference it through SOPS or another secrets management solution) that you will define in your `providers.tf`. This is ONLY necessary if you wish to use the snippets feature, which would recommend as you get one step closer to an immutable VM setup. See the `IMPORTANT NOTES` above if you are interested in the future work involving this project. 

## Getting Started

I know you are excited to get started, but let's review some information that will help you understand how to fully utilize this project.

## Project Structure

Each subdirectory under `opentofu` is meant to exist as it's own complete project, with (almost) everything you need to get started. That is why you may see certain variables, or code blocks, duplicated in different folders. The list below ecapsulates the entire project structure as it stands:

```
my-proxmox-tofu/
├── .github/
|   ├──workflows/
|   |   ├──release.yml
|   |   └──tofu-cicd.yml
|   |
|   ├──ISSUE_TEMPLATE/
|   ├──CODE_OF_CONDUCT.md
|   ├──CONTRIBUTING.md
|   ├──PULL_REQUEST_TEMPLATE.md
|   └──SECURITY.md
|   
├── opentofu/
|   ├──infrastructure/
|   |   ├──terraform/
|   |   |   ├──backend.tf
|   |   |   ├──firewall.tf
|   |   |   ├──main.tf
|   |   |   ├──outputs.tf
|   |   |   ├──providers.tf
|   |   |   ├──proxmox-firewall.auto.tfvars
|   |   |   ├──proxmox-storage.auto.tfvars
|   |   |   ├──proxmox.tfvars
|   |   |   ├──storage.tf
|   |   |   └──variables.tf
|   |   ├──.sops.yaml
|   |   ├──infrastructure.sops.yaml
|   |   ├──README.md
|   |   └──tofu.sh
|   |
|   ├──linux-containers/
|   |   ├──config/
|   |   |   └──.gitkeep
|   |   ├──resources/
|   |   |   ├──lxc1.tfvars
|   |   |   ├──lxc2.tfvars
|   |   |   └──lxc3.tfvars
|   |   ├──terraform/
|   |   |   ├──backend.tf
|   |   |   ├──backups.tf
|   |   |   ├──firewall.tf
|   |   |   ├──lxc.tf
|   |   |   ├──main.tf
|   |   |   ├──outputs.tf
|   |   |   ├──providers.tf
|   |   |   └──variables.tf
|   |   ├──.sops.yaml
|   |   ├──linux-containers.sops.yaml
|   |   ├──README.md
|   |   └──tofu.sh
|   |
|   └──virtual-machines/
|       ├──config/
|       |   └──cloud-init/
|       |   |   ├──meta-data.tpl
|       |   |   ├──network-config.tpl
|       |   |   └──user-data.tpl
|       ├──resources/
|       |   ├──vm1.tfvars
|       |   ├──vm2.tfvars
|       |   └──vm3.tfvars
|       ├──terraform/
|       |   ├──backend.tf
|       |   ├──backups.tf
|       |   ├──firewall.tf
|       |   ├──vm.tf
|       |   ├──main.tf
|       |   ├──outputs.tf
|       |   ├──providers.tf
|       |   └──variables.tf
|       ├──.sops.yaml
|       ├──virtual-machines.sops.yaml
|       ├──README.md
|       └──tofu.sh
├── .gitignore
├── .opentofu-version
├── CHANGELOG.md
├── CONTRIBUTORS.md
├── LICENSE
└── README.md
```

- Infrastructure
- Virtual Machines
- Linux Containers

The main subdirectories of `opentofu/` seperate the boundaries of what each "project" seeks to accomplish. They are listed below for your reference.

### Proxmox Infrastructure

The infrastructure section focuses on the underlying Proxmox resources, which support your ability to deploy VMs or LXCs - think firewall groups, storage configurations, etc. This stands up almost everything that a VM might need when being built, like the firewall group, or storage target for the VM / LXC backup jobs.

For more information, see the `README.md` file contained in the infrastructure directory.

### Proxmox Virtual Machines

The virtual-machines section narrows the focus to deploying specific VMs, defined as their own seperate environments. This includes building almost all resources necessary for a VM to be created. However, there are some pieces that exist seperately. For example; the storage that is targeted by the VM / LXC for backups, is primarily defined in the infrastructure portion of this project.

For more information, see the `README.md` file contained in the virtual-machines directory.

### Proxmox Linux Containers

The linux-containers section narrows the focus to deploying specific LXCs, defined as their own seperate environments. This includes building almost all resources necessary for a LXC to be created. However, there are some pieces that exist seperately. For example; the storage that is targeted by the VM / LXC for backups, is primarily defined in the infrastructure portion of this project.

For more information, see the `README.md` file contained in the linux-containers directory.

## Contributors

I value code written by HUMAN hands. While I do use AI assistance - for troubleshooting, asking questions, or helping improve portions what I have written. The code in this project is primarily written by my own hands. I want to learn and understand what I am creating, not have everything done for me... because, at the end of the day, where is the fun in that?

For any future contributors, I only ask that you see the intrinsic value in something written by a human. AI is an amazing tool, but it should never be meant to replace us, only **help** improve what we do.

See [CONTRIBUTORS.md](CONTRIBUTORS.md) for a list of contributors to this project.

## References

- [OpenTofu](https://opentofu.org/)
- [Terraform / OpenTofu Provider for Proxmox VE](https://github.com/bpg/terraform-provider-proxmox)
- [Terraform / OpenTofu Provider for Proxmox VE Docs](https://bpg.sh/docs/)
