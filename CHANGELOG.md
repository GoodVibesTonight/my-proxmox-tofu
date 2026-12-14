# Changelog

## [unreleased] - (DD/MM/YYYY)

### Added

### Changed

### Removed

### Documentation

## [unreleased] - (DD/MM/YYYY)

### Added

- `virtual-machines/` directory under opentofu.
- `config/cloud-init/` directory for storing cloud-init snippet files, used in virtual machine deployments.
- `meta-data.tpl` file storing information regarding the virtual machine being deployed.
- `network-config.tpl` file storing the network configuration for the virtual machine being deployed.
- `user-data.tpl` file storing the primary configuration file for the virtual machine being deployed.
- `resources` directory for storing the configuration of the environments / resources being deployed.
- `vm1.tfvars` file containing the configuration for vm1.
- `vm2.tfvars` file containing the configuration for vm2.
- `vm3.tfvars` file containing the configuration for vm3.
- `terraform/` directory for storing all of the necessary opentofu files for virtual machine deployments.
- `backend.tf` file
- `backups.tf` file
- `firewall.tf` file
- `main.tf` file
- `outputs.tf` file
- `providers.tf` file
- `variables.tf` file
- `vm.tf` file
- `.sops.yaml` file
- `virtual-machines.sops.yaml` file
- `tofu.sh` file

## [v0.0.1] - (14/12/2026)

### Added

- `LICENSE` file.
- `CHANGELOG.md` file.
- `CONTRIBUTORS.md` file.
- `.github/` directory
- `CODE_OF_CONDUCT.md` file.
- `CONTRIBUTING.md` file.
- `PULL_REQUEST_TEMPLATE.md` file.
- `SECURITY.md` file.
- `ISSUE_TEMPLATE/` directory
- `workflows/` directory
- `release.yml` file.
- `tofu-cicd.yml` file.

### Changed

- `.gitignore` to prevent tfvars files from being ignored.

### Documentation

- Updated `README.md` file with project specific notes and skeleton for future commits.

## [v0.0.0] - (27/11/2026)

### Initalized

- Created `my-proxmox-tofu` project
