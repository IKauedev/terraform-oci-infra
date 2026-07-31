resource "oci_load_balancer_load_balancer" "this" {
  compartment_id = var.compartment_id
  display_name   = "lb-${var.environment}"
  shape          = "flexible"
  subnet_ids     = var.subnet_ids
  is_private     = var.is_private
  freeform_tags  = var.freeform_tags

  shape_details {
    minimum_bandwidth_in_mbps = var.min_bandwidth_mbps
    maximum_bandwidth_in_mbps = var.max_bandwidth_mbps
  }
}

resource "oci_load_balancer_backend_set" "this" {
  load_balancer_id = oci_load_balancer_load_balancer.this.id
  name             = "backend-set-${var.environment}"
  policy           = var.backend_set_policy

  health_checker {
    protocol = "HTTP"
    port     = var.backend_port
    url_path = var.health_check_path
  }
}

resource "oci_load_balancer_backend" "this" {
  for_each = toset(var.backend_ips)

  load_balancer_id = oci_load_balancer_load_balancer.this.id
  backendset_name  = oci_load_balancer_backend_set.this.name
  ip_address       = each.value
  port             = var.backend_port
}

resource "oci_load_balancer_listener" "this" {
  load_balancer_id         = oci_load_balancer_load_balancer.this.id
  name                     = "listener-${var.environment}"
  default_backend_set_name = oci_load_balancer_backend_set.this.name
  port                     = var.listener_port
  protocol                 = "HTTP"
}
