variable "tenancy_ocid" {
  description = "OCID of the 'ociejada' tenancy. Get via Cloud Shell: oci iam compartment list --all"
  type        = string
}

variable "user_ocid" {
  description = "OCID of the OCI user Terraform authenticates as (found in OCI Console > Profile > User Settings)."
  type        = string
}

variable "fingerprint" {
  description = "Fingerprint of the API signing key registered to the user above."
  type        = string
}

variable "private_key_path" {
  description = "LOCAL filesystem path to the PEM private key matching the fingerprint (e.g. ~/.oci/oci_api_key.pem). Never commit the actual key file to GitHub."
  type        = string
}

variable "region" {
  description = "OCI region to deploy into."
  type        = string
  default     = "me-jeddah-1"
}

variable "compartment_ocid" {
  description = "OCID of Ali's personal compartment (intern-21-aly-tallawy-cmp). Everything in this config is created here, never in the tenancy root."
  type        = string
}


variable "vcn_cidr" {
  description = "CIDR block for the whole VCN (the 'neighborhood' every subnet is carved out of)."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR for the public subnet — holds the Load Balancer."
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR for the private subnet — holds the compute instance."
  type        = string
  default     = "10.0.2.0/24"
}

variable "allowed_ssh_cidr" {
  description = "The ONLY CIDR allowed to SSH into the public subnet. Must be Ali's own IP in /32 form (e.g. 156.215.39.40/32) — never 0.0.0.0/0. Check current IP at whatismyip.com before apply, it may have changed since Week 2's manual phase."
  type        = string
}


variable "instance_shape" {
  description = "OCI compute shape for the private instance. A1.Flex is the free-tier-eligible ARM shape used throughout this program."
  type        = string
  default     = "VM.Standard.A1.Flex"
}

variable "instance_ocpus" {
  description = "Number of OCPUs for the flexible shape."
  type        = number
  default     = 1
}

variable "instance_memory_gb" {
  description = "Memory in GB for the flexible shape."
  type        = number
  default     = 6
}

variable "ssh_public_key_path" {
  description = "Path to the SSH PUBLIC key (.pub file) injected into the instance at boot. Reuses the same keypair as Week 1 / Week 2 manual phase."
  type        = string
}

variable "availability_domain" {
  description = "The AD to launch the instance in — e.g. 'obXi:ME-JEDDAH-1-AD-1'. Fetched once via Cloud Shell CLI and hardcoded here (deliberately, not via a data source) to avoid the Week 1 AD-resolution bug."
  type        = string
}

variable "image_ocid" {
  description = "OCID of the exact Oracle Linux image (ARM, matching A1.Flex) to boot from. Fetched once via Cloud Shell CLI and hardcoded here (deliberately, not via a data source) to avoid the Week 1 ARM/x86 image-mismatch bug."
  type        = string
}

variable "bastion_max_session_ttl_seconds" {
  description = "Max lifetime of a Bastion Managed SSH session before it auto-expires. OCI's allowed range is 1800-10800 seconds (30 min - 3 hrs)."
  type        = number
  default     = 10800
}

variable "lb_min_bandwidth_mbps" {
  description = "Minimum bandwidth for the Flexible LB shape."
  type        = number
  default     = 10
}

variable "lb_max_bandwidth_mbps" {
  description = "Maximum bandwidth for the Flexible LB shape. Kept at 10 to stay inside OCI's always-free LB tier (confirmed free during Week 2 manual phase)."
  type        = number
  default     = 10
}

variable "fss_export_path" {
  description = "NFS export path exposed by the Mount Target — this is what gets mounted on the private instance."
  type        = string
  default     = "/tallawy-week2-fs"
}

variable "name_prefix" {
  description = "Prefix applied to every resource name, for easy identification in the shared 'ociejada' tenancy."
  type        = string
  default     = "Tallawy-week2"
}
