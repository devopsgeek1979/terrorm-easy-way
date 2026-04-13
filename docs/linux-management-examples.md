# Provisioning Examples

## Example 1: Standard Linux web tier from template

Use `template_deployments` when you already maintain a hardened template.

```hcl
template_deployments = {
  web01 = {
    vm_name            = "web-template-01"
    template_name      = "rhel9-golden-template"
    cpu                = 2
    memory_mb          = 4096
    disk_gb            = 80
    network_name       = "VM Network"
    customization_ipv4 = false
  }
}
```

## Example 2: Ubuntu install from ISO with autoinstall seed media

Use `iso_deployments` with two ISOs:

- installer ISO through `os_iso_path`
- cloud-init seed ISO through `answer_file_iso_path`

```hcl
iso_deployments = {
  ubuntu01 = {
    vm_name              = "ubuntu-iso-01"
    guest_id             = "ubuntu64Guest"
    cpu                  = 2
    memory_mb            = 4096
    disk_gb              = 80
    network_name         = "VM Network"
    os_iso_path          = "[Datastore01] iso/ubuntu-24.04-live-server-amd64.iso"
    answer_file_iso_path = "[Datastore01] iso/ubuntu-autoinstall-cidata.iso"
  }
}
```

## Example 3: Existing VM under Terraform control

Use `managed_existing_vms` when a VM already exists but you want Terraform to own future changes.

```hcl
managed_existing_vms = {
  linux01 = {
    vm_name              = "legacy-linux-01"
    cpu                  = 4
    memory_mb            = 8192
    disk0_size_gb        = 100
    network_name         = "VM Network"
    network_adapter_type = "vmxnet3"
    datastore            = "Datastore01"
    resource_pool_path   = "Cluster01/Resources"
    folder               = "Terraform-Managed"
    guest_id             = "rhel9_64Guest"
    firmware             = "efi"
    scsi_type            = "pvscsi"
  }
}
```

Import it with:

```sh
cd terraform
terraform import 'vsphere_virtual_machine.managed_existing["linux01"]' '/DC1/vm/Terraform-Managed/legacy-linux-01'
```
