variable "managed_existing_vms" {
  type = map(object({
    vm_name              = string
    cpu                  = number
    memory_mb            = number
    disk0_size_gb        = number
    network_name         = string
    network_adapter_type = string
    datastore            = string
    resource_pool_path   = string
    folder               = string
    guest_id             = string
    firmware             = string
    scsi_type            = string
  }))
  description = "Existing VMs to be managed with Terraform after import"
  default     = {}
}

variable "existing_vm_snapshot_enabled" {
  type        = bool
  description = "Create pre-change snapshots for imported existing VMs"
  default     = false
}

variable "existing_vm_snapshot_name" {
  type        = string
  description = "Snapshot name for Terraform-managed existing VMs"
  default     = "pre-change"
}

variable "template_deployments" {
  type = map(object({
    vm_name              = string
    template_name        = string
    cpu                  = number
    memory_mb            = number
    disk_gb              = number
    network_name         = string
    folder               = optional(string)
    domain               = optional(string)
    network_adapter_type = optional(string)
    customization_ipv4   = optional(bool, false)
    static_ipv4_address  = optional(string, "")
    static_ipv4_netmask  = optional(number, 0)
    ipv4_gateway         = optional(string, "")
  }))
  description = "VMs to deploy from template"
  default     = {}
}

variable "ova_deployments" {
  type = map(object({
    vm_name              = string
    local_ovf_path       = string
    cpu                  = number
    memory_mb            = number
    network_name         = string
    folder               = optional(string)
    network_adapter_type = optional(string)
    disk_provisioning    = string
    ip_protocol          = string
    ip_allocation_policy = string
  }))
  description = "VMs to deploy from OVA/OVF"
  default     = {}
}

variable "iso_deployments" {
  type = map(object({
    vm_name                    = string
    guest_id                   = string
    cpu                        = number
    memory_mb                  = number
    disk_gb                    = number
    network_name               = string
    folder                     = optional(string)
    network_adapter_type       = optional(string)
    os_iso_path                = string
    answer_file_iso_path       = optional(string)
    firmware                   = optional(string, "efi")
    scsi_type                  = optional(string, "pvscsi")
    boot_delay_ms              = optional(number, 10000)
    boot_retry_enabled         = optional(bool, true)
    boot_order                 = optional(list(string), ["cdrom", "disk", "ethernet"])
    wait_for_guest_net_timeout = optional(number, 0)
  }))
  description = "VMs to deploy from ISO, optionally with a second answer-file ISO for unattended installs"
  default     = {}
}
