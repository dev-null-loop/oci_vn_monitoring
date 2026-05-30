resource "oci_vn_monitoring_path_analysi" "this" {
  type           = var.type
  cache_control  = var.cache_control
  compartment_id = var.compartment_id
  dynamic "destination_endpoint" {
    for_each = var.destination_endpoint[*]
    iterator = de
    content {
      type                     = de.value.type
      address                  = de.value.address
      instance_id              = de.value.instance_id
      listener_id              = de.value.listener_id
      load_balancer_id         = de.value.load_balancer_id
      network_load_balancer_id = de.value.network_load_balancer_id
      psa_id                   = de.value.psa_id
      subnet_id                = de.value.subnet_id
      vlan_id                  = de.value.vlan_id
      vnic_id                  = de.value.vnic_id
    }
  }
  path_analyzer_test_id = var.path_analyzer_test_id
  protocol              = var.protocol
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
  dynamic "source_endpoint" {
    for_each = var.source_endpoint[*]
    iterator = se
    content {
      type                     = se.value.type
      address                  = se.value.address
      instance_id              = se.value.instance_id
      listener_id              = se.value.listener_id
      load_balancer_id         = se.value.load_balancer_id
      network_load_balancer_id = se.value.network_load_balancer_id
      psa_id                   = se.value.psa_id
      subnet_id                = se.value.subnet_id
      vlan_id                  = se.value.vlan_id
      vnic_id                  = se.value.vnic_id
    }
  }
}
