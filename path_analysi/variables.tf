variable "type" {
  description = "(Required) The type of the `PathAnalysis` query."
  type        = string
}

variable "cache_control" {
  description = "(Optional) The Cache-Control HTTP header holds directives (instructions) for caching in both requests and responses."
  type        = string
  default     = null
}

variable "compartment_id" {
  description = "(Required when type=ADHOC_QUERY) The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) for the compartment."
  type        = string
  default     = null
}

variable "destination_endpoint" {
  description = "(Required when type=ADHOC_QUERY) Information describing a source or destination in a `PathAnalyzerTest` resource."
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
  default = null
}

variable "path_analyzer_test_id" {
  description = "(Required when type=PERSISTED_QUERY) The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the `PathAnalyzerTest` resource."
  type        = string
  default     = null
}

variable "protocol" {
  description = "(Required when type=ADHOC_QUERY) The IP protocol to used for the path analysis."
  type        = number
  default     = null
}

variable "protocol_parameters" {
  description = "(Applicable when type=ADHOC_QUERY) Defines the IP protocol parameters for a `PathAnalyzerTest` resource."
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
  description = "(Applicable when type=ADHOC_QUERY) Defines the query options required for a `PathAnalyzerTest` resource."
  type = object({
    is_bi_directional_analysis = optional(bool)
  })
  default = null
}

variable "source_endpoint" {
  description = "(Required when type=ADHOC_QUERY) Information describing a source or destination in a `PathAnalyzerTest` resource."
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
  default = null
}
