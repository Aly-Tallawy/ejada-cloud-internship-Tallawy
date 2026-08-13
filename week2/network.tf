resource "oci_core_vcn" "week2_vcn" {
  compartment_id = var.compartment_ocid
  cidr_blocks    = [var.vcn_cidr]
  display_name   = local.vcn_name
  freeform_tags  = local.freeform_tags
}

resource "oci_core_internet_gateway" "igw" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.week2_vcn.id
  display_name   = local.igw_name
  enabled        = true
  freeform_tags  = local.freeform_tags
}

resource "oci_core_nat_gateway" "natgw" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.week2_vcn.id
  display_name   = local.natgw_name
  freeform_tags  = local.freeform_tags
}

resource "oci_core_default_route_table" "public_rt" {
  manage_default_resource_id = oci_core_vcn.week2_vcn.default_route_table_id

  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.igw.id
  }
}

resource "oci_core_route_table" "private_rt" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.week2_vcn.id
  display_name   = local.private_rt_name
  freeform_tags  = local.freeform_tags

  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_nat_gateway.natgw.id
  }
}

resource "oci_core_default_security_list" "public_sl" {
  manage_default_resource_id = oci_core_vcn.week2_vcn.default_security_list_id

  ingress_security_rules {
    protocol = "6" # TCP
    source   = "0.0.0.0/0"
    tcp_options {
      min = 80
      max = 80
    }
  }

  ingress_security_rules {
    protocol = "6" # TCP
    source   = var.allowed_ssh_cidr
    tcp_options {
      min = 22
      max = 22
    }
  }

  egress_security_rules {
    protocol    = "all"
    destination = "0.0.0.0/0"
  }
}

resource "oci_core_security_list" "private_sl" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.week2_vcn.id
  display_name   = local.private_sl_name
  freeform_tags  = local.freeform_tags

  
  ingress_security_rules {
    protocol = "6" # TCP
    source   = var.public_subnet_cidr
    tcp_options {
      min = 80
      max = 80
    }
  }

  ingress_security_rules {
    protocol = "6" 
    source   = var.public_subnet_cidr
    tcp_options {
      min = 22
      max = 22
    }
  }

  ingress_security_rules {
    protocol = "6" 
    source   = var.private_subnet_cidr
    tcp_options {
      min = 22
      max = 22
    }
  }


  ingress_security_rules {
    protocol = "6" 
    source   = var.private_subnet_cidr
    tcp_options {
      min = 111
      max = 111
    }
  }
  ingress_security_rules {
    protocol = "17" 
    source   = var.private_subnet_cidr
    udp_options {
      min = 111
      max = 111
    }
  }

  ingress_security_rules {
    protocol = "6" 
    source   = var.private_subnet_cidr
    tcp_options {
      min = 2048
      max = 2050
    }
  }
  ingress_security_rules {
    protocol = "17"
    source   = var.private_subnet_cidr
    udp_options {
      min = 2048
      max = 2048
    }
  }

  egress_security_rules {
    protocol    = "all"
    destination = "0.0.0.0/0"
  }
}


resource "oci_core_subnet" "public_subnet" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.week2_vcn.id
  cidr_block                 = var.public_subnet_cidr
  display_name               = local.public_subnet_name
  prohibit_public_ip_on_vnic = false
  route_table_id             = oci_core_default_route_table.public_rt.id
  security_list_ids          = [oci_core_default_security_list.public_sl.id]
  freeform_tags              = local.freeform_tags
}

resource "oci_core_subnet" "private_subnet" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.week2_vcn.id
  cidr_block                 = var.private_subnet_cidr
  display_name               = local.private_subnet_name
  prohibit_public_ip_on_vnic = true
  route_table_id             = oci_core_route_table.private_rt.id
  security_list_ids          = [oci_core_security_list.private_sl.id]
  freeform_tags              = local.freeform_tags
}
