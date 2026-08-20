resource "oci_containerengine_cluster" "this" {
  compartment_id     = var.compartment_id
  vcn_id             = var.vcn_id
  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version
  type               = "BASIC_CLUSTER"

  endpoint_config {
    subnet_id             = var.public_subnet_id
    is_public_ip_enabled  = true
  }

  cluster_pod_network_options {
    cni_type = "OCI_VCN_IP_NATIVE"
  }
}