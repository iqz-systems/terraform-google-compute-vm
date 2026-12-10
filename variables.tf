variable "project_region" {
  type        = string
  description = "The region where the resources will be created."
}

variable "instance_name" {
  type        = string
  description = "The name of the instance to be created."
}

variable "instance_zone" {
  type        = string
  description = "The zone in which the machine has to be created."
}

variable "machine_type" {
  type        = string
  default     = "e2-small"
  description = "The type of the machine to create. See https://cloud.google.com/compute/docs/machine-types."
}

variable "boot_disk_size" {
  type        = number
  default     = 20
  description = "The size in GB for the boot disk to be used for the instance."
}

variable "instance_image" {
  type = object({
    family  = string
    project = string
  })
  description = "The OS image details of the instance. See https://cloud.google.com/compute/docs/images/os-details#general-info. Either this or source_disk must be provided."
  default     = null
}

variable "source_disk" {
  type        = string
  description = "The name or self_link of the existing disk or disk image. To create an instance from a snapshot, first create a google_compute_disk from a snapshot and reference it here. Either this or instance_image must be provided."
  default     = null
}

variable "service_account_email" {
  type        = string
  description = "The email of the service account that will be associated with this instance."
}

variable "network_name" {
  type        = string
  default     = "default"
  description = "The network name to associate this vm with."
}

variable "subnetwork_name" {
  type        = string
  default     = "default"
  description = "The sub-network name to associate this vm with."
}

variable "subnetwork_project" {
  type        = string
  default     = ""
  description = "The project in which the subnetwork belongs."
}

variable "network_tags" {
  type        = list(string)
  description = "A list of network tags to be attached to the instance."
}

variable "labels" {
  type        = map(string)
  description = "A map of labels applied to every resource the module creates: the instance, its boot disk (when created from instance_image) and the static IP address."
}

variable "resource_policies" {
  type        = list(string)
  description = "A list of resource policies to be associated with the instance."
  default     = []
}

variable "metadata_startup_script" {
  type        = string
  description = "The startup script to be injected into the VM."
  sensitive   = false
  nullable    = true
  default     = null
}

variable "service_account_scopes" {
  type        = list(string)
  description = "Additional scopes to be supplied for the service account."
  sensitive   = false
  default     = []
}

variable "create_static_ip" {
  type        = bool
  description = "Whether to reserve a static (regional) external IP for the instance. Implies assign_external_ip."
  default     = false
}

variable "assign_external_ip" {
  type        = bool
  description = "Whether to give the instance an external IP. When true and create_static_ip is false, an ephemeral IP is assigned by GCP. When false, the instance has no external IP."
  default     = false
}
