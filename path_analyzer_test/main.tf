resource "oci_vn_monitoring_path_analyzer_test" "this" {
  compartment_id = var.compartment_id
  destination_endpoint {
    type                     = var.destination_endpoint.type
    address                  = var.destination_endpoint.address
    instance_id              = var.destination_endpoint.instance_id
    listener_id              = var.destination_endpoint.listener_id
    load_balancer_id         = var.destination_endpoint.load_balancer_id
    network_load_balancer_id = var.destination_endpoint.network_load_balancer_id
    psa_id                   = var.destination_endpoint.psa_id
    subnet_id                = var.destination_endpoint.subnet_id
    vlan_id                  = var.destination_endpoint.vlan_id
    vnic_id                  = var.destination_endpoint.vnic_id
  }
  protocol = var.protocol
  source_endpoint {
    type                     = var.source_endpoint.type
    address                  = var.source_endpoint.address
    instance_id              = var.source_endpoint.instance_id
    listener_id              = var.source_endpoint.listener_id
    load_balancer_id         = var.source_endpoint.load_balancer_id
    network_load_balancer_id = var.source_endpoint.network_load_balancer_id
    psa_id                   = var.source_endpoint.psa_id
    subnet_id                = var.source_endpoint.subnet_id
    vlan_id                  = var.source_endpoint.vlan_id
    vnic_id                  = var.source_endpoint.vnic_id
  }
  defined_tags  = var.defined_tags
  display_name  = var.display_name
  freeform_tags = var.freeform_tags
  dynamic "protocol_parameters" {
    for_each = var.protocol_parameters[*]
    iterator = pp
    content {
      type             = pp.value.type
      destination_port = pp.value.destination_port
      icmp_code        = pp.value.icmp_code
      icmp_type        = pp.value.icmp_type
      source_port      = pp.value.source_port
    }
  }
  dynamic "query_options" {
    for_each = var.query_options[*]
    iterator = qo
    content {
      is_bi_directional_analysis = qo.value.is_bi_directional_analysis
    }
  }
}
