# Deployment Guide

![First run checklist](../screenshots/04-first-run-checklist.svg)

For a gentler introduction to the repository layout and command flow, start with `docs/beginner-walkthrough.md`.

## Prerequisites

- Terraform `>= 1.6`
- Access to vCenter at `192.168.1.10`
- A vSphere account with permission to read inventory objects and create or modify VMs
- At least one of the following source artifacts:
  - a golden VM template for `template_deployments`
  - an OVA or OVF package for `ova_deployments`
  - an operating system ISO for `iso_deployments`

## Step 1: Copy the example variable files

```sh
cd terraform
cp terraform.tfvars.example terraform.tfvars
cp vm-lifecycle.auto.tfvars.example vm-lifecycle.auto.tfvars
```

## Step 2: Fill in environment-wide settings

Edit `terraform/terraform.tfvars` and set:

- `vsphere_server`
- `vsphere_user`
- `vsphere_password`
- `datacenter`
- `cluster`
- `datastore`
- `vm_folder`
- `vm_domain`
- `dns_servers`

## Step 3: Define the machines you want to provision

Edit `terraform/vm-lifecycle.auto.tfvars` and populate any combination of:

- `template_deployments`
- `ova_deployments`
- `iso_deployments`
- `managed_existing_vms`

Use only the maps you need. Empty maps are valid.

## Step 4: Initialize Terraform

```sh
cd terraform
terraform init
```

## Step 5: Format and validate the configuration

```sh
terraform fmt
terraform validate
```

If `terraform validate` reports provider download issues, rerun `terraform init` after confirming network access to the Terraform registry.

## Step 6: Review the execution plan

```sh
terraform plan -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
```

Review:

- the machine names to be created or changed
- the template, OVA, or ISO source paths
- folder and portgroup selections
- any imported VM changes and snapshot creation

## Step 7: Apply the build

```sh
terraform apply -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
```

## Step 8: Review outputs

```sh
terraform output
```

Useful outputs include:

- `template_deployment_vm_names`
- `template_deployment_vm_ips`
- `ova_deployment_vm_names`
- `iso_deployment_vm_names`
- `managed_existing_vm_ids`

## Step 9: Validate the guest operating systems

Choose the validation method that fits the guest type:

- Template clones: check guest customization and verify the reported IP address.
- OVA imports: confirm the appliance booted and passed its own first-boot checks.
- ISO builds: verify the unattended installer completed or finish the installation from the VM console.

## Step 10: Re-run safely for changes

Make changes to the variable files and repeat:

```sh
terraform plan -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
terraform apply -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
```

For import-based day-2 management or deeper ISO workflows, continue with `docs/vm-lifecycle-automation.md` and `docs/iso-installation-guide.md`.
