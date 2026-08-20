variable "compartment_id" {
  type        = string
  description = "OCID of the compartment where this subnet will be created"
}

variable "vcn_id" {
  type        = string
  description = "OCID of the VCN this subnet belongs to"
}

variable "subnet_name" {
  type        = string
  description = "Display name for the subnet, example Tallawy-week3-public-subnet"
}

variable "subnet_cidr" {
  type        = string
  description = "CIDR block for this subnet, example 10.1.1.0/24"
}

variable "dns_label" {
  type        = string
  description = "Short DNS label for the subnet, example public or worker or pod"
}

variable "is_private" {
  type        = bool
  description = "true means resources in this subnet cannot get a public IP, false means they can"
}

variable "route_rules" {
  type = list(object({
    destination       = string
    network_entity_id = string
  }))
  description = "List of routes for this subnet, each one is a destination CIDR plus the OCID of the gateway to send it to"
}

variable "ingress_rules" {
  type = list(object({
    protocol = string
    source   = string
    min_port = number
    max_port = number
  }))
  description = "List of allowed incoming rules: protocol (6=TCP, 17=UDP, all=every protocol), source CIDR, and a port range (min_port=max_port for a single port). min_port/max_port are ignored when protocol is not TCP or UDP"
}

variable "egress_rules" {
  type = list(object({
    protocol    = string
    destination = string
  }))
  description = "List of allowed outgoing traffic rules: protocol and destination CIDR"
}

variable "enable_logs" {
  type        = bool
  description = "true = create a VCN flow log for this subnet, false = skip logging"
}

variable "log_group_id" {
  type        = string
  description = "OCID of the OCI Logging log group to put this subnet's flow log into"
}
