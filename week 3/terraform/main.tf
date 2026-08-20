module "public_subnet" {
  source = "./modules/subnet"

  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.this.id
  subnet_name    = local.public_subnet_name
  subnet_cidr    = var.public_subnet_cidr
  dns_label      = "public"
  is_private     = false

  route_rules = [
    { destination = "0.0.0.0/0", network_entity_id = oci_core_internet_gateway.this.id },
  ]
  ingress_rules = local.public_ingress_rules
  egress_rules  = local.public_egress_rules

  enable_logs  = var.enable_logs
  log_group_id = var.enable_logs ? oci_logging_log_group.this[0].id : ""
}

module "worker_subnet" {
  source = "./modules/subnet"

  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.this.id
  subnet_name    = local.worker_subnet_name
  subnet_cidr    = var.worker_subnet_cidr
  dns_label      = "worker"
  is_private     = true

  route_rules = [
    { destination = "0.0.0.0/0", network_entity_id = oci_core_nat_gateway.this.id },
  ]
  ingress_rules = local.internal_ingress_rules
  egress_rules  = local.internal_egress_rules

  enable_logs  = var.enable_logs
  log_group_id = var.enable_logs ? oci_logging_log_group.this[0].id : ""
}

module "oke" {
  source = "./modules/oke"

  compartment_id       = var.compartment_id
  vcn_id               = oci_core_vcn.this.id
  cluster_name         = var.cluster_name
  kubernetes_version   = var.kubernetes_version
  public_subnet_id     = module.public_subnet.subnet_id
  worker_subnet_id     = module.worker_subnet.subnet_id
  pod_subnet_id        = module.pod_subnet.subnet_id
  availability_domain  = var.availability_domain
  node_image_id        = var.node_image_id
  node_shape           = var.node_shape
  node_ocpus           = var.node_ocpus
  node_memory_gb       = var.node_memory_gb
  node_count           = var.node_count
}

module "pod_subnet" {
  source = "./modules/subnet"

  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.this.id
  subnet_name    = local.pod_subnet_name
  subnet_cidr    = var.pod_subnet_cidr
  dns_label      = "pod"
  is_private     = true

  route_rules = [
    { destination = "0.0.0.0/0", network_entity_id = oci_core_nat_gateway.this.id },
  ]
  ingress_rules = local.internal_ingress_rules
  egress_rules  = local.internal_egress_rules

  enable_logs  = var.enable_logs
  log_group_id = var.enable_logs ? oci_logging_log_group.this[0].id : ""
}