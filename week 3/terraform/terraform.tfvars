region         = "me-jeddah-1"
compartment_id = "ocid1.compartment.oc1..aaaaaaaa2mld3ur7dikzloxrnmot5ikyeq7dpmgzvhl6qdcm4zdkpkm64mnq"

name_prefix   = "Tallawy-week3"
vcn_cidr      = "10.1.0.0/16"
vcn_dns_label = "week3vcn"

public_subnet_cidr = "10.1.1.0/24"
worker_subnet_cidr = "10.1.2.0/24"
pod_subnet_cidr    = "10.1.3.0/24"

ssh_source_cidr = "156.215.39.40/32"
enable_logs     = true

cluster_name         = "Tallawy-week3-oke"
kubernetes_version   = "v1.33.1"
availability_domain  = "oXVt:ME-JEDDAH-1-AD-1"
node_image_id        = "ocid1.image.oc1.me-jeddah-1.aaaaaaaatlqgmfdozxotfa7fuete7qhl3o7gdkt55oiujtyiwva3cplqoi4q"
node_shape           = "VM.Standard.A1.Flex"
node_ocpus           = 1
node_memory_gb       = 6
node_count           = 2