# Architecture

## Target Topology

- vCenter: `192.168.1.10`
- Terraform operator workstation: macOS, Linux, or Windows with Terraform installed
- vSphere targets: machines provisioned from templates, OVA packages, or installer ISOs
- Optional existing estate: imported VMs managed through Terraform state

## Logical Flow

1. Terraform authenticates to vCenter with the `hashicorp/vsphere` provider.
2. Shared data sources resolve the datacenter, cluster, and default datastore.
3. Machine definitions in `vm-lifecycle.auto.tfvars` determine which deployment mode runs.
4. Template deployments clone hardened images and optionally apply guest customization.
5. OVA deployments import packaged appliances directly into the cluster.
6. ISO deployments create VM shells, attach installer media, and optionally attach an unattended answer-file ISO.
7. Imported VMs can receive snapshot protection and day-2 hardware changes under Terraform management.

## Deployment Modes

- `template_deployments`: standard server provisioning from a known-good template
- `ova_deployments`: appliance provisioning from an OVA or OVF package
- `iso_deployments`: fresh operating system installation from ISO media
- `managed_existing_vms`: existing machines imported into Terraform for lifecycle control

## Networking

- Terraform to vCenter API: HTTPS/TCP `443`
- Operator to guest VMs: whatever your OS validation workflow requires, commonly SSH/TCP `22` or RDP/TCP `3389`
- Guest monitoring: optional node or agent exporters depending on your observability stack

## ISO Automation Model

The ISO workflow uses two virtual CD-ROM devices when needed:

- the first CD-ROM mounts the operating system installer ISO
- the second CD-ROM mounts unattended install assets, such as Kickstart or cloud-init seed media

This keeps the repository Terraform-only while still supporting unattended installs when the guest installer can auto-discover its answer files.
