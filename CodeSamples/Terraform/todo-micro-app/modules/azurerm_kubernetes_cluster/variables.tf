variable "name" {
  description = "(Required) The name of the AKS cluster."
  type        = string
}

variable "location" {
  description = "(Required) Azure location for the AKS cluster."
  type        = string
}

variable "resource_group_name" {
  description = "(Required) Resource group name for the AKS cluster."
  type        = string
}

variable "default_node_pool" {
  description = "(Required) Node pool settings for the AKS cluster."
  type = object({
    name                = string
    node_count          = number
    vm_size             = string
    enable_auto_scaling = optional(bool)
    min_count           = optional(number)
    max_count           = optional(number)
    os_disk_size_gb     = optional(number)
    vnet_subnet_id      = optional(string)
    mode                = optional(string)
  })
}

variable "dns_prefix" {
  description = "(Optional) DNS prefix for the AKS cluster."
  type        = string
  default     = null
}

variable "dns_prefix_private_cluster" {
  description = "(Optional) DNS prefix if using a private cluster."
  type        = string
  default     = null
}

variable "identity_type" {
  description = "(Optional) Managed identity type: SystemAssigned or UserAssigned."
  type        = string
  default     = ""
}

variable "user_assigned_identity_ids" {
  description = "(Optional) User-assigned identity IDs when using UserAssigned identity."
  type        = list(string)
  default     = []
}

variable "service_principal" {
  description = "(Optional) Service principal credentials if not using managed identity."
  type        = any
  default     = null
}

variable "kubernetes_version" {
  description = "(Optional) Kubernetes version for AKS."
  type        = string
  default     = null
}

variable "private_cluster_enabled" {
  description = "(Optional) Enable private cluster endpoint."
  type        = bool
  default     = false
}

variable "private_dns_zone_id" {
  description = "(Optional) Private DNS zone ID for the cluster."
  type        = string
  default     = null
}

variable "node_resource_group" {
  description = "(Optional) Resource group for AKS node resources."
  type        = string
  default     = null
}

variable "role_based_access_control_enabled" {
  description = "(Optional) Enable RBAC for the cluster."
  type        = bool
  default     = true
}

variable "oidc_issuer_enabled" {
  description = "(Optional) Enable OIDC issuer URL for the cluster."
  type        = bool
  default     = false
}

variable "workload_identity_enabled" {
  description = "(Optional) Enable workload identity for AKS."
  type        = bool
  default     = false
}

variable "network_profile" {
  description = "(Optional) Network profile settings for the AKS cluster."
  type        = map(any)
  default     = {}
}

variable "api_server_access_profile" {
  description = "(Optional) API server access profile for the AKS cluster."
  type        = map(any)
  default     = {}
}

variable "tags" {
  description = "(Optional) Tags for the AKS cluster."
  type        = map(string)
  default     = {}
}
