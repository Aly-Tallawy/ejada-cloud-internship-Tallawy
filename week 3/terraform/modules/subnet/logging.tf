resource "oci_logging_log" "subnet_flow_log" {
  count = var.enable_logs ? 1 : 0

  display_name = "${var.subnet_name}-flow-log"
  log_group_id = var.log_group_id
  log_type     = "SERVICE"

  configuration {
    source {
      category    = "all"
      resource    = oci_core_subnet.this.id
      service     = "flowlogs"
      source_type = "OCISERVICE"
    }
  }

  is_enabled = true
}
