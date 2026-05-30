variable "compartment_id" {
  description = "(Required) (Updatable) The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) for the `PathAnalyzerTest` resource's compartment."
  type        = string
}

variable "destination_endpoint" {
  description = "(Required) (Updatable) Information describing a source or destination in a `PathAnalyzerTest` resource."
  type = object({
    type                     = string
    address                  = optional(string)
    instance_id              = optional(string)
    listener_id              = optional(string)
    load_balancer_id         = optional(string)
    network_load_balancer_id = optional(string)
    psa_id                   = optional(string)
    subnet_id                = optional(string)
    vlan_id                  = optional(string)
    vnic_id                  = optional(string)
  })
}

variable "protocol" {
  description = "(Required) (Updatable) The IP protocol to use in the `PathAnalyzerTest` resource."
  type        = number
}

variable "source_endpoint" {
  description = "(Required) (Updatable) Information describing a source or destination in a `PathAnalyzerTest` resource."
  type = object({
    type                     = string
    address                  = optional(string)
    instance_id              = optional(string)
    listener_id              = optional(string)
    load_balancer_id         = optional(string)
    network_load_balancer_id = optional(string)
    psa_id                   = optional(string)
    subnet_id                = optional(string)
    vlan_id                  = optional(string)
    vnic_id                  = optional(string)
  })
}

variable "defined_tags" {
  description = "(Optional) (Updatable) Defined tags for this resource. Each key is predefined and scoped to a namespace. Example: `{\"foo-namespace.bar-key\": \"value\"}`"
  type        = map(string)
  default     = null
}

variable "display_name" {
  description = "(Optional) (Updatable) A user-friendly name. Does not have to be unique, and it's changeable. Avoid entering confidential information."
  type        = string
  default     = null
}

variable "freeform_tags" {
  description = "(Optional) (Updatable) Simple key-value pair that is applied without any predefined name, type or scope. Exists for cross-compatibility only. Example: `{\"bar-key\": \"value\"}`"
  type        = map(string)
  default     = {}
}

variable "protocol_parameters" {
  description = "(Optional) (Updatable) Defines the IP protocol parameters for a `PathAnalyzerTest` resource."
  type = object({
    type             = string
    destination_port = optional(number)
    icmp_code        = optional(number)
    icmp_type        = optional(number)
    source_port      = optional(number)
  })
  default = null
}

variable "query_options" {
  description = "(Optional) (Updatable) Defines the query options required for a `PathAnalyzerTest` resource."
  type = object({
    is_bi_directional_analysis = optional(bool)
  })
  default = null
}
