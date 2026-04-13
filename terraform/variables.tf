variable "vsphere_server" {
  type        = string
  description = "vCenter endpoint"
  default     = "192.168.1.10"
}

variable "vsphere_user" {
  type        = string
  description = "vCenter username"
}

variable "vsphere_password" {
  type        = string
  description = "vCenter password"
  sensitive   = true
}

variable "allow_unverified_ssl" {
  type        = bool
  description = "Allow self-signed vCenter cert"
  default     = true
}

variable "datacenter" {
  type        = string
  description = "vSphere datacenter name"
}

variable "cluster" {
  type        = string
  description = "vSphere compute cluster name"
}

variable "datastore" {
  type        = string
  description = "vSphere datastore name"
}

variable "vm_folder" {
  type        = string
  description = "Default VM folder used when a deployment entry does not set its own folder"
  default     = ""
}

variable "vm_domain" {
  type        = string
  description = "Default DNS domain used for template customization when not overridden"
  default     = "example.internal"
}

variable "dns_servers" {
  type        = list(string)
  description = "Guest DNS servers"
  default     = ["8.8.8.8", "1.1.1.1"]
}

variable "network_adapter_type" {
  type        = string
  description = "Default VM NIC adapter type"
  default     = "vmxnet3"
}
