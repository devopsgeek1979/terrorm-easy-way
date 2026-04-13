output "managed_existing_vm_ids" {
  description = "IDs for imported VMs managed by Terraform"
  value       = { for key, vm in vsphere_virtual_machine.managed_existing : key => vm.id }
}

output "managed_existing_snapshot_ids" {
  description = "Snapshot IDs created before day-2 changes"
  value       = { for key, snapshot in vsphere_virtual_machine_snapshot.managed_existing_prechange : key => snapshot.id }
}

output "template_deployment_vm_names" {
  description = "Names for VMs deployed from templates"
  value       = { for key, vm in vsphere_virtual_machine.from_template : key => vm.name }
}

output "template_deployment_vm_ips" {
  description = "IPs for VMs deployed from template"
  value       = { for key, vm in vsphere_virtual_machine.from_template : key => vm.default_ip_address }
}

output "ova_deployment_vm_names" {
  description = "Names for VMs deployed from OVA or OVF"
  value       = { for key, vm in vsphere_virtual_machine.from_ova : key => vm.name }
}

output "ova_deployment_vm_ids" {
  description = "IDs for VMs deployed from OVA"
  value       = { for key, vm in vsphere_virtual_machine.from_ova : key => vm.id }
}

output "iso_deployment_vm_names" {
  description = "Names for VMs deployed from ISO"
  value       = { for key, vm in vsphere_virtual_machine.from_iso : key => vm.name }
}

output "iso_deployment_vm_ids" {
  description = "IDs for VMs deployed from ISO"
  value       = { for key, vm in vsphere_virtual_machine.from_iso : key => vm.id }
}
