locals {
  public_subnet_name = "${var.name_prefix}-public-subnet"
  worker_subnet_name  = "${var.name_prefix}-worker-subnet"
  pod_subnet_name     = "${var.name_prefix}-pod-subnet"

  public_ingress_rules = [
    { protocol = "6", source = "0.0.0.0/0", min_port = 80, max_port = 80 },
    { protocol = "6", source = var.ssh_source_cidr, min_port = 22, max_port = 22 },
    { protocol = "6", source = var.ssh_source_cidr, min_port = 6443, max_port = 6443 },
    { protocol = "6", source = var.worker_subnet_cidr, min_port = 6443, max_port = 6443 },
    { protocol = "6", source = var.pod_subnet_cidr, min_port = 6443, max_port = 6443 },
    { protocol = "6", source = var.worker_subnet_cidr, min_port = 12250, max_port = 12250 },
    { protocol = "6", source = var.pod_subnet_cidr, min_port = 12250, max_port = 12250 },
    { protocol = "1", source = "0.0.0.0/0", min_port = 0, max_port = 0 },
  ]
  public_egress_rules = [
    { protocol = "all", destination = "0.0.0.0/0" },
  ]

  internal_ingress_rules = [
    { protocol = "all", source = var.vcn_cidr, min_port = 0, max_port = 0 },
    { protocol = "1", source = "0.0.0.0/0", min_port = 0, max_port = 0 },
  ]
  internal_egress_rules = [
    { protocol = "all", destination = "0.0.0.0/0" },
  ]
}