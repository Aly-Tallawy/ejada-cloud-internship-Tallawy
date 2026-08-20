output "vcn_id" {
  value = oci_core_vcn.this.id
}

output "public_subnet_id" {
  value = module.public_subnet.subnet_id
}

output "worker_subnet_id" {
  value = module.worker_subnet.subnet_id
}

output "pod_subnet_id" {
  value = module.pod_subnet.subnet_id
}
