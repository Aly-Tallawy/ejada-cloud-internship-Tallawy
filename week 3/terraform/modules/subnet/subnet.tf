resource "oci_core_subnet" "this" {
  compartment_id             = var.compartment_id
  vcn_id                     = var.vcn_id
  display_name               = var.subnet_name
  cidr_block                 = var.subnet_cidr
  dns_label                  = var.dns_label
  prohibit_public_ip_on_vnic = var.is_private

  route_table_id     = oci_core_route_table.this.id
  security_list_ids  = [oci_core_security_list.this.id]
}
