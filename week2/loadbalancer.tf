resource "oci_load_balancer_load_balancer" "week2_lb" {
  compartment_id = var.compartment_ocid
  display_name   = local.lb_name
  shape          = "flexible"
  subnet_ids     = [oci_core_subnet.public_subnet.id]
  is_private     = false

  shape_details {
    minimum_bandwidth_in_mbps = var.lb_min_bandwidth_mbps
    maximum_bandwidth_in_mbps = var.lb_max_bandwidth_mbps
  }

  freeform_tags = local.freeform_tags
}

resource "oci_load_balancer_backend_set" "week2_backend_set" {
  name             = local.lb_backend_name
  load_balancer_id = oci_load_balancer_load_balancer.week2_lb.id
  policy           = "ROUND_ROBIN"

  health_checker {
    protocol            = "HTTP"
    port                = 80
    url_path            = "/"
    interval_ms         = 10000
    timeout_in_millis   = 3000
    retries             = 3
    return_code         = 200
  }
}

resource "oci_load_balancer_listener" "week2_listener" {
  name                     = local.lb_listener_name
  load_balancer_id         = oci_load_balancer_load_balancer.week2_lb.id
  default_backend_set_name = oci_load_balancer_backend_set.week2_backend_set.name
  port                     = 80
  protocol                 = "HTTP"
}

resource "oci_load_balancer_backend" "week2_backend" {
  load_balancer_id = oci_load_balancer_load_balancer.week2_lb.id
  backendset_name   = oci_load_balancer_backend_set.week2_backend_set.name
  ip_address        = oci_core_instance.private_instance.private_ip
  port              = 80
  weight            = 1
}
