
# Terraform-Only VMware vSphere Provisioning

This repository provisions VMware vSphere machines only with Terraform. It supports four machine workflows from a single codebase:

- template-based cloning for standard server builds
- OVA or OVF import for packaged appliances
- ISO-based provisioning for fresh operating system installs
- day-2 management of existing VMs after Terraform import

The reference vCenter used in the examples is `192.168.1.10`.

## Repository Structure

- `terraform/`: provider config, reusable variables, and machine definitions
- `docs/`: architecture, deployment steps, ISO installation guide, security baseline, and runbooks
- `screenshots/`: beginner-friendly visual walkthrough artifacts for the repo and workflows
- `observability/`: optional example monitoring assets for guest VMs

## What Changed

- Removed all Ansible and AWX content from the workflow
- Simplified the repository so Terraform is the only provisioning tool
- Promoted ISO installs into the main provisioning model
- Added step-by-step guides for standard deployments and unattended ISO installs

## Files To Edit

Before running Terraform, update these files with your own environment values:

- `terraform/terraform.tfvars`
- `terraform/vm-lifecycle.auto.tfvars`

At minimum, set:

- `vsphere_server`
- `vsphere_user`
- `vsphere_password`
- `datacenter`
- `cluster`
- `datastore`
- `vm_folder`
- machine definitions under `template_deployments`, `ova_deployments`, `iso_deployments`, or `managed_existing_vms`

## Quick Start

If you are new to Terraform, open `docs/beginner-walkthrough.md` first and use the visual aids below while you follow the steps.

![Repository overview](screenshots/01-repository-overview.svg)

![Terraform workflow](screenshots/02-terraform-workflow.svg)

1. Copy the example variable files.
2. Fill in vCenter credentials and machine definitions.
3. Initialize Terraform.
4. Run a plan.
5. Apply the build.
6. Review outputs for created machine names and discovered IPs.

```sh
cd terraform
cp terraform.tfvars.example terraform.tfvars
cp vm-lifecycle.auto.tfvars.example vm-lifecycle.auto.tfvars
terraform init
terraform plan -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
terraform apply -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
terraform output
```

## ISO-Based Installation

![ISO installation flow](screenshots/03-iso-install-flow.svg)

The ISO workflow supports attaching:

- an operating system installer ISO through `os_iso_path`
- an optional second ISO through `answer_file_iso_path`

Use the second ISO for unattended installation assets such as:

- RHEL or Rocky Linux Kickstart on an `OEMDRV` volume
- Ubuntu Autoinstall `user-data` and `meta-data` on a `CIDATA` volume
- Windows unattended media if your guest process expects a second installer disk

See `docs/iso-installation-guide.md` for the full step-by-step process.

## Documentation

- `docs/beginner-walkthrough.md`
- `docs/deployment-guide.md`
- `docs/iso-installation-guide.md`
- `docs/vm-lifecycle-automation.md`
- `docs/architecture.md`
- `docs/failure-runbooks.md`
- `docs/security-baseline.md`
- `docs/linux-management-examples.md`

## Make Targets

```sh
make tf-init
make tf-fmt
make tf-validate
make tf-plan-all
make tf-apply-all
make tf-output
```
