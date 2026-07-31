resource "oci_core_instance_configuration" "this" {
  compartment_id = var.compartment_id
  display_name   = "instance-config-${var.environment}"
  freeform_tags  = var.freeform_tags

  instance_details {
    instance_type = "compute"

    launch_details {
      compartment_id = var.compartment_id
      shape          = var.shape

      shape_config {
        ocpus         = var.ocpus
        memory_in_gbs = var.memory_in_gbs
      }

      source_details {
        source_type = "image"
        image_id    = var.image_id
      }

      create_vnic_details {
        subnet_id        = var.subnet_id
        assign_public_ip = false
      }

      metadata = {
        ssh_authorized_keys = var.ssh_public_key
      }

      freeform_tags = var.freeform_tags
    }
  }
}

resource "oci_core_instance_pool" "this" {
  compartment_id            = var.compartment_id
  display_name              = "instance-pool-${var.environment}"
  instance_configuration_id = oci_core_instance_configuration.this.id
  size                      = var.pool_size
  freeform_tags             = var.freeform_tags

  placement_configurations {
    availability_domain = var.availability_domain
    primary_subnet_id    = var.subnet_id
  }
}
