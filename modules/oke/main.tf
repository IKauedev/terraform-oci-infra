resource "oci_containerengine_cluster" "this" {
  compartment_id     = var.compartment_id
  name               = "oke-${var.environment}"
  vcn_id             = var.vcn_id
  kubernetes_version = var.kubernetes_version
  freeform_tags      = var.freeform_tags

  endpoint_config {
    subnet_id          = var.endpoint_subnet_id
    is_public_ip_enabled = false
  }

  options {
    service_lb_subnet_ids = [var.node_pool_subnet_id]

    kubernetes_network_config {
      pods_cidr     = var.pods_cidr
      services_cidr = var.services_cidr
    }

    add_ons {
      is_kubernetes_dashboard_enabled = false
      is_tiller_enabled               = false
    }
  }
}

resource "oci_containerengine_node_pool" "this" {
  compartment_id     = var.compartment_id
  cluster_id         = oci_containerengine_cluster.this.id
  name               = "node-pool-${var.environment}"
  kubernetes_version = var.kubernetes_version
  node_shape         = var.node_shape
  freeform_tags      = var.freeform_tags

  node_shape_config {
    ocpus         = var.node_ocpus
    memory_in_gbs = var.node_memory_in_gbs
  }

  node_source_details {
    source_type = "IMAGE"
    image_id    = var.node_image_id
  }

  node_config_details {
    size = var.node_pool_size

    placement_configs {
      availability_domain = var.availability_domain
      subnet_id            = var.node_pool_subnet_id
    }
  }

  node_metadata = {
    ssh_authorized_keys = var.ssh_public_key
  }
}
