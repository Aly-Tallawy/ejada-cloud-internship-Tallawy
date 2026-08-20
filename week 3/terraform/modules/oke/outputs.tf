output "cluster_id" {
  value       = oci_containerengine_cluster.this.id
  description = "OCID of the OKE cluster"
}

output "node_pool_id" {
  value       = oci_containerengine_node_pool.this.id
  description = "OCID of the node pool"
}