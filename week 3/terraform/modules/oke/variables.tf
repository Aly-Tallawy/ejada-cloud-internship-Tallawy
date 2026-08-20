variable "compartment_id" {
  type        = string
  description = "OCID of the compartment where the cluster will be created"
}

variable "vcn_id" {
  type        = string
  description = "OCID of the VCN this cluster belongs to"
}

variable "cluster_name" {
  type        = string
  description = "Display name for the OKE cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version, example v1.33.1"
}

variable "public_subnet_id" {
  type        = string
  description = "OCID of the public subnet that hosts the Kubernetes API endpoint"
}

variable "worker_subnet_id" {
  type        = string
  description = "OCID of the private subnet that hosts the worker nodes"
}

variable "pod_subnet_id" {
  type        = string
  description = "OCID of the private subnet used for VCN-native pod IPs"
}

variable "availability_domain" {
  type        = string
  description = "Availability Domain to place the worker nodes in"
}

variable "node_image_id" {
  type        = string
  description = "OCID of the worker node image, must match the kubernetes_version"
}

variable "node_shape" {
  type        = string
  description = "Compute shape for worker nodes, example VM.Standard.A1.Flex"
}

variable "node_ocpus" {
  type        = number
  description = "Number of OCPUs per worker node (only used for Flex shapes)"
}

variable "node_memory_gb" {
  type        = number
  description = "Memory in GB per worker node (only used for Flex shapes)"
}

variable "node_count" {
  type        = number
  description = "Number of worker nodes in the node pool"
}