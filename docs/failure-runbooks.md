
# Failure Runbooks

This document provides first-response procedures for common issues in the Terraform-only vSphere workflow.

## 1. Terraform cannot reach vCenter

### vCenter Symptoms

- `terraform plan` fails during provider initialization or data-source lookup
- Errors mention authentication, TLS, DNS, or API reachability

### vCenter Checks

```sh
ping -c 4 192.168.1.10
nc -zv 192.168.1.10 443
```

Confirm the values in `terraform/terraform.tfvars` for:

- `vsphere_server`
- `vsphere_user`
- `allow_unverified_ssl`

### vCenter Recovery

- Correct credentials or SSO token source
- Validate that the vCenter certificate trust behavior matches `allow_unverified_ssl`
- Re-run `terraform init` and then `terraform plan`

## 2. Template deployment fails

### Template Symptoms

- Terraform cannot find `template_name`
- Guest customization errors occur during cloning

### Template Checks

- Verify the template exists in the target datacenter
- Confirm the template guest OS supports customization
- Check that `network_name` maps to an accessible portgroup

### Template Recovery

- Correct the `template_deployments` entry in `terraform/vm-lifecycle.auto.tfvars`
- Remove unsupported static IP settings if the guest customization spec is not valid for that OS

## 3. OVA import fails

### OVA Symptoms

- Terraform errors on `local_ovf_path`
- Appliance import starts but fails at network mapping or deployment time

### OVA Checks

- Confirm the OVA or OVF file exists at the workstation path
- Ensure the appliance expects the network label you map through `ovf_network_map`
- Check datastore free space in vCenter

### OVA Recovery

- Correct `local_ovf_path`
- Adjust the appliance network label if the vendor uses a non-default network name
- Retry with enough datastore capacity

## 4. ISO VM boots but does not install automatically

### ISO Symptoms

- VM powers on and stays at the installer menu
- OS installer cannot find its unattended answer files

### ISO Checks

- Confirm `os_iso_path` is correct and the ISO is visible in the datastore browser
- Confirm `answer_file_iso_path` is attached when using unattended installation
- Verify the seed ISO label and file layout match the guest installer expectations

### ISO Recovery

- Rebuild the answer-file ISO with the correct volume label
- Increase `boot_delay_ms` if the guest needs more time before booting
- Open the VM console to confirm whether the installer auto-discovers the second CD-ROM

## 5. Imported VM plan shows unexpected drift

### Drift Symptoms

- Terraform wants to replace or heavily modify an imported VM

### Drift Checks

- Compare the imported VM's real hardware settings with `managed_existing_vms`
- Confirm `guest_id`, `firmware`, `scsi_type`, datastore, and folder values are exact

### Drift Recovery

- Update `managed_existing_vms` so the Terraform configuration matches the current VM state
- Re-run `terraform plan` before applying any changes

## Incident Data To Capture

- The exact Terraform command used
- Full error output from the failed run
- The deployment key involved, such as `web01` or `rhel01`
- Relevant vCenter task or event logs
