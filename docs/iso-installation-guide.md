# ISO Installation Guide

![ISO installation flow](../screenshots/03-iso-install-flow.svg)

This guide shows how to provision a VM from ISO with Terraform and optionally make the installation unattended by attaching a second answer-file ISO.

## Supported Pattern

The `iso_deployments` map creates a VM with:

- CPU, memory, and disk sized by Terraform
- the target network attached in vSphere
- an installer ISO mounted from a datastore path
- an optional second ISO for Kickstart, cloud-init seed data, or other unattended install content

## Step 1: Upload the operating system ISO to vSphere

Upload your installer media to a datastore path, for example:

- `[Datastore01] iso/rhel-9.4-x86_64-dvd.iso`
- `[Datastore01] iso/ubuntu-24.04-live-server-amd64.iso`

## Step 2: Create unattended install media if needed

### RHEL or Rocky Linux Kickstart example

Create a folder containing `ks.cfg`, then build an ISO with the label `OEMDRV`.

```sh
mkdir -p seed-rhel
cp ks.cfg seed-rhel/
hdiutil makehybrid -iso -joliet -default-volume-name OEMDRV -o rhel9-kickstart-oemdrv.iso seed-rhel
```

Upload the resulting ISO to a datastore path such as `[Datastore01] iso/rhel9-kickstart-oemdrv.iso`.

### Ubuntu Autoinstall example

Create a folder containing `user-data` and `meta-data`, then build an ISO with the label `CIDATA`.

```sh
mkdir -p seed-ubuntu
cp user-data seed-ubuntu/
cp meta-data seed-ubuntu/
hdiutil makehybrid -iso -joliet -default-volume-name CIDATA -o ubuntu-autoinstall-cidata.iso seed-ubuntu
```

Upload the resulting ISO to a datastore path such as `[Datastore01] iso/ubuntu-autoinstall-cidata.iso`.

## Step 3: Define the ISO deployment in Terraform

Edit `terraform/vm-lifecycle.auto.tfvars`.

### RHEL example

```hcl
iso_deployments = {
  rhel01 = {
    vm_name              = "rhel-iso-01"
    guest_id             = "rhel9_64Guest"
    cpu                  = 2
    memory_mb            = 4096
    disk_gb              = 80
    network_name         = "VM Network"
    folder               = "Terraform-Managed"
    os_iso_path          = "[Datastore01] iso/rhel-9.4-x86_64-dvd.iso"
    answer_file_iso_path = "[Datastore01] iso/rhel9-kickstart-oemdrv.iso"
    boot_delay_ms        = 10000
    boot_order           = ["cdrom", "disk", "ethernet"]
  }
}
```

### Ubuntu example

```hcl
iso_deployments = {
  ubuntu01 = {
    vm_name              = "ubuntu-iso-01"
    guest_id             = "ubuntu64Guest"
    cpu                  = 2
    memory_mb            = 4096
    disk_gb              = 80
    network_name         = "VM Network"
    folder               = "Terraform-Managed"
    os_iso_path          = "[Datastore01] iso/ubuntu-24.04-live-server-amd64.iso"
    answer_file_iso_path = "[Datastore01] iso/ubuntu-autoinstall-cidata.iso"
    boot_delay_ms        = 15000
  }
}
```

## Step 4: Initialize and plan

```sh
cd terraform
terraform init
terraform plan -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
```

## Step 5: Apply the VM build

```sh
terraform apply -var-file=terraform.tfvars -var-file=vm-lifecycle.auto.tfvars
```

## Step 6: Watch the VM console

Open the VM console in vCenter and confirm:

- the VM boots from the mounted installer ISO
- the installer can see the second answer-file ISO when one is attached
- the unattended process starts, or the installer is ready for manual completion

## Step 7: Validate the completed install

After the OS finishes installing:

- confirm VMware Tools reports guest information
- verify the expected IP address or DHCP lease
- log in through SSH or the console
- remove the ISO entry from `iso_deployments` later if you do not want Terraform to keep installer media attached

## Troubleshooting

- If the VM does not boot from ISO, increase `boot_delay_ms` and keep `boot_order = ["cdrom", "disk", "ethernet"]`.
- If the installer ignores the answer-file ISO, verify the ISO volume label and file names.
- If the guest stalls waiting for manual input, confirm your operating system supports auto-discovery of unattended media.
- If you only need a manual install, omit `answer_file_iso_path` and complete the installation from the console.
