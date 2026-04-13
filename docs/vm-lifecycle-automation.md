# VM Lifecycle Automation

This guide covers the Terraform-only lifecycle workflows in this repository:

- new machine deployment from template
- appliance import from OVA or OVF
- ISO-based installation with optional unattended seed media
- snapshot-first day-2 management of imported VMs

## 1. Manage existing VMs with Terraform

Populate `managed_existing_vms` in `terraform/vm-lifecycle.auto.tfvars` with the exact properties of each machine you want Terraform to own after import.

Example import command:

```sh
cd terraform
terraform import 'vsphere_virtual_machine.managed_existing["linux01"]' '/DC1/vm/Terraform-Managed/legacy-linux-01'
```

If you want Terraform to create a protective snapshot before changes, set:

```hcl
existing_vm_snapshot_enabled = true
existing_vm_snapshot_name    = "pre-change-20260413"
```

Then run:

```sh
terraform plan -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
terraform apply -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
```

## 2. Deploy new VMs from a template

Use `template_deployments` for standard server provisioning.

Typical fields:

- `vm_name`
- `template_name`
- `cpu`
- `memory_mb`
- `disk_gb`
- `network_name`
- optional `folder`
- optional `domain`
- optional static IPv4 customization settings

Terraform clones the template, adjusts compute sizing, and applies guest customization when `customization_ipv4 = true`.

## 3. Deploy appliances from OVA or OVF

Use `ova_deployments` when a vendor ships a packaged virtual appliance.

Typical fields:

- `vm_name`
- `local_ovf_path`
- `cpu`
- `memory_mb`
- `network_name`
- `disk_provisioning`
- `ip_protocol`
- `ip_allocation_policy`

Terraform imports the appliance directly into vSphere and maps the appliance network onto the target portgroup.

## 4. Deploy fresh operating systems from ISO

Use `iso_deployments` when you want to create a VM from scratch and boot an installer ISO.

Required fields:

- `vm_name`
- `guest_id`
- `cpu`
- `memory_mb`
- `disk_gb`
- `network_name`
- `os_iso_path`

Optional fields for unattended installs:

- `answer_file_iso_path`
- `boot_delay_ms`
- `boot_retry_enabled`
- `boot_order`
- `wait_for_guest_net_timeout`

The repository attaches the installer ISO as the first CD-ROM and, when provided, attaches the answer-file ISO as a second CD-ROM.

## 5. Plan and apply all lifecycle changes

```sh
cd terraform
terraform plan -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
terraform apply -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
```

## 6. Review outputs after apply

```sh
terraform output template_deployment_vm_ips
terraform output ova_deployment_vm_ids
terraform output iso_deployment_vm_ids
terraform output managed_existing_snapshot_ids
```

## 7. Notes for ISO unattended installs

Terraform can attach media and build the VM shell, but the guest installer must know how to consume the answer file automatically.

Common patterns:

- RHEL-family: Kickstart file on a second ISO with label `OEMDRV`
- Ubuntu: `user-data` and `meta-data` on a second ISO with label `CIDATA`
- Windows: answer file media or other vendor-supported unattended mechanism

See `docs/iso-installation-guide.md` for the complete ISO workflow.
