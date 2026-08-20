output "subnet_id" {
  value       = oci_core_subnet.this.id
  description = "OCID of the subnet created by this module"
}

output "route_table_id" {
  value       = oci_core_route_table.this.id
  description = "OCID of the route table created by this module"
}

output "security_list_id" {
  value       = oci_core_security_list.this.id
  description = "OCID of the security list created by this module"
}
