variable "region" {
  type        = string
  description = "OCI region, example me-jeddah-1"
}

variable "compartment_id" {
  type        = string
  description = "OCID of the compartment everything gets created in"
}

variable "name_prefix" {
  type        = string
  description = "Prefix used to build every resource's display name, example Tallawy-week3"
}

variable "vcn_cidr" {
  type        = string
  description = "CIDR block for the whole Week 3 VCN, example 10.1.0.0/16"
}

variable "vcn_dns_label" {
  type        = string
  description = "Short DNS label for the VCN"
}

variable "public_subnet_cidr" {
  type        = string
  description = "CIDR for the public subnet that holds the Load Balancer"
}

variable "worker_subnet_cidr" {
  type        = string
  description = "CIDR for the private subnet that holds the OKE worker nodes"
}

variable "pod_subnet_cidr" {
  type        = string
  description = "CIDR for the private subnet used for VCN-native pod IPs"
}

variable "ssh_source_cidr" {
  type        = string
  description = "Your laptop's public IP in /32 form, allowed to SSH into the Jump VM"
}

variable "enable_logs" {
  type        = bool
  description = "true = create VCN flow logs on every subnet, false = skip them"
}

variable "cluster_name" {
  type        = string
  description = "Display name for the OKE cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version, example v1.33.1"
}

variable "availability_domain" {
  type        = string
  description = "Availability Domain to place worker nodes in"
}

variable "node_image_id" {
  type        = string
  description = "OCID of the worker node image, must match kubernetes_version and be aarch64"
}

variable "node_shape" {
  type        = string
  description = "Compute shape for worker nodes"
}

variable "node_ocpus" {
  type        = number
  description = "OCPUs per worker node"
}

variable "node_memory_gb" {
  type        = number
  description = "Memory in GB per worker node"
}

variable "node_count" {
  type        = number
  description = "Number of worker nodes"
}