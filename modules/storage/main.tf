resource "oci_objectstorage_bucket" "this" {
  compartment_id = var.compartment_id
  namespace      = data.oci_objectstorage_namespace.this.namespace
  name           = "${var.bucket_name}-${var.environment}"
  access_type    = var.bucket_access_type
  freeform_tags  = var.freeform_tags

  versioning = var.enable_versioning ? "Enabled" : "Disabled"
}

data "oci_objectstorage_namespace" "this" {
  compartment_id = var.compartment_id
}

resource "oci_core_volume" "this" {
  count = var.create_block_volume ? 1 : 0

  compartment_id      = var.compartment_id
  availability_domain  = var.availability_domain
  display_name         = "volume-${var.environment}"
  size_in_gbs           = var.block_volume_size_in_gbs
  freeform_tags        = var.freeform_tags
}
