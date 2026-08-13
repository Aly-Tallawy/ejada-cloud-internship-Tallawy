resource "oci_file_storage_file_system" "week2_fs" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  display_name        = local.fss_name
  freeform_tags       = local.freeform_tags
}

resource "oci_file_storage_mount_target" "week2_mt" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  subnet_id           = oci_core_subnet.private_subnet.id
  display_name        = local.mount_target_name
  freeform_tags       = local.freeform_tags
}

resource "oci_file_storage_export" "week2_export" {
  export_set_id  = oci_file_storage_mount_target.week2_mt.export_set_id
  file_system_id = oci_file_storage_file_system.week2_fs.id
  path           = var.fss_export_path

  export_options {
    source                         = var.private_subnet_cidr
    access                         = "READ_WRITE"
    identity_squash                = "NONE"
    require_privileged_source_port = false
  }
}
