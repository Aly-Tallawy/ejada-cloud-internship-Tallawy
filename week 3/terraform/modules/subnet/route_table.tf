resource "oci_core_route_table" "this" {
  compartment_id = var.compartment_id
  vcn_id         = var.vcn_id
  display_name   = "${var.subnet_name}-rt"

  dynamic "route_rules" {
    for_each = var.route_rules
    content {
      destination       = route_rules.value.destination
      destination_type  = "CIDR_BLOCK"
      network_entity_id = route_rules.value.network_entity_id
    }
  }
}
