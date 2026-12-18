# Changelog

## [unreleased] - (DD/MM/YYYY)

### Added

### Changed

### Removed

### Documentation

## [v0.1.0] - (DD/MM/YYYY)

### Added

- `virtual-machines/` directory under opentofu, storing all of the files for deploying virtual machines.
- `config/cloud-init/` directory for storing cloud-init snippet files, used in virtual machine deployments.
- `meta-data.tpl` file storing information regarding the virtual machine being deployed.
- `network-config.tpl` file storing the network configuration for the virtual machine being deployed.
- `user-data.tpl` file storing the primary configuration file for the virtual machine being deployed.
- `resources` directory for storing the configuration of the environments / resources being deployed.
- `vm1.tfvars` file containing the configuration for vm1.
- `vm2.tfvars` file containing the configuration for vm2.
- `vm3.tfvars` file containing the configuration for vm3.
- `terraform/` directory for storing all of the necessary opentofu files for virtual machine deployments.
- `backend.tf` file, specifying the backend for OpenTofu states, intentionally left blank to be supplied by the `tofu.sh` shell script.
- `backups.tf` file, defining the backup jobs for each virtual machine.
- `firewall.tf` file, defining the firewall configurations for each virtual machine deployed.
- `main.tf` file, containing locals and data blocks for pulling in secrets and passing them into the `users` map.
- `outputs.tf` file, defining the project outputs and the information pull from each file.
- `providers.tf` file, specifying the provider configuration used by OpenTofu.
- `variables.tf` file, defining the variables used in this project.
- `vm.tf` file for specifically deploying the virtual machines defined in the .tfvars configuration files.
- `.sops.yaml` configuration file for encrypted sops files, using age keys.
- `virtual-machines.sops.yaml` **unencrypted** secrets file for deployments.
- `tofu.sh` shell script file for deployment support.

### Changed

- `LICENSE` file with new name.
- `CONTRIBUTORS.md` file to use new GitHub username.
- `PULL_REQUEST_TEMPLATE.md` with new template for future pull requests.

### Documentation

- `CHANGELOG.md` with changes for v0.1.0 release of the project.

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
